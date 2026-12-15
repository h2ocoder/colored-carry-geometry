"""Polynomial-sized lift parameters and the fixed-factor obstruction."""
from math import gcd, prod
import json
from prime_cuts import path
from prime_lifts import small_product
from window_divisors import carry
from fixed_count_cuts import critical

if not __debug__:
    raise RuntimeError("Enable assertions")


def witness(q, w, k, small):
    n, s = len(w), sum(w)
    period = 2**n
    r = -q*carry(w)*pow(3**s, -1, period) % period
    xs = path(r, n, q)
    assert [x % 2 for x in xs[:-1]] == w
    high = []
    coefficients = []
    t = 0
    for i, x in enumerate(xs):
        a, b = 2*x+q, 2**(n-i+1)*3**t
        unit = gcd(a, b)
        if 4*(n-i) <= s and unit**2 >= 3**s:
            high.append(i)
        assert gcd(a//unit, b//unit) == 1
        coefficients.append((a, b))
        if i < n:
            t += w[i]
    if 3**s > q**4:
        assert len(high) <= 1
    for u in range(k, min(2*k, k+2048)):
        z = [a+b*u for a, b in coefficients]
        all_z = prod(z)
        for y in z:
            bad = small*(all_z//y)
            while (v := gcd(y, bad)) > 1:
                y //= v
            if y == 1:
                break
            assert y > (n+1)**2 and gcd(y, bad) == 1
        else:
            seed = r + period*u
            assert z == [2*x+q for x in path(seed, n, q)]
            return u-k, bool(high), seed.bit_length()
    raise AssertionError((q, w, k))


def run(q, n):
    k = n**3 * (n-1).bit_length()**3
    small = small_product((n+1)**2)
    offsets, high, max_bits = [], 0, 0
    for v in range(1 << n):
        if 3*v.bit_count() < n:
            continue
        w = [(v >> i) & 1 for i in range(n)]
        shift, exceptional, bits = witness(q, w, k, small)
        offsets.append(shift)
        high += exceptional
        max_bits = max(bits, max_bits)
    return dict(Q=q, length=n, K=k, words=len(offsets), with_high_fixed_factor=high,
                first_lift_success=offsets.count(0), maximum_shift=max(offsets),
                maximum_bits=max_bits)


def obstruction(n):
    s = critical(n)
    w = [0]*(n-s-1) + [1]*s + [0]
    end = ((n+1)**2 - 1)//2
    for u in range(end+1):
        x = 2**(n-s-1)*(2**s*(2*u+1)-1)
        xs = path(x, n)
        assert [y % 2 for y in xs[:-1]] == w
        assert 2*xs[-1]+1 == 3**s*(2*u+1)
        assert 2*u+1 <= (n+1)**2 and x//2**n == u
    return dict(n=n, s=s, initial_lifts_excluded=end+1,
                minimum_seed_bits=(2**n*(end+1)).bit_length())


if __name__ == "__main__":
    print(json.dumps(dict(census=[run(q, n) for q in (1, 3) for n in (8, 10, 12)],
                          obstruction=[obstruction(n) for n in (8, 16, 32, 64, 108, 192)]),
                     indent=2))
