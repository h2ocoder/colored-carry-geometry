"""Exact, dependency-free checks for parity transition pencils modulo five.

A determinant list gives coefficients of s^(5-j) t^j in order j=0,...,5.
Entries are indexed (parity, input, output). Rows are inputs.
"""

from collections import Counter
from fractions import Fraction
from itertools import permutations, product


def path(seed, steps):
    xs = [seed]
    for _ in range(steps):
        x = xs[-1]
        xs.append((3 * x + 1 if x % 2 else x) // 2)
    return xs


def walk(residues, bits):
    assert len(residues) == len(bits) + 1
    return Counter(zip(bits, residues, residues[1:]))


def actual(xs):
    bits = [x % 2 for x in xs[:-1]]
    residues = [x % 5 for x in xs]
    t = walk(residues, bits)
    assert all((2*y - 3**b*x - b) % 5 == 0 for b, x, y in t)
    return t, residues, bits


def counts(t, axis):
    return tuple(sum(c for k, c in t.items() if k[axis] == j)
                 for j in range((2, 5, 5)[axis]))


def by_parity(t, axis):
    return tuple(counts({k: c for k, c in t.items() if k[0] == b}, axis)
                 for b in (0, 1))


def matrix_rank(rows):
    rows = [[Fraction(c) for c in row] for row in rows]
    r = 0
    for j in range(len(rows[0])):
        k = next((i for i in range(r, len(rows)) if rows[i][j]), None)
        if k is None:
            continue
        rows[k], rows[r] = rows[r], rows[k]
        for i in range(r + 1, len(rows)):
            scale = rows[i][j] / rows[r][j]
            rows[i] = [a - scale*b for a, b in zip(rows[i], rows[r])]
        r += 1
    return r


def flattening_ranks(t):
    shape = (2, 5, 5)
    ranks = []
    for i, dim in enumerate(shape):
        cols = list(product(*(range(d) for j, d in enumerate(shape) if j != i)))
        ranks.append(matrix_rank([[t[key[:i] + (r,) + key[i:]] for key in cols]
                                  for r in range(dim)]))
    return tuple(ranks)


def det(t):
    result = [0] * 6
    for p in permutations(range(5)):
        inversions = sum(x > y for i, x in enumerate(p) for y in p[i+1:])
        coeff = [(-1) ** inversions]
        for x, y in enumerate(p):
            a, b = t[0, x, y], t[1, x, y]
            coeff = [a * u + b * v for u, v in zip(coeff + [0], [0] + coeff)]
        result = [u + v for u, v in zip(result, coeff)]
    return tuple(result)


def adjacent():
    seed, middle, end = 2_954_041_617, 295_737_722, 29_607_167
    words = ('1010010010001111', '0100111010100101')
    xs = path(seed, 32)
    assert (xs[16], xs[32]) == (middle, end)
    assert len(set(xs)) == 33
    rows = []
    for u, word in zip((0, 16), words):
        t, r, b = actual(xs[u:u+17])
        assert ''.join(map(str, b)) == word
        assert r[0] == r[-1] == seed % 5
        assert counts(t, 1) == counts(t, 2) == (3, 4, 4, 3, 2)
        assert counts(t, 0) == (8, 8)
        assert flattening_ranks(t) == (2, 5, 5)
        rows.append(t)
        print('seed', xs[u], 'word', word, 'det', det(t))
    multiple, simple = rows
    assert by_parity(simple, 1) == ((1, 1, 4, 1, 1), (2, 3, 0, 2, 1))
    assert by_parity(multiple, 1) == ((2, 2, 0, 2, 2), (1, 2, 4, 1, 0))
    assert det(simple) == (-4, 0, 0, 0, 48, 0)
    assert det(multiple) == (0, -64, 0, 0, 0, 0)
    assert matrix_rank([[multiple[1, i, j] for j in range(5)]
                        for i in range(5)]) == 4
    corrected = multiple + Counter({(1, 4, 4): 1})
    assert det(corrected) == (0, -64, 0, 0, 0, 8)
    return simple, multiple


def control():
    real, r, b = actual(path(58, 9))
    assert b == [0, 1, 0, 0, 1, 1, 0, 1, 0]
    assert b[5:7] == b[7:9]
    swapped = r[:]
    swapped[6], swapped[8] = swapped[8], swapped[6]
    synthetic = walk(swapped, b)
    assert any((2*y - 3**a*x - a) % 5 for a, x, y in synthetic)
    for k in (1, 2):
        assert by_parity(real, k) == by_parity(synthetic, k)
        for t in (real, synthetic):
            assert len(t) == len({(key[0], key[k]) for key in t}) == 9
    assert flattening_ranks(real) == flattening_ranks(synthetic) == (2, 5, 5)
    assert det(real) == (-1, -1, 0, 0, 0, 0)
    assert det(synthetic) == (1, 0, 0, 0, -1, 0)
    corrected = real + Counter({(1, 0, 3): 2})
    assert det(corrected) == (-1, -1, 0, 0, 2, 2)
    print('control', 58, r, '->', swapped, 'det', det(real), det(synthetic))
    return synthetic, real


def capacity_checks(simple, multiple, weights, norm, singleton, expected):
    from math import prod
    assert all(sum(w) == 0 for w in weights)
    assert min(sum(v[i] for v, i in zip(weights, edge)) for edge in multiple) > 0
    assert all(sum(c*c for c in t.values()) == norm for t in (simple, multiple))
    for i in range(3):
        assert len({k[:i] + k[i+1:] for k in simple}) == len(simple)
    shifted = {k: Fraction(1, 5) if k[1] == singleton else
               Fraction(3, 40) if k[0] == 0 else Fraction(1, 8) for k in simple}
    for i, d in enumerate((2, 5, 5)):
        assert counts(shifted, i) == (Fraction(1, d),) * d
    a, b = by_parity(simple, 1)
    assert b[singleton] == 0
    inv = {y: x for i, x, y in simple if i == 0}
    f = {x: inv[y] for i, x, y in simple if i == 1}
    cycle = []
    x = min(f)
    while x not in cycle:
        cycle.append(x)
        x = f[x]
    assert x == cycle[0] and len(cycle) == len(f) == 4
    q4 = Fraction(25, 9)*prod(Fraction(a[i], b[i]) for i in f)
    assert (prod(a), q4) == expected
    cap20 = (5*prod(a)**2*Fraction(40, 3)**4)**4/q4**5
    print('norm squared', norm, 'capacity', float(cap20)**0.05, 'versus zero')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    capacity_checks(*adjacent(), ((3, -3), (3, -3, 0, 9, -9),
                                 (-4, 4, 8, 2, -10)), 38, 2, (4, Fraction(25, 108)))
    capacity_checks(*control(), ((3, -3), (-9, 9, 0, -3, 3),
                                (8, 4, -4, -10, 2)), 9, 0, (1, Fraction(25, 9)))
    print('All exact transition checks passed.')
