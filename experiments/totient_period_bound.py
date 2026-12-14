#!/usr/bin/env python3
"""Exact checks for the divisor-sensitive companion-period inequality."""
from collections import Counter
from fractions import Fraction
from math import gcd, prod
from random import Random
import json

DIVISORS = (5, 7, 11, 13, 35, 55, 77, 385)

def phi(d):
    return sum(gcd(a, d) == 1 for a in range(1, d+1))

def check(k, t, r, odd, d):
    h = 2*phi(d)
    u = (r//d*phi(d)+8)//9
    assert r%d == 0 and gcd(r, 6) == 1 and 8*t < 3*k
    assert len(odd) == t and len(set(odd)) == t
    for i, a in enumerate(sorted(odd), 1):
        assert gcd(a, 6*r) == 1
        assert h*a >= 6*d*(i-h)
    if t >= h:
        # The binomial product bound; avoid constructing huge binomial
        # coefficients for arbitrary large r by testing each rank factor.
        for j, a in enumerate(sorted(odd)[h:], 1):
            assert j*(3*a+r) <= 3*a*(j+u)
    else:
        assert 2**k <= (r+3)**t
    # Check the exact multiplier identity and strict power bound without
    # allocating a power of two with exponent proportional to r.
    assert prod(3*a+r for a in odd) == 2**k*prod(odd)
    exponent = k+8*h-8*u
    assert exponent < 0 or 2**exponent < (r+3)**(4*h)
    return t >= h

def periodic(word):
    k, t = len(word), sum(word)
    H = 0
    for i, bit in enumerate(word):
        if bit:
            H = 3*H+2**i
    y = Fraction(H, 2**k-3**t)
    a, r = y.numerator, y.denominator
    x, seen, odds = a, set(), []
    for bit in word:
        if x in seen:
            return None
        seen.add(x)
        assert x%2 == bit
        if bit:
            odds.append(x)
            x = (3*x+r)//2
        else:
            x //= 2
    assert x == a
    return r, odds

def run():
    rng = Random(20261214)
    counts, long = Counter(), Counter()
    primitive, tested = 0, 0
    for _ in range(12000):
        k = rng.randrange(25, 121)
        t = rng.randrange(1, (3*k-1)//8+1)
        positions = set(rng.sample(range(k), t))
        word = tuple(int(i in positions) for i in range(k))
        result = periodic(word)
        tested += 1
        if result is None:
            continue
        primitive += 1
        r, odd = result
        for d in DIVISORS:
            if r%d == 0:
                counts[d] += 1
                long[d] += check(k,t,r,odd,d)
    # Exercise the rank argument even for large d, where the sampled
    # periodic words are too short to have t >= h.
    rank_checks = 0
    for d in DIVISORS:
        h = 2*phi(d)
        for mult in (1, 5, 7, 11):
            r = d*mult
            u = (mult*phi(d)+8)//9
            odd = []
            a = 1
            while len(odd) < h+50:
                if gcd(a,6*r) == 1:
                    odd.append(a)
                a += 2
            for i,a in enumerate(odd,1):
                assert h*a >= 6*d*(i-h)
                if i > h:
                    j = i-h
                    assert j*(3*a+r) <= 3*a*(j+u)
                rank_checks += 1
    # Conditional numerical consequences of the previously imported
    # inequality 53*k > 11550000000000; use exact integer upper bounds.
    bounds = {}
    for d,R in ((5,306_000_000_000),(7,286_000_000_000),(35,357_000_000_000)):
        h = 2*phi(d)
        u = ((R//d)*phi(d)+8)//9
        B = (R+3).bit_length()
        K = 8*u+4*h*(B-2)
        assert 53*K < 11_550_000_000_000
        bounds[d] = dict(R=R,h=h,u=u,log_upper=B,period_upper=K)
    return dict(seed=20261214,words_tested=tested,primitive_words=primitive,
                divisor_checks=dict(counts),ranked_tail_checks=dict(long),
                synthetic_rank_checks=rank_checks,conditional_bounds=bounds)

if __name__ == '__main__':
    print(json.dumps(run(),indent=2,sort_keys=True))
