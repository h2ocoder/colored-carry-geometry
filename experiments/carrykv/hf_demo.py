"""Batch-one CPU or CUDA Llama greedy generation. Tested on transformers 4.53.3 only."""

import argparse
import os
from contextlib import contextmanager
from pathlib import Path

import torch
from tokenizers import Tokenizer
from transformers import AttentionInterface, DynamicCache, LlamaForCausalLM

from cache import Cache, Codec
from stories import DEFAULT


class PackedPast(DynamicCache):
    """Only supports the sequential cache operations used by greedy decoding."""

    def __init__(self, config, capacity, mode, device):
        super().__init__()
        d = config.hidden_size // config.num_attention_heads
        if device.type == "cuda" or (mode and os.getenv("TRITON_INTERPRET") == "1"):
            from gpu import GPUCache, GPUCodec

            codec = GPUCodec(d, device, mode)
            self.packed = []
            workspace = None
            for _ in range(config.num_hidden_layers):
                layer = GPUCache(
                    capacity,
                    config.num_key_value_heads,
                    config.num_attention_heads,
                    codec,
                    workspace=workspace,
                )
                workspace = layer.tmp, layer.out
                self.packed.append(layer)
            return
        codec = Codec(d, mode) if mode else None
        self.packed = [
            Cache(capacity, config.num_key_value_heads, d, codec, native=True)
            for _ in range(config.num_hidden_layers)
        ]

    def get_seq_length(self, layer_idx=0):
        return self.packed[layer_idx].n

    def update(self, key_states, value_states, layer_idx, cache_kwargs=None):
        layer = self.packed[layer_idx]
        pos = cache_kwargs["cache_position"]
        if pos.device.type == "cpu" and not torch.equal(
            pos, torch.arange(layer.n, layer.n + key_states.shape[2])
        ):
            raise ValueError("cache writes must be consecutive")
        # Pass current keys and the layer store together to the registered
        # attention function. It owns the append so it can see Q as well.
        return (layer, key_states), value_states


def packed_attention(
    module, query, payload, value, attention_mask, scaling=None, **kwargs
):
    layer, key = payload
    if (
        module.training
        or torch.is_grad_enabled()
        or query.shape[0] != 1
        or attention_mask is not None
        or abs(scaling - layer.d**-0.5) > 1e-7
    ):
        raise ValueError("only unpadded, single-sequence Llama inference is supported")
    if hasattr(layer, "prefill"):
        if layer.n == 0 and query.shape[2] > 1:
            # Full causal prompt attention, then compress once per layer.
            y = torch.nn.functional.scaled_dot_product_attention(
                query,
                key,
                value,
                is_causal=True,
                enable_gqa=query.shape[1] != key.shape[1],
            )
            layer.prefill(key[0], value[0])
            return y.transpose(1, 2), None
        q, k, v = [x[0].transpose(0, 1) for x in (query, key, value)]
        if len(q) == 1:
            return layer.step(q[0], k[0], v[0])[None, None], None
        y = torch.stack([layer.step(*inputs) for inputs in zip(q, k, v)])
        return y.unsqueeze(0), None
    q, k, v = [x[0].transpose(0, 1).float().numpy() for x in (query, key, value)]
    y = layer.chunk(q, k, v)
    return torch.from_numpy(y).to(query.dtype).unsqueeze(0), None


AttentionInterface.register("carrykv_packed", packed_attention)


@contextmanager
def packed_session(model, capacity, mode):
    if (
        not isinstance(model, LlamaForCausalLM)
        or model.device.type not in ("cpu", "cuda")
        or model.training
    ):
        raise ValueError("expected an eval-mode LlamaForCausalLM")
    if capacity > model.config.max_position_embeddings:
        raise ValueError("request exceeds model context")
    cache = PackedPast(model.config, capacity, mode, model.device)
    previous = model.config._attn_implementation
    try:
        model.config._attn_implementation = "carrykv_packed"
        yield cache
    finally:
        model.config._attn_implementation = previous


@torch.inference_mode()
def generate(model, input_ids, max_new_tokens=40, mode="carry"):
    """One unpadded input, no custom mask, no concurrent calls on this model."""
    if input_ids.ndim != 2 or input_ids.shape[0] != 1 or not input_ids.numel():
        raise ValueError("expected one nonempty unpadded prompt")
    with packed_session(model, input_ids.shape[-1] + max_new_tokens - 1, mode) as past:
        result = model.generate(
            input_ids=input_ids,
            attention_mask=torch.ones_like(input_ids),
            past_key_values=past,
            use_cache=True,
            do_sample=False,
            num_beams=1,
            max_new_tokens=max_new_tokens,
            pad_token_id=model.config.eos_token_id,
        )
        return result, sum(c.nbytes for c in past.packed)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--folder", type=Path, default=DEFAULT / "smol")
    p.add_argument(
        "--prompt",
        default="The water cycle is a natural process that moves water between the Earth's surface and the atmosphere. The first stage is",
    )
    p.add_argument("--tokens", type=int, default=40)
    p.add_argument("--device", choices=["cpu", "cuda"], default="cpu")
    p.add_argument("--mode", choices=["carry", "residue4"], default="carry")
    args = p.parse_args()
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
    ids = torch.tensor([tok.encode(args.prompt).ids], device=args.device)
    if args.device == "cuda":
        baseline = model.generate(
            input_ids=ids,
            attention_mask=torch.ones_like(ids),
            do_sample=False,
            num_beams=1,
            max_new_tokens=args.tokens,
            pad_token_id=model.config.eos_token_id,
        )
        print("HF SDPA", tok.decode(baseline[0].tolist()), flush=True)
    else:
        baseline, size = generate(model, ids, args.tokens, None)
        print("FP16 KV", size, "bytes", tok.decode(baseline[0].tolist()), flush=True)
    y, size = generate(model, ids, args.tokens, args.mode)
    print(args.mode, size, "KV bytes", tok.decode(y[0].tolist()), flush=True)
    print("Identical continuation:", torch.equal(baseline, y))
