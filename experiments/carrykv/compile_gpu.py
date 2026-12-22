"""Offline Triton -> sm_89 compilation check, no driver or device required."""

from triton.backends.compiler import GPUTarget
from triton.compiler import ASTSource, compile
from gpu import _encode, _partial, _merge, merge_tile


def build(fn, types, constants, warps=4):
    sig = dict(
        zip(fn.arg_names, types.split() + ["constexpr"] * len(constants), strict=True)
    )
    vals = dict(zip(fn.arg_names[len(types.split()) :], constants, strict=True))
    src = ASTSource(fn, signature=sig, constexprs=vals)
    mod = compile(src, target=GPUTarget("cuda", 89, 32), options={"num_warps": warps})
    print(
        fn.__name__,
        constants,
        len(mod.asm["cubin"]),
        "bytes",
        mod.metadata.shared,
        "shared",
    )


if __name__ == "__main__":
    for d in [64, 128]:
        for incoming, pos in [(None, None), ("*fp32", None), ("*fp32", "*i64")]:
            sig = "*fp16 *fp32 *u8 *u8 *fp16 i32 i32"
            # Optional input pointers are interleaved with constexpr arguments.
            types = (
                sig.split()
                + ["constexpr"] * 4
                + [incoming or "constexpr", pos or "constexpr"]
                + ["constexpr"] * 2
            )
            vals = [8, d, 20, 32748, incoming, pos, 4, 16]
            consts = {
                name: v
                for name, v in zip(_encode.arg_names[7:], vals)
                if v not in ("*fp32", "*i64")
            }
            src = ASTSource(
                _encode,
                signature=dict(zip(_encode.arg_names, types, strict=True)),
                constexprs=consts,
            )
            mod = compile(
                src, target=GPUTarget("cuda", 89, 32), options={"num_warps": d // 64}
            )
            print("encode", d, incoming, pos, len(mod.asm["cubin"]))
        for group, share in [(1, 1), (2, 2), (3, 3), (4, 4), (3, 1), (4, 1)]:
            for device in [False, True]:
                build(
                    _partial,
                    "*fp32 *fp16 *fp32 *u8 *fp16 *fp32 "
                    + ("*i64" if device else "i32"),
                    [8, group, d, 20, 32748, 64, 512, share, device],
                    warps=8 if d == 128 else 4,
                )
        for b in [1, 16, 128, 512]:
            build(_merge, "*fp32 *fp32 i32", [d, 512, b, merge_tile(d, b)])
