"""Finite integer checks for the all-prime cycle balance. No external packages."""
from itertools import product
import json


def potential(p, e):
    return 2 if not p % 2 else int(e == 1)


def marked(p, e, f):
    return int(p % 2 and (e == 2 or (e == f == 1)))


def slack(p, e, f):
    return e - 2 + 2*marked(p, e, f) + potential(p, e) - potential(e, f)


def valuation(x):
    return (x & -x).bit_length()-1


def step(x):
    e = valuation(3*x+1)
    return (3*x+1) >> e, e


def factor(n):
    d = 2
    while d*d <= n:
        a = 0
        while n % d == 0:
            a += 1
            n //= d
        if a:
            yield d, a
        d = 3 if d == 2 else d+2
    if n > 1:
        yield n, 1


def short_returns(lam):
    # C is the positive constant in 2^E y = 3^s x + C.
    # The first state must be marked. No endpoint condition is needed.
    constants = set()

    def visit(p, e, C, E, remaining):
        if remaining < e-1:
            return
        D = 3*C + (1 << E)
        for f in range(1, 5):
            if not E and not marked(p, e, f):
                continue
            after = remaining - (e-1 + lam*slack(p, e, f))
            if after >= 0:
                constants.add(D)
                visit(e, f, D, E+e, after)

    for e in (1, 2):
        visit(1, e, 0, 0, 2*lam-1)
    powers = {}
    for c in constants:
        for p, a in factor(c):
            powers[p] = max(powers.get(p, 0), a)
    assert all(c % 709 for c in constants)
    return dict(coefficient=lam, distinct_constants=len(constants),
                largest=max(constants), max_valuation=max(powers.values()),
                repeated_primes={p: powers[p] for p in sorted(powers) if powers[p] >= 2},
                max_valuation_marked_primes=max(a for p, a in powers.items()
                                               if p % 24 in (13, 17, 19, 23)),
                all_avoid_709=True)


def main():
    # Only the parity of p and f==1 matter. e>=6 follows from slack >= e-4.
    for p, e, f in product((1, 2), range(1, 6), (1, 2)):
        assert slack(p, e, f) >= 0
        if e == 5:
            assert slack(p, e, f) >= 2
    for x in range(1, 50000, 2):
        y, p = step(x)
        z, e = step(y)
        _, f = step(z)
        assert marked(p, e, f) == int(y % 24 in (17, 23))
        parity = sum(a for q, a in factor(y) if q % 24 in (13, 17, 19, 23)) % 2
        assert parity == int(y % 24 in (13, 17, 19, 23))
    drops = []
    for x in range(3, 33, 2):
        y = x
        for t in range(1, 1000):
            y, _ = step(y)
            if y < x:
                drops.append([x, t])
                break
        assert y < x
    assert 100**5 < (2**8) * 33**5
    data = [short_returns(i) for i in (2, 3, 4)]
    assert [item['distinct_constants'] for item in data] == [23, 126, 700]
    assert [item['max_valuation'] for item in data] == [3, 3, 5]
    assert [item['max_valuation_marked_primes'] for item in data] == [1, 2, 4]
    return dict(small_first_drops=drops, integer_cases=25000, returns=data)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(main(), indent=2))
