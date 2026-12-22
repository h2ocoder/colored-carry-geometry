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
        build(_encode, "*fp16 *fp32 *u8 *fp16 i32 i32", [8, d, 20, 32748])
        build(
            _partial,
            "*fp32 *fp16 *fp32 *u8 *fp16 *fp32 i32 i32",
            [8, 4, d, 20, 32748, 64, 512],
            warps=8 if d == 128 else 4,
        )
        for b in [1, 16, 128, 512]:
            build(_merge, "*fp32 *fp32 i32", [d, 512, b, merge_tile(d, b)])
