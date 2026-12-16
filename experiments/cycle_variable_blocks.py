"""Exact checks for research/Cycle-variable-blocks.md. Standard Python 3."""
from itertools import combinations
from math import comb


def check():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    assert 2**19 < 3**12
    assert 4**50 * 3 > 64 * 3**50
    # F(19/12)^12 = 19^19 / (12^12 * 7^7).
    assert 19**19 * 25**12 * 2**12 > 12**12 * 7**7 * 27**12 * 3**18
    assert 27**100 > 8 * 201 * 25**100
    assert 27 * 201 > 25 * 203
    words = 0
    for h in range(1, 100):
        v = 3**h
        e = v.bit_length()
        u = 1 << e
        assert u // 2 < v < u
        cmax = 3**(h-1) + (u >> (h-1)) * (3**(h-1) - 2**(h-1))
        assert 2*cmax < u*(u-v), h
        if h <= 10:
            constants = [
                sum(3**(h-1-i) * (1 << t) for i, t in enumerate((0,) + rest))
                for rest in combinations(range(1, e), h-1)
            ]
            assert len(constants) == comb(e-1, h-1)
            assert max(constants) == cmax
            assert 3 * (u*u - 2*sum(constants)) > 4*u*len(constants)
            words += len(constants)
    print(f"Constants verified. Checked 99 fixed-point bounds and {words} words.")


if __name__ == "__main__":
    check()
