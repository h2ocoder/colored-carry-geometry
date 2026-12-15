"""Integer rank, dominant valuations and failures of the converse."""
from math import gcd, prod
import json
from prime_cuts import path
from prime_windows import factors

if not __debug__:
    raise RuntimeError("Enable assertions")


def valuations(y):
    row = {}
    for p in factors(y):
        while y % p == 0:
            row[p] = row.get(p, 0)+1
            y //= p
    assert y == 1
    return row


def rank(rows):
    # Exact rational rank by division-free elimination.
    basis = {}
    for row in rows:
        v = row.copy()
        while v:
            p = max(v)
            if p not in basis:
                basis[p] = v
                break
            b = basis[p]
            a, c = v[p], b[p]
            v = {q: c*v.get(q, 0)-a*b.get(q, 0) for q in v.keys() | b.keys()}
            g = gcd(*v.values())
            v = {q: e//g for q, e in v.items() if e}
    return len(basis)


def checks(xs):
    z = [2*x+1 for x in xs]
    rows = list(map(valuations, z))
    n = len(z)
    bounds = [prod(gcd(y, z[j]) for j in range(n) if i != j)
              for i, y in enumerate(z)]
    maximum = 3**(n*(n-1)//2)
    assert max(bounds) <= maximum
    cert = all(y > b for y, b in zip(z, bounds))
    strong = []
    exclusive = []
    for i, row in enumerate(rows):
        def rest(p):
            return sum(r.get(p, 0) for j, r in enumerate(rows) if j != i)
        exclusive.append(any(rest(p) == 0 for p in row))
        strong.append(any(e > rest(p) for p, e in row.items()))
        assert strong[-1] or z[i] <= bounds[i]
    r = rank(rows)
    assert not all(exclusive) or all(strong)
    assert not cert or all(strong)
    assert not all(strong) or r == n
    return (int(min(z) > maximum), int(cert), int(all(strong)), int(all(exclusive)),
            int(r == n))


def survey(L):
    samples = [path(x, L-1) for x in range(1, 4097)]
    rows = [checks(xs) for xs in samples if len(set(xs)) == L]
    h, g, v, p, r = map(sum, zip(*rows))
    return dict(L=L, distinct=len(rows), uniform_height_test=h, gcd_test=g,
                dominant=v, exclusive=p, full_rank=r)


def series(x, n):
    xs = path(x, n-1)
    assert len(xs) == len(set(xs))
    rows = [valuations(2*a+1) for a in xs]
    return dict(seed=x, inputs=n, prime_union=len(set().union(*rows)),
                rational_rank=rank(rows))


if __name__ == "__main__":
    assert checks(path(62, 2)) == (1, 1, 1, 0, 1)
    print(json.dumps(dict(survey=[survey(j) for j in (3, 4, 6, 10)],
                          examples=[series(x, n) for x, n in
                                    [(27, 70), (192751, 108), (837799, 329)]]), indent=2))
