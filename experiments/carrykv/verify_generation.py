"""Test the token counter and both control paths without downloading a model."""

import torch
from transformers import LlamaConfig, LlamaForCausalLM
from bench_generate import trial


def check():
    torch.manual_seed(78)
    cfg = LlamaConfig(
        vocab_size=64,
        hidden_size=128,
        intermediate_size=192,
        num_hidden_layers=2,
        num_attention_heads=2,
        num_key_value_heads=1,
        max_position_embeddings=64,
        bos_token_id=1,
        eos_token_id=2,
        pad_token_id=0,
        attn_implementation="sdpa",
    )
    m = LlamaForCausalLM(cfg).eval()
    ids = torch.randint(3, 64, (1, 24))
    for dtype in [torch.float32, torch.float16]:
        m.to(dtype)
        ref, out = trial(m, ids, 8, None)
        if dtype == torch.float16:
            expected = m.generate(
                ids,
                attention_mask=torch.ones_like(ids),
                do_sample=False,
                max_new_tokens=8,
                min_new_tokens=8,
                pad_token_id=2,
            )
            assert out == expected[0, 24:].tolist()
        assert ref["kv_bytes"] == 2 * 31 * 4 * 64
        for mode in ("carry", "residue4"):
            stats, tokens = trial(m, ids, 8, mode)
            assert stats["kv_bytes"] == 2 * (20 * 4 * 64 + 11 * 68)
            assert (
                len(tokens) == 8 and stats["first_ms"] > 0 and stats["decode_tps"] > 0
            )
            assert m.config._attn_implementation == "sdpa"
    for n in [1, 43]:
        try:
            trial(m, ids, n, "carry")
        except ValueError:
            continue
        raise AssertionError("invalid request accepted")
    print("Token delivery, greedy generation, cache sizes and length limits passed.")


if __name__ == "__main__":
    check()
