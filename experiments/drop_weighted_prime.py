"""Rational certificates for research/Drop-weighted-prime.md."""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations
from math import gcd

from cycle_excursion_cost import average, base_checks
from cycle_product_band import log_bounds

S = 72_057_431_991
N = 114_208_327_604
MINIMUM = 1 << 71
H = F("0.41504")
DENSITY = F("0.0527")


def numerical_checks():
    # log_bounds(x, b) encloses 2^(b-1) ln((x+1)/(x-1)).
    b = 192
    scale = 1 << (b-1)
    l2, u2 = log_bounds(3, b)
    l3, u3 = log_bounds(2, b)
    l87, u87 = log_bounds(15, b)
    lo, hi = F(l3, u2), F(u3, l2)
    mu_lo = F(N*l2-S*u3, S*scale)
    assert 3*MINIMUM*mu_lo > F("0.54174") > F(1, 2)
    assert (4*MINIMUM-6)*mu_lo > F("0.72231")
    assert F(2)-lo < H and F(2)-F(N, S) < H
    assert F(2, 3) < F(l2, scale) < F(u2, scale) < F(7, 10)

    q, p = 190537, 301994
    eps = F(1, 10**6)
    assert gcd(p, q) == 1
    assert max(abs(q*lo-p), abs(q*hi-p))+F(q, 2*MINIMUM) < eps
    # exp(t) <= 1/(1-t), 1-exp(-x) >= x-x*x/2.
    t, x = 2*eps*F(u2, scale), F(l2, q*scale)
    assert 0 < t < 1 and 0 < x < 1
    assert 1/((1-t)*2*q*(x-x*x/2)) < F("0.72136")
    margin = F("0.72231")-F("0.72136")
    assert margin == F("0.00095")
    assert F(3, 2)*margin == F("0.001425")
    assert 0 < 665*lo-1054 < 665*hi-1054 < F("0.000063")
    assert F("0.000063")+F(665, 2*MINIMUM) < F("0.000064")
    assert (F("0.001425")-F("0.000064"))*S > 665*H+1
    print("Elementary double landing passed.")

    base_checks()
    assert average(8, 13) < F("0.15058")
    assert 80*3**42 >= F(4*(1 << 72), 3)
    assert 4*F(u2, scale)/125 < F(1, 40)
    assert (1 << 36) < S
    assert (36-7-hi)/42 > F("27.415")/42
    assert F("0.8")-F(scale, 42*l2) > F("27.415")/42
    assert F(u87, l2) < F("0.19265")
    assert 3-F(l87, u2) < F("2.80736")
    assert (F("27.415")/42-F("0.15058")-H*F("0.19265")+8*margin
            > (F(16, 3)+F("2.80736"))*DENSITY)
    print("Narrow-band density exceeds", DENSITY)

    assert 12*lo > 19 and 1+12*H < 6 and H > F(4, 12)
    assert F(12*N, S)-19 < F("0.01956")
    assert ((DENSITY-F("0.01956"))/5-F(1, 151))*S > 1
    assert F(306, 2*MINIMUM) < 485-306*hi < 485-306*lo < F("0.001475")
    factor = sum(1+306*(H-F(h, 12)) for h in range(5))
    assert factor == 5+306*(5*H-F(10, 12))
    assert DENSITY-F("0.01956")-5*F("0.001475") > factor/15000
    assert S//151+1 == 477_201_537 and S//15000+1 == 4_803_829
    print("At base counts:", S//15000+1, "destinations and", S//151+1,
          "excess starts.")


def cyclic_lists():
    """Check the pure ordering steps, cutting at the minimum (zero)."""
    count = 0
    for length in range(2, 10):
        for perm in permutations(range(1, length)):
            seq = perm+(0,)
            arrivals = Counter()
            for i, x in enumerate(perm):
                landing = next(y for y in seq[i+1:] if y < x)
                arrivals[landing] += 1
            rises = {x for i, x in enumerate(seq) if x < seq[(i+1) % length]}
            assert len(arrivals) == length-len(rises)
            assert sum(k-1 for k in arrivals.values()) == len(rises)-1
            marks = [i for i, y in enumerate(seq) if arrivals[y] >= 2]
            if not marks:
                assert list(seq) == sorted(seq, reverse=True)
            else:
                for i, j in zip(marks, marks[1:]+[marks[0]+length]):
                    roots = [x for x in (seq+seq)[i:j] if x in rises]
                    assert roots == sorted(roots)
            count += 1
    print("Cyclic ordering checks passed on", count, "lists.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    numerical_checks()
    cyclic_lists()
