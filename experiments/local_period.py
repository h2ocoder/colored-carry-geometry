"""Test rational period locking and the torsion-projector reduction by direct carries."""
import json
from itertools import combinations, product
from collections import Counter
from math import gcd, isqrt

ROOTS = ((1, 0), (0, 1), (-1, -1))


def order(A, B, q):
    assert gcd(A*B, q) == 1
    x, e = A % q, 1
    while x != pow(B, e, q):
        e += 1
        x = x*A % q
    return e


def divisors(n):
    return sorted({j for i in range(1, isqrt(n)+1) if n % i == 0 for j in (i, n//i)})


def census(k, positions, d):
    s = len(positions)
    A, B = 3**s, 2**k
    M = abs(B**d-A**d)
    weights = [3**(s-1-i)*2**j for i, j in enumerate(positions)]
    den = Counter()
    overstretched = 0
    for word in product(ROOTS, repeat=s*d):
        u, v = 0, 0
        for i in range(d):
            block = word[i*s:(i+1)*s]
            u = A*u + B**i * sum(h*c[0] for h, c in zip(weights, block))
            v = A*v + B**i * sum(h*c[1] for h, c in zip(weights, block))
        q = M // gcd(M, u, v)
        den[q] += 1
        # Minimal period under rotation by whole base blocks.
        period = next(e for e in range(1, d+1) if word[e*s:]+word[:e*s] == word)
        assert order(A, B, q) == period
        overstretched += int(period > 1)
    return {m: sum(c for q, c in den.items() if M % (q*m) == 0)
            for m in divisors(M)}, overstretched


def verify():
    counts = Counter()
    for k in range(1, 6):
        for s in range(1, min(4, k)+1):
            for pos in combinations(range(k), s):
                A, B = 3**s, 2**k
                tab = {}
                for d in range(1, min(6, 9//s)+1):
                    tab[d], longer = census(k, pos, d)
                    counts['colored_words'] += 3**(s*d)
                    counts['longer_block_period'] += longer
                    if d == 1:
                        continue
                    M = abs(B**d-A**d)
                    J = M//abs(B-A)
                    assert tab[d][J] == 3**s
                    counts['sum_factor_checks'] += 1
                    counts['noncoprime_sum_factors'] += int(gcd(J, abs(B-A)) > 1)
                    for m, total in tab[d].items():
                        q = M//m
                        e = order(A, B, q)
                        assert d % e == 0
                        assert total == tab[e][abs(B**e-A**e)//q]
                        counts['divisor_checks'] += 1
                        if e < d:
                            counts['strict_reductions'] += 1
                            counts['intermediate_reductions'] += int(e > 1)
    # Binary word 11 and two different nonzero colors give (-3-2 omega)/5.
    assert order(3, 2, 5) == 2
    return dict(counts)


if __name__ == '__main__':
    print(json.dumps(verify(), indent=2))
