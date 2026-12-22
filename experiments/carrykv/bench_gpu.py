"""Synthetic batch-one CUDA decode benchmark. No model or input downloads."""

import argparse
import json
import platform
from pathlib import Path
from time import perf_counter

import numpy as np
import torch
from torch.nn.functional import scaled_dot_product_attention
import triton

from gpu import GPUCache, GPUCodec
from verify_gpu import check


def measure(fn, repeats):
    for _ in range(12):
        fn()
    torch.cuda.synchronize()
    events = [torch.cuda.Event(enable_timing=True) for _ in range(repeats + 1)]
    start = perf_counter()
    events[0].record()
    for i in range(repeats):
        fn()
        events[i + 1].record()
    torch.cuda.synchronize()
    elapsed = (perf_counter() - start) * 1e6 / repeats
    us = [a.elapsed_time(b) * 1e3 for a, b in zip(events, events[1:])]
    return dict(
        median_us=float(np.median(us)),
        p95_us=float(np.percentile(us, 95)),
        wall_mean_us=elapsed,
    )


@torch.inference_mode()
def bench(n, h, qh, codec, repeats, breakdown=False):
    # Time a single append and attention at fixed occupancy. Payloads are
    # synthetic. Numerical comparisons use verify_gpu.py instead.
    d = codec.d
    c = GPUCache(n, h, qh, codec)
    c.hot.normal_()
    c.codes.random_(0, 256)
    c.scales.fill_(1.0)

    def rand(*shape):
        return torch.randn(shape, dtype=torch.float16, device="cuda")

    q, k, v = rand(qh, d), rand(h, d), rand(h, d)
    keys, values = rand(h, n, d), rand(h, n, d)

    def baseline():
        keys[:, -1].copy_(k)
        values[:, -1].copy_(v)
        return scaled_dot_product_attention(
            q[None, :, None, :], keys[None], values[None], enable_gqa=qh != h
        )

    def packed():
        c.n = n - 1
        return c.step(q, k, v)

    fp16_bytes = keys.nbytes + values.nbytes
    work = c.tmp.nbytes + c.out.nbytes
    shared = codec.rotation.nbytes + codec.book.nbytes + codec.grid.nbytes
    stats = dict(
        tokens=n,
        fp16_kv=fp16_bytes,
        packed_kv=c.nbytes,
        scratch_shared_across_sequential_layers=work,
        shared_tables=shared,
        kv_ratio=fp16_bytes / c.nbytes,
        kv_reduction_percent=100 * (1 - c.nbytes / fp16_bytes),
        ratio_with_buffers=fp16_bytes / (c.nbytes + work + shared),
    )
    # SDPA backend selection is PyTorch's default. Report transient allocator
    # peaks separately from persistent tensors and compilation.
    for name, fn in [("fp16", baseline), ("packed", packed)]:
        fn()
        torch.cuda.synchronize()
        torch.cuda.reset_peak_memory_stats()
        before = torch.cuda.memory_allocated()
        stats[name] = measure(fn, repeats)
        stats[name]["extra_peak_bytes"] = torch.cuda.max_memory_allocated() - before
    stats["speedup"] = stats["fp16"]["median_us"] / stats["packed"]["median_us"]
    if breakdown:

        def append():
            c.n = n - 1
            return c._append(q, k, v)

        # All attention-only probes read exactly the same packed history.
        # Test equality before timing either way of dispatching GQA.
        update = measure(append, repeats)
        qr = append()

        def shared_read():
            return c.attend(qr)

        def separate_read():
            return c.attend(qr, share_heads=False)

        torch.testing.assert_close(shared_read(), separate_read(), rtol=2e-4, atol=2e-5)
        shared_time = measure(shared_read, repeats)
        separate_time = measure(separate_read, repeats)
        ratio = separate_time["median_us"] / shared_time["median_us"]
        stats["breakdown"] = dict(
            rotate_and_append=update,
            attention_shared=shared_time,
            attention_separate=separate_time,
            sharing_speedup=ratio,
        )
        print(
            f"{n} tokens, append {update['median_us']:.1f} us, shared read {shared_time['median_us']:.1f} us, "
            f"separate read {separate_time['median_us']:.1f} us, sharing speedup {ratio:.2f}x",
            flush=True,
        )
    return stats


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--lengths", type=int, nargs="+", default=[256, 2048, 8192, 32768])
    p.add_argument(
        "--breakdown",
        action="store_true",
        help="Time writes and packed reads separately, with and without query sharing",
    )
    p.add_argument("--heads", type=int, default=8)
    p.add_argument("--queries", type=int, default=32)
    p.add_argument("--dim", type=int, choices=[64, 128], default=128)
    p.add_argument("--mode", choices=["carry", "residue4"], default="carry")
    p.add_argument("--repeats", type=int, default=100)
    p.add_argument("--out", type=Path, default=Path("gpu-results.json"))
    args = p.parse_args()
    if not torch.cuda.is_available():
        p.error("CUDA unavailable. Check nvidia-smi and the PyTorch CUDA wheel.")
    check("cuda")
    torch.manual_seed(22)
    codec = GPUCodec(args.dim, mode=args.mode)
    report = dict(
        device=torch.cuda.get_device_name(),
        torch=torch.__version__,
        cuda=torch.version.cuda,
        triton=triton.__version__,
        python=platform.python_version(),
        settings={**vars(args), "out": str(args.out)},
        results=[],
    )
    for n in args.lengths:
        stats = bench(n, args.heads, args.queries, codec, args.repeats, args.breakdown)
        report["results"].append(stats)
        print(
            f"{n:5d} tokens | KV {stats['kv_ratio']:.2f}x ({stats['kv_reduction_percent']:.1f}% less) | with buffers {stats['ratio_with_buffers']:.2f}x | "
            f"FP16 {stats['fp16']['median_us']:.1f} us | packed {stats['packed']['median_us']:.1f} us | "
            f"speedup {stats['speedup']:.2f}x",
            flush=True,
        )
        args.out.write_text(json.dumps(report, indent=2) + "\n")
