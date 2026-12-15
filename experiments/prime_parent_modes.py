"""Exact local covers of odd Collatz parents, their character spectrum and depth two."""
from collections import Counter
from itertools import product
from math import gcd, isqrt
import json

PRIMES = (3, 5, 7, 13)
Q = (9, 5, 7, 13)
G = (2, 2, 3, 2)
ORDERS = (6, 4, 6, 12)
M = 4095


def prime(n):
    return n > 1 and all(n % d for d in range(2, isqrt(n)+1))


def parents(y):
    for e in range(1, 13):
        n = (y << e) - 1
        if n % 3 == 0:
            yield e, n // 3


def odd_step(x):
    n = 3*x + 1
    return n // (n & -n)


def divisors(x):
    return [p for p in PRIMES if x % p == 0]


def vector(x):
    return tuple(next(j for j in range(d) if pow(g, j, m) == x % m)
                 for m, g, d in zip(Q, G, ORDERS))


def phase(a, b):
    """Character exponent in twelfths of a turn."""
    return sum(i*j*(12//d) for i, j, d in zip(a, b, ORDERS)) % 12


def main():
    assert all(len({pow(g, j, m) for j in range(d)}) == d
               for m, g, d in zip(Q, G, ORDERS))
    covered = []
    first = Counter()
    for y in range(1, 2*M, 2):
        if y % 3 == 0:
            continue
        ps = list(parents(y))
        assert len(ps) == 6 and all(odd_step(x) == y for _, x in ps)
        c = sum(not divisors(x) for _, x in ps)
        first[c] += 1
        if not c:
            covered.append(y)
    assert len(covered) == 24 and min(covered) == 361
    H = {pow(2, j, M) for j in range(12)}
    ratio = 743 * pow(361, -1, M) % M
    assert ratio == 2543 and ratio not in H and pow(ratio, 3, M) == 512
    assert {y % M for y in covered} == {y*h % M for y in [361, 743] for h in H}
    assert all(gcd(y, M) == 1 for y in covered)
    v, w = vector(2), vector(ratio)
    # Direct Fourier sums in Z[zeta_12], zeta_12^4 = zeta_12^2 - 1.
    def reduce_poly(terms):
        coeff = [0]*12
        for t in terms:
            coeff[t % 12] += 1
        for i in range(11, 3, -1):
            coeff[i-2] += coeff[i]
            coeff[i-4] -= coeff[i]
        return tuple(coeff[:4])
    V = [vector(y) for y in covered]
    by_support = Counter()
    by_energy = Counter()
    amplitudes = Counter()
    for a in product(*(range(d) for d in ORDERS)):
        phases = [phase(a, z) for z in V]
        exact = reduce_poly(i-j for i in phases for j in phases)
        if phase(a, v):
            magnitude = 0
        else:
            assert phase(a, w) in (0, 4, 8)
            magnitude = 1 if phase(a, w) else 2
            k = sum(i != 0 for i in a)
            by_support[k] += 1
            by_energy[k] += magnitude**2
            if k == 1:
                assert a == (0, 0, 3, 0)
        assert exact == ((12*magnitude)**2, 0, 0, 0)
        amplitudes[magnitude] += 1
    assert amplitudes == {0: 1584, 1: 96, 2: 48}
    assert [by_energy[i] for i in range(5)] == [4, 4, 32, 100, 148]
    assert sum(by_energy.values()) == 144**2//72
    second = Counter()
    for y in range(1, 6*M, 2):
        if y % 3 == 0:
            continue
        zs = [z for _, x in parents(y) if x % 3 for _, z in parents(x) if z % 3]
        assert len(zs) == len(set(zs)) == 16
        assert all(odd_step(odd_step(z)) == y for z in zs)
        second[sum(not divisors(z) for z in zs)] += 1
    assert min(second) == 4 and max(second) == 14 and sum(second.values()) == 8190
    examples = []
    for y, x, z in [(361, 481, 641), (557, 371, 63317), (2419, 51605, 34403)]:
        assert y in covered and prime(z) and not prime(x)
        assert odd_step(z) == x and odd_step(x) == y
        examples.append(dict(odd_path=[z, x, y], target_prime=prime(y),
                             parent_divisors={e: divisors(t) for e, t in parents(y)}))
    # Infinite arithmetic progression of composite targets with a prime grandparent.
    assert gcd(641, 14560*19) == 1 and 16*8190 == 9*14560
    assert (16*361-7) == 9*641 and 361 == 19**2
    print(json.dumps(dict(covered_mod_8190=covered, depth_one_counts=dict(sorted(first.items())),
                          depth_two_counts=dict(sorted(second.items())),
                          depth_two_paths=16*sum(second.values()), examples=examples,
                          amplitudes_in_144ths=dict(sorted(amplitudes.items())),
                          support_counts=dict(sorted(by_support.items())),
                          support_energy_in_144ths_squared=dict(sorted(by_energy.items()))),
                     indent=2))


if __name__ == '__main__':
    main()
