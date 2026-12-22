"""Small local GQA model. Check both ordinary and fixed-position decoding."""

import os
import torch
from transformers import LlamaConfig, LlamaForCausalLM
from bench_generate import trial
from graph_decode import measure_replay


class IDs:
    @staticmethod
    def decode(tokens):
        return str(tokens)


@torch.inference_mode()
def check():
    torch.manual_seed(97)
    device = "cpu" if os.getenv("TRITON_INTERPRET") == "1" else "cuda"
    config = LlamaConfig(
        vocab_size=128,
        hidden_size=192,
        intermediate_size=256,
        num_hidden_layers=2,
        num_attention_heads=3,
        num_key_value_heads=1,
        max_position_embeddings=256,
        eos_token_id=2,
        pad_token_id=0,
        attn_implementation="sdpa",
    )
    model = LlamaForCausalLM(config).to(device=device, dtype=torch.float16).eval()
    for length, count, mode in [
        (1, 4, "carry"),
        (19, 6, "residue4"),
        (62, 6, "carry"),
        (129, 5, "residue4"),
    ]:
        ids = torch.randint(3, 128, (1, length), device=device)
        _, expected = trial(model, ids, count, mode)
        r = measure_replay(model, ids, count, 2, mode, expected, IDs)
        assert r["captured"] == (device == "cuda")
        assert model.config._attn_implementation == "sdpa"
        print(device, length, count, mode, "passed", flush=True)


if __name__ == "__main__":
    check()
