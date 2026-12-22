"""Compare this CPU cache against an already built, trusted previous checkout."""

import argparse
import importlib.util
import json
from pathlib import Path
from time import perf_counter_ns

import numpy as np

import cache


def load_previous(folder):
    # Loads the old Python file and its kernel.so. Use a trusted checkout only.
    spec = importlib.util.spec_from_file_location("previous_cache", folder / "cache.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def layers(old):
    rng = np.random.default_rng(103)
    rows = []
    for h, g, d in [(3, 3, 64), (8, 4, 128)]:
        for n in (128, 512, 4096, 8192):
            a, b = [m.Cache(n, h, d, m.Codec(d), native=True) for m in (old, cache)]
            a.hot[:] = rng.normal(size=a.hot.shape)
            a.codes[:] = rng.integers(0, 256, size=a.codes.shape)
            a.scales[:] = rng.uniform(0.1, 2.0, size=a.scales.shape)
            b.hot[:], b.codes[:], b.scales[:] = a.hot, a.codes, a.scales
            runs = [[], []]
            for i in range(35):
                q = rng.normal(size=(h * g, d)).astype("f")
                k, v = rng.normal(size=(2, h, d)).astype("f")
                out = [None, None]
                for j in (i % 2, 1 - i % 2):
                    c = (a, b)[j]
                    c.n = n - 1
                    start = perf_counter_ns()
                    out[j] = c.step(q, k, v)
                    runs[j].append((perf_counter_ns() - start) * 0.001)
                np.testing.assert_allclose(*out, atol=2e-6, rtol=1e-5)
            x, y = [float(np.median(r[5:])) for r in runs]
            rows.append(
                dict(h=h, g=g, d=d, n=n, before_us=x, after_us=y, speedup=x / y)
            )
            print(rows[-1], flush=True)
    return rows


def generation(old, contexts):
    import torch
    import hf_demo
    from bench_generate import trial, prompt_ids, Tokenizer, LlamaForCausalLM, DEFAULT

    class Previous(old.Cache):
        def chunk(self, q, k, v):
            return np.stack([self.step(*items) for items in zip(q, k, v)])

    folder = DEFAULT / "smol"
    tok = Tokenizer.from_file(str(folder / "tokenizer.json"))
    model = LlamaForCausalLM.from_pretrained(
        folder,
        local_files_only=True,
        attn_implementation="sdpa",
        torch_dtype=torch.float32,
    ).eval()
    prompt = "The water cycle is a natural process that moves water between the Earth's surface and the atmosphere. The first stage is"
    result = {}
    current = hf_demo.Cache, hf_demo.Codec
    try:
        for length in contexts:
            ids = torch.tensor([prompt_ids(tok, prompt, length)])
            names = ["previous", "optimized", "fp16"]
            rows = {k: [] for k in names}
            for i in range(7 if length == 512 else 4):
                generated = {}
                for name in names[i % 3 :] + names[: i % 3]:
                    hf_demo.Cache, hf_demo.Codec = (
                        (Previous, old.Codec) if name == "previous" else current
                    )
                    stats, output = trial(
                        model, ids, 64, None if name == "fp16" else "carry"
                    )
                    generated[name] = output
                    print(
                        length,
                        i,
                        name,
                        stats["first_ms"],
                        stats["decode_tps"],
                        flush=True,
                    )
                    if i:
                        rows[name].append(stats)
                if generated["previous"] != generated["optimized"]:
                    raise AssertionError(
                        "The optimized cache changed the generated token IDs"
                    )
            result[length] = rows
    finally:
        hf_demo.Cache, hf_demo.Codec = current
    return result


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument(
        "--previous",
        type=Path,
        required=True,
        help="Trusted directory containing the previous cache.py and kernel.so",
    )
    p.add_argument(
        "--generation",
        action="store_true",
        help="Compare the full model instead of synthetic attention",
    )
    p.add_argument("--contexts", type=int, nargs="+", default=[512, 2048])
    p.add_argument("--out", type=Path, default=Path("comparison.json"))
    args = p.parse_args()
    old = load_previous(args.previous.resolve())
    rows = generation(old, args.contexts) if args.generation else layers(old)
    args.out.write_text(json.dumps(rows, indent=2) + "\n")
