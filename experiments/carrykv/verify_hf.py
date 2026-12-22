"""Independent check of the NumPy reference and Hugging Face adapter."""

import torch
from transformers import LlamaForCausalLM
from smol import Smol
from hf_demo import packed_session, generate
from cache import Codec
from stories import DEFAULT


def compare(label, a, b, threshold):
    log_a = a.log_softmax(-1)
    log_b = b.log_softmax(-1)
    kl = float((log_a.exp() * (log_a - log_b)).sum(-1).mean())
    agreement = float((a.argmax(-1) == b.argmax(-1)).float().mean())
    print(label, "KL", kl, "top1", agreement, flush=True)
    assert abs(kl) < threshold and agreement > 0.93


@torch.inference_mode()
def check():
    root = DEFAULT / "smol"
    ref = Smol(root)
    m = LlamaForCausalLM.from_pretrained(
        root, attn_implementation="eager", local_files_only=True
    ).eval()
    prompt = (
        "The river runs through the middle of the city. For more than a hundred years, "
        "a bridge has connected the neighborhoods on its two banks. In the early morning "
        "people cross it on their way to work, while fishing boats return to the harbor. "
        "In the evening, the lights of the city reflect on the water."
    )
    ids = ref.tok.encode(prompt).ids
    x = torch.tensor([ids])
    base = m(x, use_cache=False).logits[0]
    for name in (None, "carry"):
        with packed_session(m, len(ids), name) as history:
            y = m(x, past_key_values=history, use_cache=True).logits[0]
            assert all(c.n == len(ids) for c in history.packed)
        assert m.config._attn_implementation == "eager"
        if name is None:
            compare("HF FP32 vs HF FP16 KV", base, y, 1e-4)
        z = torch.from_numpy(ref.forward(ids, Codec(64, name) if name else None))
        compare(f"HF vs NumPy ({name or 'fp16'})", y, z, 0.002 if name else 0.0001)
        result, _ = generate(m, x, 3, name)
        assert int(result[0, len(ids)]) == int(y[-1].argmax())
    try:
        generate(m, x.repeat(2, 1))
    except ValueError:
        pass
    else:
        raise AssertionError("batch must be rejected")
    print("HF integration checks passed")


if __name__ == "__main__":
    check()
