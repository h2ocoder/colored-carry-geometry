"""Exact word checks for research/Cycle-ternary-extension.md.

Depends on the companion height and product-transfer results for the
arithmetic range, window counts, and visits to 19 mod 32 in the first band.
"""
from fractions import Fraction as F
from itertools import product

from cycle_product_band import P, Q, WIDTH, number, one_sided
from cycle_product_transfer import anchored


def classes():
    # A state x = 11 mod 16 has forward digits 1,2,r.
    # If the two incoming digits are p,d then x = (1+3*(-1)^p)/2^d mod 9.
    digits = (1, 2, 3)

    def ternary(p, d):
        residue = (1+3*(-1)**p)*pow(2, -d, 9) % 9
        return next(j for j in range(6) if 2**j % 9 == residue)

    for h in (0, 1):
        yield 'B'+str(h), tuple((1, 2, r) for r in digits if int(r == 1) != h)
        yield 'S'+str(h), tuple((d, 1, 2) for d in digits if d % 2 != h)
        yield 'X'+str(h), tuple((d, 1, 2, r) for d, r in product(digits, repeat=2)
                               if (d+int(r == 1)) % 2 != h)
    for h in (0, 1, 2):
        yield 'T'+str(h), tuple((p, d, 1, 2) for p, d in product(digits, repeat=2)
                               if ternary(p, d) % 3 != h)

    # No generator of sign h and no target of opposite sign.
    for h in (0, 1):
        generators = tuple((p, d, 1, 2) for p, d in product(digits, repeat=2)
                           if ternary(p, d) % 3 and d % 2 == h)
        targets = tuple((d, 1, 3) for d in digits if d % 2 != h)
        yield 'M'+str(h), generators+targets
    yield 'Z', ((1, 3),)


def word_bounds(words, width, block, bits):
    paths = anchored(words, block, width)
    a = [number(paths, i) for i in range(block+1)]
    assert a[-1]**2 < 3**block
    for i in range(1, 2*block+1):
        n = a[-1]**(i//block)*a[i % block]
        assert (i <= block and 2*n < 1 << bits) or 4*8230*n*n < 3**(i-1)
    return a


def first_band():
    # The basic Z condition already follows from Cycle-height-exclusion.
    peak = F(0)
    intervals = []
    for a, b, end, hi in one_sided():
        cap = 1+int(F(3*b, 8*(a-hi*b)))
        if cap < 1 << 71:
            continue
        k = 1
        while 2*3**k <= 3*cap:
            k += 1
        assert k <= 172
        intervals.append((k, b))
    assert len(intervals) == 162
    for code, words in classes():
        if code == 'Z':
            continue
        counts = word_bounds(words, WIDTH, 512, 130)
        for k, b in intervals:
            peak = max(peak, F(counts[k], b))
        for i in range(512):
            assert counts[i]**4 <= 1 << (16+3*i)
        assert counts[512]**4 <= 1 << (3*512)
    assert peak < F(4, 5)
    print('Width 4, maximum small-period fraction', peak)
    assert F(1, 6000)+F(1, 4000) < min(F(1, 5*173), F(1, 2*1025), F(1, 2000))


def larger_bands():
    # Both log bounds are strict with room for 2^-20 per window.
    assert 19**125000 < 1 << (250000+280991)
    assert 24**1000000 < 5**1000000 << 2263035
    assert 1 << 20 > 500000
    for width, bits, long_block in (
        (Q+2*(P+1)+(1 << 20), 350, 768),
        ((224793*Q+99999)//100000, 1000, 2048),
        ((226304*Q+99999)//100000, 1200, 3072),
    ):
        for code, words in classes():
            block = long_block if code == 'Z' else (1536 if code == 'S1' else 384)
            word_bounds(words, width, block, bits)
        print('Width numerator', width, 'minimum period exponent', bits)
    assert F(1, 42002) > F(1, 100000)*2
    assert 12*334 > 4000 and 12*8334 > 100000


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    first_band()
    larger_bands()
