"""Exact tests for research/Closing-transport.md. Python 3.9+ standard library."""

from collections import Counter
from itertools import combinations, product
import json
from math import gcd

from adelic_windows import det, factors, layers, pivots
from carry_window import wire_bounds
from colored_carry_experiments import TE, UNITS, weights


def multiply(a, b):
    cols = list(zip(*b))
    return [[sum(x*y for x, y in zip(row, col)) for col in cols] for row in a]


def transport(word):
    """B has row i+1 for the step leaving i. The j-th column of K
    follows the multiplier from j, stopping before a full turn.
    """
    n = len(word)
    d = 2**n - 3**sum(word)
    b = [[2*int(i == j) for j in range(n)] for i in range(n)]
    k = [[0]*n for _ in range(n)]
    for j in range(n):
        b[(j+1) % n][j] -= 3**word[j]
        m = 1
        for t in range(n):
            i = (j+t) % n
            k[i][j] = (2**(n-1-t))*m
            m *= 3**word[i]
    return d, b, k


def residue_row(d, k, i):
    inv = pow(k[i][i], -1, d)
    return [x*inv % d for x in k[i]]


def quotient(d, k, i, v, keep):
    """Keep columns in keep exactly. Else match modulo d by column i."""
    n = len(v)
    z = [[row[j] if j in keep else row[i]*v[j] for j in range(n)] for row in k]
    assert all((x-y) % d == 0 for a, b in zip(k, z) for x, y in zip(a, b))
    return z, [[(x-y)//d for x, y in zip(a, b)] for a, b in zip(k, z)]


def check_word(word, stats):
    n = len(word)
    d, b, k = transport(word)
    assert d > 1 and gcd(d, 6) == 1 and det(b) == d
    unit = [[d*int(i == j) for j in range(n)] for i in range(n)]
    assert multiply(b, k) == unit == multiply(k, b)
    assert det(k) == d**(n-1)
    for p, e in factors(d).items():
        assert layers(k, p, e+1) == [1]*e+[n]
        assert wire_bounds(k, n, p)["class_sizes"] == [n]
        stats["prime_depth_transitions"] += 1
    pivot = (word.index(0)+1) % n
    v = residue_row(d, k, pivot)
    assert v[pivot] == 1 and all(gcd(x, d) == 1 for x in v)
    other = [j for j in range(n) if j != pivot]
    for r in range(1, n+1):
        keep = {pivot, *other[:r-1]}
        z, l = quotient(d, k, pivot, v, keep)
        prod_bl = multiply(b, l)
        for i in other:
            if i not in keep:
                assert prod_bl[i] == [int(i == j) for j in range(n)]
        assert all(row[j] == 0 for row in l for j in keep)
        assert len(pivots(l)[1]) == n-r
        assert wire_bounds(z, n)["independent_sizes"] == [n-r+1] + [1]*(r-1)
        stats["rank_splits"] += 1
    stats["binary_words"] += 1


def adjust(v, rhs, d):
    """If integrally closing, make the common row kill both colors exactly."""
    image = multiply([v], rhs)[0]
    if any(x % d for x in image):
        return None
    x, y = (-u//d for u in image)
    reps = {tuple(row): j for j, row in enumerate(rhs) if any(row)}
    (a, b), *others = reps
    t = list(v)
    if not others:
        step = x//a if a else y//b
        assert (step*a, step*b) == (x, y)
        t[reps[a, b]] += step*d
    else:
        c, e = others[0]
        determinant = a*e - b*c
        assert abs(determinant) == 1
        t[reps[a, b]] += d*((x*e-y*c)//determinant)
        t[reps[c, e]] += d*((a*y-b*x)//determinant)
    assert multiply([t], rhs) == [[0, 0]]
    return t


def check_colors(word, colors, stats):
    n = len(word)
    d, b, k = transport(word)
    pos = [i for i, a in enumerate(word) if a]
    rhs = [[0, 0] for _ in range(n)]
    for i, color in zip(pos, colors):
        rhs[(i+1) % n] = list(UNITS[color])
    pivot = (word.index(0)+1) % n
    v = residue_row(d, k, pivot)
    t = adjust(v, rhs, d)
    carry = multiply(k, rhs)
    direct = [sum(h*UNITS[c][i] for h, c in zip(weights(pos), colors)) for i in (0, 1)]
    assert direct == carry[0]
    assert (t is not None) == all(x % d == 0 for x in direct)
    stats["marked_colorings"] += 1
    if t is None:
        return None
    assert t[pivot] == 1
    z, l = quotient(d, k, pivot, t, {pivot})
    assert all(row == [0, 0] for row in multiply(z, rhs))
    points = multiply(l, rhs)
    assert multiply(b, points) == rhs
    assert all(TE(*z) == tuple(w) for z, w in zip(points, points[1:]+points[:1]))
    stats["integral_colorings"] += 1
    return dict(origin=points[0], row=t, pivot=pivot, original_row=v, corrections=rhs,
                numerator_at_origin=direct, denominator=d)


def run():
    stats = Counter()
    for n in range(2, 11):
        for s in range(1, n):
            if 2**n - 3**s <= 1:
                continue
            for positions in combinations(range(n), s):
                word = tuple(int(i in positions) for i in range(n))
                check_word(word, stats)
                if n <= 7:
                    for colors in product(range(3), repeat=s):
                        check_colors(word, colors, stats)
    word = tuple(map(int, "11101010"))
    example = Counter()
    witness = check_colors(word, (0, 1, 1, 0, 2), example)
    assert witness["origin"] == [5, 2]
    assert check_colors(word, (0,)*5, example) is None
    witness["scalar_carry"] = sum(weights([0, 1, 2, 4, 6]))
    assert witness["scalar_carry"] == 283
    return dict(checks=dict(stats), word_11101010=witness)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run without -O to enable the checks")
    print(json.dumps(run(), sort_keys=True, indent=2))
