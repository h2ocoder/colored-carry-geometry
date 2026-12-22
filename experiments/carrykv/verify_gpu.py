"""Run on CUDA, or TRITON_INTERPRET=1 on CPU. No model downloads."""

import os
import torch
from gpu import GPUCache, GPUCodec


def reference(cache, q):
    n = min(cache.n, cache.a)
    cold = cache.n - n
    x = cache.hot[:, :, :n].float()
    if cold:
        v = cache.codec.book[cache.codes[:, :, :cold].long()].flatten(-2)
        y = v * cache.scales[:, :, :cold, None].float()
        x = torch.cat([y, x], dim=2)
    k, v = x.repeat_interleave(cache.qh // cache.h, dim=1)
    scores = (
        torch.einsum("hd,htd->ht", q.float() @ cache.codec.rotation, k) / cache.d**0.5
    )
    return torch.einsum("ht,htd->hd", scores.softmax(-1), v) @ cache.codec.rotation.T


@torch.inference_mode()
def check(device):
    torch.manual_seed(141)
    for d, mode in [(64, "carry"), (128, "residue4")]:
        codec = GPUCodec(d, device, mode)
        c = GPUCache(141, 1, 2, codec)

        def rand(h):
            return torch.randn(h, d, device=device)

        # Cross the first rollover, then check multi-block merge with a partial tile.
        for i in range(22):
            q, k, v = rand(2), rand(1), rand(1)
            if i == 20:
                old = c.hot[:, :, 4].float().clone()
            got = c.step(q, k, v)
            if i == 20:
                scale = c.scales[:, :, 0].float()
                torch.testing.assert_close(
                    scale, old.square().mean(-1).sqrt(), rtol=0.001, atol=1e-6
                )
                z = (old / scale[:, :, None]).view(2, 1, d // 2, 1, 2)
                distances = (z - codec.book).square().sum(-1)
                chosen = distances.gather(
                    -1, c.codes[:, :, 0].long().unsqueeze(-1)
                ).squeeze(-1)
                torch.testing.assert_close(
                    chosen, distances.amin(-1), rtol=1e-4, atol=1e-6
                )
            torch.testing.assert_close(got, reference(c, q), rtol=2e-4, atol=2e-5)
        c.codes.random_(0, 256)
        c.scales.uniform_(0.2, 2)
        for n in [64, 65, 128, 140]:
            c.n = n
            q = rand(2)
            got = c.step(q, rand(1), rand(1))
            torch.testing.assert_close(got, reference(c, q), rtol=2e-4, atol=2e-5)
        print(
            f"{device} {mode} D={d}: packed attention and nearest-site checks passed",
            flush=True,
        )


if __name__ == "__main__":
    check("cpu" if os.getenv("TRITON_INTERPRET") == "1" else "cuda")
