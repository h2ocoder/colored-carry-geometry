"""Exact mixed-character certificates. No numerical logarithms or trig."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import factorial, gcd
from random import Random
import json
from window_divisors import carry

if not __debug__:
    raise RuntimeError("Enable assertions")


def constants():
    # p = log_3 2. Binary entropy is decreasing to the right of 1/2.
    assert 3**6309 < 2**10000 and 3**631 > 2**1000
    assert 2**9500 * 6309**6309 * 3691**3691 > 10000**10000
    assert 2**949 * 631**631 * 369**369 < 1000**1000
    assert 631**50 < 2**39*369**50  # lambda < .78
    assert F(78, 100)*F(64, 100) < F(1, 2)
    assert 2*631*369 > 460000
    assert 3**68 > 2**107      # .68 log2(3) > 1.07
    assert F(17, 16) < F(107, 100)
    # Residual exponential saving in the two-term contradiction,
    # with height <= 2^(4n) and n=J+ceil(J/800) <= 801*d.
    assert F(107, 100)-F(17, 16) > F(4*801, 1000000)
    blocks = 350
    assert blocks*F(68, 100)+1 < F(31, 100)*801
    # Lower bounds for exp(8*.46*R/169) and log 2 by positive series.
    y = 8*F(46, 100)*blocks/169
    assert sum(y**j/factorial(j) for j in range(21)) > 1900
    assert 2*(F(1, 3)+F(1, 81)) > F(69, 100)
    penalty = F(801, 800)*F(12, 1900)/(4*blocks*F(69, 100))
    assert penalty < F(66, 10**7)
    full = F(1, 20*800)-penalty
    high = full - F(8, 10)*F(64, 100)*F(4, 100000)
    low = F(949, 1000)*F(4, 100000)-F(51, 1000)/2**16
    assert full > F(54, 10**6) and min(high, low) > F(34, 10**6)
    a = F(949, 1000)
    tiny = F(1, 10**6)
    cut = F(552, 10**7)
    assert 64*F(801, 800)+16 < 81
    assert full - F(8, 10)*F(64, 100)*tiny > cut
    assert (a + F(51, 1000)/2**16)*(1-tiny)**64 < a-cut
    assert F(559, 10)*tiny - tiny/2 > 55*tiny
    assert F(7, 10)*(a-55*tiny) > F(65, 100) == 1-F(7, 10)/2
    assert tiny + F(7, 10)*F(2, 800*64) < 40*tiny
    return dict(residue_density_power="13/20", repeated_levels=64, late_saving=str(55*tiny), penalty_upper=str(penalty), high_saving_lower=str(high),
                low_saving_lower=str(low), survival_saving_lower=str(full))


def centered(x, mod):
    return (x+mod//2) % mod - mod//2


def phase(n, s, j, t, k, l, m, q):
    # Common denominator at time j is m*2^(n-j).
    z = 2**(n-j)
    return centered(-q*k*m*pow(m*3**(t+1), -1, z)
                    + l*pow(2, j, m)*pow(3, s-t-1, m)*z, m*z)


def test_swaps():
    checked = 0
    for n in range(2, 11):
        for w in product((0, 1), repeat=n):
            s = sum(w)
            for j in range(n-1):
                if w[j:j+2] != (0, 1):
                    continue
                v = w[:j]+(1, 0)+w[j+2:]
                for m, q, k, l in [(1, 1, 1, 0), (5, 3, -5, 2), (35, 1, 2, 17)]:
                    z = 2**n
                    diff = carry(w)-carry(v)
                    d = (-q*diff*pow(3**s*m, -1, z)) % z
                    f = phase(n, s, j, sum(w[:j]), k, l, m, q)
                    assert (k*d*m + l*diff*z - f*2**j) % (m*z) == 0
                    checked += 1
    return checked


def rough(z):
    assert z
    z = abs(z)
    for p in (2, 3):
        while z % p == 0:
            z //= p
    return z


def trial(n, s, j, t, b, K, m, q, stats, examples):
    # b lists the counts of all pairs, including the final phase observation.
    ds = sum(b[:-1])
    if 3**ds <= 2*q*K*m**2 or 2**(n-j) <= 2*q*K*m:
        return
    grouped = {}
    den = m*2**(n-j)
    stats["blocks"] += 1
    for k in range(-K, K+1):
        for l in range(m):
            h = []
            prefix = t
            for i, e in enumerate(b):
                h.append(4**i*phase(n, s, j+2*i, prefix, k, l, m, q))
                prefix += e
            digits = []
            for i, e in enumerate(b[:-1]):
                d, rem = divmod(4*h[i]-3**e*h[i+1], den)
                assert rem == 0 and -6 <= d <= 6
                digits.append(d)
            a = sum(d != 0 for d in digits)
            assert 16*den**2*a <= 169*sum(min(den, 4*abs(v))**2 for v in h)
            stats["frequency_paths"] += 1
            stats["digits"] += len(digits)
            key = tuple(digits)
            if key in grouped:
                k0, l0, h0 = grouped[key]
                assert k != k0
                diff = h[0]-h0
                assert diff % 3**ds == 0 and abs(diff) < den
                u = m*3**(t+1)*diff
                v = -q*(k-k0)*m-u
                assert u and v and u+v and v % 2**(n-j) == 0
                ratio = F(rough(u)*rough(v)*abs(u+v), max(abs(u), abs(v)))
                assert ratio <= F(2*q*K*m**3, 3**ds)
                stats["collisions_with_first"] += 1
                if len(examples) < 3:
                    examples.append(dict(n=n, s=s, j=j, t=t, counts=b, K=K, M=m, Q=q,
                                         first=[k0, l0], second=[k, l], digits=digits,
                                         U=u, V=v, ratio=str(ratio)))
            else:
                grouped[key] = k, l, h[0]


def paths():
    stats = Counter()
    examples = []
    # Deliberately short blocks. The asymptotic injection can fail here.
    for n in range(6, 19):
        for j in range(0, n-3, 2):
            for t in range(j+1):
                for first in (1, 2):
                    trial(n, t+first+1, j, t, [first, 1], 1, 1, 1, stats, examples)
    assert examples
    rng = Random(23731)
    for n in (36, 64, 128, 256, 512, 1024):
        for _ in range(80):
            length = rng.randint(6, min(n//4, 32))
            j = rng.randint(0, n-2*length)
            b = [sum(rng.randrange(5)<3 for _ in range(2)) for _ in range(length)]
            t = (3*j)//5
            s = t + sum(b) + 3*(n-j-2*length)//5
            trial(n, s, j, t, b, 4, rng.choice((1, 5, 7, 11, 25)), 1, stats, examples)
    return dict(stats=stats, finite_collisions=examples)


if __name__ == "__main__":
    print(json.dumps(dict(constants=constants(), swap_checks=test_swaps(), **paths()), indent=2))
