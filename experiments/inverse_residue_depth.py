"""Construct legal odd ancestors in prescribed residues. Integer-only proof checks."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from itertools import product
from math import gcd, lcm
from random import Random
import json


@lru_cache(None)
def parameters(m):
    assert m >= 5 and gcd(m, 6) == 1
    h, z = 1, 2
    while z != 1:
        z = 2*z % m
        h += 1
    b = 1
    while h % 3**b == 0:
        b += 1
    H = lcm(2, h)
    return h, b, H, 3*H


def ceiling_log3(m):
    a, j = 1, 0
    while a < m:
        j += 1
        a *= 3
    return j


def interval(k):
    assert k >= 2
    c = 3**(k-2)
    return 8*c-4, (33*c-1)//2


def digits(k, n):
    """Write n as sum 3^i*2^d_i with 0 <= d_i <= 3."""
    out = []
    while k > 2:
        lo, hi = interval(k-1)
        for d in range(4):
            a, rem = divmod(n-2**d, 3)
            if not rem and a % 3 and lo <= a <= hi:
                out.append(d)
                n, k = a, k-1
                break
        else:
            raise AssertionError('digit step')
    for d, e in product(range(4), repeat=2):
        if 2**d + 3*2**e == n:
            return out + [d, e]
    raise AssertionError('base case')


def modular_step(x, e, m):
    return (pow(2, e, m)*x-1)*pow(3, -1, m) % m


def lift(y, m, a, final=1):
    """Given nominal exponents with a consistent first b digits, realize in [3,L+2]."""
    h, b, H, L = parameters(m)
    B = 3**b
    z = [0]*(len(a)+1)
    z[-1] = final % B
    assert final % 3
    for i in range(len(a)-1, -1, -1):
        z[i] = (1+3*z[i+1])*pow(2, -a[i], B) % B
    assert y % B == z[0]
    path = []
    x = y
    for i, u in enumerate(a):
        e0 = 3 + (u-3) % H
        e, = [e for e in (e0, e0+H, e0+2*H)
              if (pow(2, e, 3*B)*x-1-3*z[i+1]) % (3*B) == 0]
        w, rem = divmod((x << e)-1, 3)
        assert not rem and w % 2 and w % 3
        assert x < w and w % B == z[i+1] and w % m == modular_step(x, u, m)
        assert 3 <= e <= L+2
        path.append(e)
        x = w
    return x, path


def construct(y, m, target, extra=0, final=1):
    """Return the actual ancestor and exponents, read from y outwards."""
    assert y > 0 and y % 3 and y % 2 and extra >= 0
    h, b, H, L = parameters(m)
    B = 3**b
    # The b-step prefix has exponents u,0,...,0 modulo H.
    u = next(i for i in range(2*B//3)
             if pow(2, i, B)*y % B == (B-1)//2)
    a = [u] + [0]*(b-1)
    x = y % m
    for e in a:
        x = modular_step(x, e, m)
    k = 2 + ceiling_log3(m) + extra
    lo, hi = interval(k)
    value = (x - 3**k - pow(3, k+1, m)*target) % m
    v = lo + (value-lo) % m
    if v % 3 == 0:
        v += m
    assert lo <= v <= hi and v % 3
    d = digits(k, v)
    assert sum(3**i * 2**j for i, j in enumerate(d)) == v
    sums = [0] + d + [0]
    a += [(a1-a2) % H for a1, a2 in zip(sums, sums[1:])]
    x, path = lift(y, m, a, final)
    assert x % m == target % m and x % B == final % B
    assert len(path) == b+k+1
    z = x
    for e in reversed(path):
        w = 3*z+1
        assert w & -w == 1 << e
        z = w >> e
    assert z == y
    return x, path


def audit_law(m, y, steps):
    """Independent dynamic count on (residue, ternary state) vs the marginal operator."""
    h, b, H, L = parameters(m)
    B = 3**b
    def edges(x, u):
        for e in range(3, L+3):
            t = (pow(2, e, 3*B)*u-1) % (3*B)
            if t % 3 == 0 and t % 9:
                yield modular_step(x, e, m), t//3
    state = Counter({(y % m, y % B): 1})
    comparisons = 0
    orbit = [pow(2, e, m) for e in range(H)]
    for i in range(1, b+steps+1):
        nxt = Counter()
        for (x, u), w in state.items():
            for pair in edges(x, u):
                nxt[pair] += w
        state = nxt
        assert sum(state.values()) == H**i
        marginal = Counter()
        for (x, _), w in state.items():
            marginal[x] += w
        if i == b:
            # Independent convolution of the orbit sums in the Fourier formula.
            initial = marginal
        if i > b:
            s = i-b
            product_law = Counter()
            unit = pow(3, -s, m)
            for x, w in initial.items():
                for a in orbit:
                    product_law[(a*x*unit - pow(3, -1, m)) % m] += w
            for j in range(2, s+1):
                nxt = Counter()
                scale = pow(3, -j, m)
                for x, w in product_law.items():
                    for a in orbit:
                        nxt[(x-a*scale) % m] += w
                product_law = nxt
            assert product_law == marginal
            predicted = Counter()
            for x, w in previous.items():
                for e in range(H):
                    predicted[modular_step(x, e, m)] += w
            assert predicted == marginal
            comparisons += m
        previous = marginal
    return comparisons


def main():
    rng = Random(750123)
    digit_tests = 0
    for k in range(2, 11):
        lo, hi = interval(k)
        for v in range(lo, hi+1):
            if v % 3:
                d = digits(k, v)
                assert len(d) == k and sum(3**i * 2**j for i, j in enumerate(d)) == v
                digit_tests += 1
    checks = steps = peak = 0
    for m in range(5, 151):
        if gcd(m, 6) > 1:
            continue
        B = 3**parameters(m)[1]
        for y in [1, 5, 361, 557]:
            for target in range(m):
                x, path = construct(y, m, target, target % 3, rng.choice([1, 2, B-1]))
                checks += 1
                steps += len(path)
                peak = max(peak, x.bit_length())
    large = []
    for m in [455, 1001, 1729, 7**3, 109, 163, 487, 5*7*11*13*17*19, 2**31-1]:
        h, b, H, L = parameters(m)
        x, path = construct(557, m, 1)
        large.append(dict(m=m, order=h, prefix=b, odd_steps=len(path),
                          shortened_steps=sum(path), bits=x.bit_length(), exponents=path))
        assert x % m == 1
    law_checks = sum(audit_law(m, y, 4)
                     for m in [5, 7, 13, 17, 19, 25, 35, 37, 73, 91] for y in [1, 5, 557])
    mode = []
    frontier = [557]
    for j in range(1, 7):
        frontier = [(x*2**e-1)//3 for x in frontier for e in range(3, 15)
                    if (x*2**e-1) % 3 == 0 and (x*2**e-1) % 9]
        assert len(frontier) == len(set(frontier)) == 4**j
        prob = Fraction(sum(x % 5 == 0 for x in frontier), len(frontier))
        assert prob == Fraction(1,5) + Fraction(3,10)*Fraction(-1,4)**(j-1)
        mode.append(str(prob))
    print(json.dumps(dict(mod5_from_557=mode, digit_tests=digit_tests, full_paths=checks,
                          verified_odd_steps=steps, peak_small_grid_bits=peak,
                          marginal_count_comparisons=law_checks, examples=large), indent=2))


if __name__ == '__main__':
    main()
