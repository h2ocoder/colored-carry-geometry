"""Time actual greedy token generation, including delivery of each ID to the CPU."""

import argparse
from contextlib import nullcontext
import json
from pathlib import Path
from statistics import median
from time import perf_counter

import torch
import transformers
from tokenizers import Tokenizer
from transformers import LlamaForCausalLM

from hf_demo import packed_session
from stories import DEFAULT


class TokenClock:
    """Transformers sends the prompt once, followed by each generated token."""

    def __init__(self):
        self.prompt_seen = False
        self.arrivals = []

    def put(self, ids):
        if not self.prompt_seen:
            self.prompt_seen = True
            return
        if ids.numel() != 1 or ids.device.type != "cpu":
            raise RuntimeError("expected one streamed CPU token ID")
        self.arrivals.append(perf_counter())

    def end(self):
        pass


def prompt_ids(tokenizer, prompt, context):
    ids = tokenizer.encode(prompt).ids
    if not ids:
        raise ValueError("prompt must contain tokens")
    if context is None:
        return ids
    if context < len(ids):
        raise ValueError("requested context is shorter than the prompt")
    # Retain the entire prompt as the suffix. Filler is for timing only.
    filler = tokenizer.encode(
        "Water evaporates from the ocean and falls back to Earth as precipitation. "
    ).ids
    n = context - len(ids)
    return (filler * (n // len(filler) + 1))[:n] + ids


@torch.inference_mode()
def trial(model, ids, count, mode):
    cuda = model.device.type == "cuda"
    if count < 2 or ids.shape[1] + count - 1 > model.config.max_position_embeddings:
        raise ValueError(
            "need at least two new tokens and a request within the model context"
        )
    capacity = ids.shape[1] + count - 1
    clock = TokenClock()
    mask = torch.ones_like(ids)
    if cuda:
        torch.cuda.synchronize()
        torch.cuda.reset_peak_memory_stats()
        before = torch.cuda.memory_allocated()
    start = perf_counter()
    # Stock FP16 SDPA on CUDA. The CPU control uses the same streaming
    # implementation with FP16 KV and no rotation or compression.
    manager = (
        nullcontext(None)
        if model.dtype == torch.float16 and mode is None
        else packed_session(model, capacity, mode)
    )
    with manager as past:
        result = model.generate(
            input_ids=ids,
            attention_mask=mask,
            past_key_values=past,
            streamer=clock,
            do_sample=False,
            num_beams=1,
            use_cache=True,
            max_new_tokens=count,
            min_new_tokens=count,
            pad_token_id=model.config.eos_token_id,
            return_dict_in_generate=True,
        )
        if cuda:
            torch.cuda.synchronize()
        end = perf_counter()
        peak = torch.cuda.max_memory_allocated() - before if cuda else None
        if past is None:
            cache = result.past_key_values
            size = sum(x.nbytes for x in cache.key_cache + cache.value_cache)
            length = cache.get_seq_length()
        else:
            size = sum(c.nbytes for c in past.packed)
            length = past.get_seq_length()
        tokens = result.sequences[0, ids.shape[1] :].tolist()
    if len(tokens) != count or len(clock.arrivals) != count or length != capacity:
        raise RuntimeError("unexpected token count or KV length")
    first, last = clock.arrivals[0], clock.arrivals[-1]
    return dict(
        first_ms=1000 * (first - start),
        decode_tps=(count - 1) / (last - first),
        overall_tps=count / (end - start),
        kv_bytes=size,
        extra_peak_cuda_bytes=peak,
    ), tokens


def benchmark(model, ids, count, repeats, mode, tokenizer, graph=False, save=None):
    if repeats < 1:
        raise ValueError("repeats must be positive")
    variants = {"fp16": None, mode: mode}
    trials = {name: [] for name in variants}
    outputs = {}
    print(
        f"Generating {count} tokens from {ids.shape[1]} input tokens on {model.device}",
        flush=True,
    )
    for i in range(repeats + 1):
        print(f"Trial {i}/{repeats}" if i else "Warming up both caches", flush=True)
        for name in list(variants)[:: 1 if i % 2 == 0 else -1]:
            stats, tokens = trial(model, ids, count, variants[name])
            if i:  # full-length warm-up for each mode, including all JIT shapes
                trials[name].append(stats)
                outputs.setdefault(name, []).append(tokens)
    record = dict(prompt_tokens=ids.shape[1], new_tokens=count, runs={})
    for name, rows in trials.items():
        med = {k: median(r[k] for r in rows) for k in rows[0] if rows[0][k] is not None}
        record["runs"][name] = dict(
            medians=med,
            trials=rows,
            first_continuation=tokenizer.decode(outputs[name][0]),
            repeatable=all(x == outputs[name][0] for x in outputs[name]),
        )
        print(
            f"{name}: {med['first_ms']:.1f} ms to first token, {med['decode_tps']:.2f} decode tokens/s, "
            f"{med['overall_tps']:.2f} overall tokens/s, {med['kv_bytes'] / 2**20:.2f} MiB KV",
            flush=True,
        )
        print(record["runs"][name]["first_continuation"], flush=True)
    a, b = [record["runs"][name]["medians"] for name in variants]
    record["decode_speedup"] = b["decode_tps"] / a["decode_tps"]
    record["kv_ratio"] = a["kv_bytes"] / b["kv_bytes"]
    record["kv_reduction_percent"] = 100 * (1 - b["kv_bytes"] / a["kv_bytes"])
    print(
        f"KV storage reduction {record['kv_reduction_percent']:.2f}% (payload and scales, excludes scratch and model weights)"
    )
    record["matching_prefix"] = next(
        (
            i
            for i, (x, y) in enumerate(zip(outputs["fp16"][0], outputs[mode][0]))
            if x != y
        ),
        count,
    )
    print(
        f"Decode speedup {record['decode_speedup']:.2f}x, KV ratio {record['kv_ratio']:.2f}x, "
        f"identical prefix {record['matching_prefix']}/{count} generated tokens"
    )
    if graph:
        # Preserve the complete eager measurements even if the local CUDA
        # driver cannot capture this graph or a continuation check fails.
        if save:
            save(record)
        from graph_decode import measure_replay

        print(
            "Checking fixed-position replay against the packed continuation", flush=True
        )
        result = measure_replay(
            model, ids, count, repeats, mode, outputs[mode][0], tokenizer
        )
        speed = result["medians"]["decode_tps"]
        result["speedup_vs_eager_packed"] = speed / b["decode_tps"]
        result["speedup_vs_fp16"] = speed / a["decode_tps"]
        print(
            f"Replay {speed:.2f} tokens/s, {result['speedup_vs_eager_packed']:.2f}x vs eager packed, "
            f"{result['speedup_vs_fp16']:.2f}x vs FP16. Setup and warm-up {result['setup_and_warmup_ms']:.0f} ms."
        )
        record["replay"] = result
    return record


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--folder", type=Path, default=DEFAULT / "smol")
    p.add_argument("--device", choices=["cuda", "cpu"], default="cuda")
    p.add_argument("--mode", choices=["carry", "residue4"], default="carry")
    p.add_argument(
        "--graph",
        action="store_true",
        help="Also time CUDA Graph replay and verify the continuation",
    )
    p.add_argument("--tokens", type=int, default=64)
    p.add_argument("--repeats", type=int, default=3)
    p.add_argument(
        "--context",
        type=int,
        help="Pad to this many input tokens with a fixed text prefix.",
    )
    p.add_argument(
        "--prompt",
        default="The water cycle is a natural process that moves water between the Earth's surface and the atmosphere. The first stage is",
    )
    p.add_argument("--out", type=Path, default=Path("generation-results.json"))
    args = p.parse_args()
    if args.device == "cuda" and not torch.cuda.is_available():
        p.error(
            "CUDA unavailable. For CPU build kernel.so with make and pass --device cpu."
        )
    if args.graph and args.device != "cuda":
        p.error("--graph needs CUDA")
    if args.tokens < 2 or args.repeats < 1:
        p.error("use at least two generated tokens and one trial")
    if not (args.folder / "model.safetensors").is_file():
        p.error("run python download.py smol or supply --folder with the local model")
    tok = Tokenizer.from_file(str(args.folder / "tokenizer.json"))
    model = (
        LlamaForCausalLM.from_pretrained(
            args.folder,
            local_files_only=True,
            attn_implementation="sdpa",
            torch_dtype=torch.float16 if args.device == "cuda" else torch.float32,
        )
        .to(args.device)
        .eval()
    )
    ids = torch.tensor([prompt_ids(tok, args.prompt, args.context)], device=args.device)

    def save(record):
        report = dict(record)
        report.update(
            device=torch.cuda.get_device_name()
            if model.device.type == "cuda"
            else "cpu",
            model=args.folder.name,
            dtype=str(model.dtype),
            torch=torch.__version__,
            transformers=transformers.__version__,
            cuda=torch.version.cuda,
            threads=torch.get_num_threads(),
        )
        args.out.write_text(json.dumps(report, indent=2) + "\n")

    report = benchmark(
        model, ids, args.tokens, args.repeats, args.mode, tok, args.graph, save
    )
    save(report)
