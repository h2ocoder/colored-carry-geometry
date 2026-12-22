"""Run on CUDA, or TRITON_INTERPRET=1 on CPU. No model downloads."""

import os
import torch
from gpu import GPUCache, GPUCodec, _encode, _merge, merge_tile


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


def check_encoder(codec):
    """Exercise the outer grid, subnormals, ties and a dense sample of inner cells."""
    device, d = codec.device, codec.d
    n = 16 if device.type == "cpu" else 256
    raw = torch.randn(2, 1, n, d, dtype=torch.float16, device=device)
    raw[:, :, 0:4].zero_()
    raw[:, :, 1, 0] = 65504
    raw[:, :, 2, 1] = -1
    raw[:, :, 3, 0] = 2**-24
    codes = torch.empty(2, 1, n, d // 2, device=device, dtype=torch.uint8)
    scales = torch.empty(2, 1, n, device=device, dtype=torch.float16)
    _encode[(2, n)](
        raw, codec.book, codec.grid, codes, scales, 0, 0, 1, d, n, n, num_warps=d // 64
    )
    expected = raw.float().square().mean(-1).sqrt().clamp_min(2**-24)
    torch.testing.assert_close(scales.float(), expected, atol=2**-24, rtol=0.001)
    pairs = (raw.float() / scales.float()[..., None]).reshape(-1, 1, 2)
    # Bound the temporary size even on the 4080.
    for part, labels in zip(pairs.split(2048), codes.flatten().split(2048)):
        distances = (part - codec.book).square().sum(-1)
        best = distances.amin(-1)
        got = distances.gather(1, labels.long()[:, None])[:, 0]
        torch.testing.assert_close(got, best, rtol=1e-5, atol=1e-6)


def check_groups(device):
    for d, h, g in ((64, 3, 3), (128, 8, 4)):
        n = 135 if device == "cpu" else 4097
        codec = GPUCodec(d, device, "carry")
        layer = GPUCache(n + 65, h, g * h, codec)
        layer.hot.normal_()
        layer.codes.random_(0, 256)
        layer.scales.uniform_(0.2, 1.2)
        layer.n = n - 1
        # The static replay grid has two unused tiles. Verify grouped
        # reductions against a dense reference including nonzero KV offsets.
        layer.device_position = torch.tensor([n - 1], device=device)
        for _ in range(2):
            q = torch.randn(g * h, d, device=device)
            k, v = torch.randn(2, h, d, device=device)
            got = layer.step(q, k, v)
            torch.testing.assert_close(got, reference(layer, q), rtol=3e-4, atol=3e-5)
            unshared = layer.attend(q @ codec.rotation, share_heads=False)
            torch.testing.assert_close(got, unshared, rtol=3e-4, atol=3e-5)
            layer.device_position.add_(1)
        print(f"{device} {h} KV heads, {g * h} query heads, D={d} passed", flush=True)


@torch.inference_mode()
def check(device):
    torch.manual_seed(141)
    check_groups(device)
    for d, mode in [(64, "carry"), (128, "residue4")]:
        codec = GPUCodec(d, device, mode)
        check_encoder(codec)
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
        # Check nonzero KV head offsets, mixed precision and workspace reuse.
        other = GPUCache(141, 2, 4, codec)
        shared = GPUCache(141, 2, 4, codec, workspace=(other.tmp, other.out))
        for layer in (other, shared, other):
            layer.n = 139
            layer.hot.normal_()
            layer.codes.random_(0, 256)
            layer.scales.fill_(1)
            q = rand(4).half()
            got = layer.step(q, rand(2).half(), rand(2).half())
            torch.testing.assert_close(
                got.float(), reference(layer, q), rtol=0.001, atol=0.0002
            )
        # Bulk prompt packing must agree with streaming, including a wrapped tail.
        for n in (7, 20, 25, 39):
            bulk = GPUCache(45, 1, 2, codec)
            stream = GPUCache(45, 1, 2, codec)
            kv = torch.randn(2, 1, n, d, device=device)
            bulk.prefill(kv[0], kv[1])
            for i in range(n):
                stream.step(rand(2), kv[0, :, i], kv[1, :, i])
            inputs = rand(2), rand(1), rand(1)
            torch.testing.assert_close(
                bulk.step(*inputs), stream.step(*inputs), rtol=2e-4, atol=2e-5
            )
        # Cover the largest tiled merge with the final block masked.
        tmp = torch.randn(2, 512, d + 2, device=device)
        tmp[:, :, d + 1].abs_().add_(1)
        out = torch.empty(2, d, device=device)
        tile = merge_tile(d, 512)
        _merge[(2, d // tile)](tmp, out, 511, d, 512, 512, tile)
        w = tmp[:, :511, d].softmax(-1)
        expected = (tmp[:, :511, :d] * w[:, :, None]).sum(1) / (
            tmp[:, :511, d + 1] * w
        ).sum(1, keepdim=True)
        torch.testing.assert_close(out, expected, atol=1e-6, rtol=1e-4)
        print(
            f"{device} {mode} D={d}: packed attention and nearest-site checks passed",
            flush=True,
        )


if __name__ == "__main__":
    check("cpu" if os.getenv("TRITON_INTERPRET") == "1" else "cuda")
