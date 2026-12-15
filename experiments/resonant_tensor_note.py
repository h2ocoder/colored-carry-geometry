"""Checks for the all-rotations branch rank test. No dependencies."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd


def carry(word):
    c = 0
    for i, a in enumerate(word):
        c = 3**a*c + a*2**i
    return c


def rank(rows, p=None):
    """Exact rank over the rationals when p is None, otherwise modulo prime p."""
    basis = {}
    for row in rows:
        x = {j: v % p if p else Fraction(v) for j, v in row.items() if v}
        while x:
            j = min(x)
            if j not in basis:
                basis[j] = x
                break
            divisor = basis[j][j]
            scale = x[j]*pow(divisor, -1, p) % p if p else x[j]/divisor
            for i, v in basis[j].items():
                u = x.get(i, 0) - v*scale
                if p:
                    u %= p
                if u:
                    x[i] = u
                else:
                    x.pop(i, None)
    return len(basis)


def step(x, a, m):
    return (3**a*x+a)*((m+1)//2) % m


def classes(a, m):
    seen, label = {}, 0
    for x in range(m):
        if x in seen:
            continue
        while x not in seen:
            seen[x] = label
            x = step(x, a, m)
        label += 1
    return seen, label


def check(word, m, p=None):
    assert (2**len(word)-3**sum(word)) % m == 0
    rows = [[], []]
    for x in range(m):
        t = [Counter(), Counter()]
        for a in word:
            t[a][x] += 1
            x = step(x, a, m)
        for a in (0, 1):
            rows[a].append(t[a])
    nullity, lower = [], []
    for a in (0, 1):
        inv, c = classes(1-a, m)
        lower.append(c-1)
        nullity.append(m-rank(rows[a], p))
        if p is None:
            test = []
            for row in rows[a]:
                u = Counter()
                for j, weight in row.items():
                    u[inv[j]] += weight
                    u[inv[step(j, a, m)]] -= weight
                test.append(u)
            g = gcd(m, carry(word))
            assert rank(test) == c-classes(1-a, g)[1]
    return tuple(nullity), tuple(lower)


def test_necklaces():
    p = 1000003
    assert all(p % i for i in range(2, 1001))
    for n in range(3, 9):
        hist = Counter()
        for w in product((0, 1), repeat=n):
            d = 2**n-3**sum(w)
            if d <= 1 or not sum(w):
                continue
            if any(w >= w[i:]+w[:i] for i in range(1, n)):
                continue
            for i in range(n):
                values, lower = check(w[i:]+w[:i], d, p)
                if any(v < h for v, h in zip(values, lower)):
                    hist[i] += 1
                    break
            else:
                raise AssertionError(w)
        print('Length', n, 'count by first rejecting shift', sorted(hist.items()))


def test_examples():
    w = (0, 0, 0, 1, 1, 1)
    assert check(w, 37) == ((2, 2), (1, 1))
    assert check(w[1:]+w[:1], 37)[0][0] == 0
    w = tuple(map(int, '00011011'))
    assert carry(w) == 680
    assert 2**len(w)-3**sum(w) == 175
    for i in range(8):
        values, lower = check(w[i:]+w[:i], 25)
        assert lower == (4, 2) and values == (7, (5, 5, 5, 5, 3, 5, 5, 4)[i])
    print('Both false positives confirmed by rational ranks.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    test_examples()
    test_necklaces()
