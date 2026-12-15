"""Exact finite examples for the independent and common exponent theorems.

Use Python 3.9 or later with assertions enabled. All comparisons are
integer comparisons. No search cutoff is used as a proof of extension.
"""
from fractions import Fraction
from itertools import combinations, product
from math import prod
import json

P = (3, 7, 11, 19)
SUBSETS = [s for k in (1, 3) for s in combinations(range(4), k)]
BASES = tuple(prod(P[i] for i in s) for s in SUBSETS)
assert BASES == (3, 7, 11, 19, 231, 399, 627, 1463)


def depth(p):
    k = p.numerator+p.denominator
    return (k & -k).bit_length()-1


def trace(n, steps):
    t, s = None, 0
    for j in range(1, steps+1):
        if n & 1:
            n = 3*n+1
            s += 1
        n >>= 1
        if t is None and 3**s < 1 << j:
            t = j
    return t, s, n & 1


def actual(n, limit=1000):
    y = n
    for j in range(1, limit+1):
        y = (3*y+1)//2 if y & 1 else y//2
        if y < n:
            return j
    raise AssertionError('length insufficient')


def example(exponents):
    values = [p**e for p, e in zip(P, exponents)]
    return [actual(prod(values[i] for i in s)) for s in SUBSETS]


def exponent_for(p, target, L):
    """Odd exponent for any prescribed residue of the correct depth."""
    d = depth(p)
    assert depth(target) == d
    e = 1
    for r in range(1, L-d):
        m = 1 << (d+r+1)
        if pow(p, e, m) != target % m:
            e += 1 << r
    assert pow(p, e, 1 << L) == target % (1 << L)
    return e


def independent(L, loser):
    """Construct all four sharp patterns using the rotation in the note."""
    assert L >= 5 and loser in (3, 11, 19, 627)
    x, y = 3, 7
    order = (2, 1, 0)  # loss on y*x^2, then y, then x
    next_loss = 0
    for i in range(4, L+1):
        choices = {}
        for u, v in product((0, 1), repeat=2):
            X, Y = x+(u << (i-1)), y+(v << i)
            key = (trace(X, i-1)[2], trace(Y, i)[2], trace(Y*X*X, i)[2])
            choices[key] = X, Y
        assert len(choices) == 4
        if (1, 1, 1) in choices:
            x, y = choices[(1, 1, 1)]
        else:
            k = order[next_loss % 3]
            x, y = choices[tuple(int(j != k) for j in range(3))]
            next_loss += 1
    mod = 1 << L
    targets = [y if p == 7 else pow(x, -1, mod) if p == loser else x
               for p in P]
    exponents = [exponent_for(p, t, L) for p, t in zip(P, targets)]
    for base, s in zip(BASES, SUBSETS):
        n = prod(pow(P[i], exponents[i], mod) for i in s) % mod
        assert trace(n, L)[0] == (4 if base == loser else None)
    return exponents


def shared_table():
    patterns = {}
    for e in range(1, 64, 2):
        ok = tuple(b for b in BASES if trace(pow(b, e, 256), 8)[0] is None)
        assert ok == tuple(b for b in BASES if actual(b**e) > 8)
        assert len(ok) <= 3
        if len(ok) == 3:
            patterns.setdefault(ok, []).append(e)
    assert patterns == {(7, 11, 399): [5, 37], (19, 399, 627): [39, 47],
                        (399, 627, 1463): [55]}
    return patterns


def seed_check(bases, r, m):
    assert r >= 4 and 0 < m < 1 << r and m % 2 == 1
    odds = []
    for p in bases:
        i = r+depth(p)
        mod = 1 << i
        start = pow(p.numerator * pow(p.denominator, -1, mod), m, mod)
        crossing, s, _ = trace(start, i)
        assert crossing is None and 3**s > 1 << (i+10)
        odds.append(s)
    return odds


def check_seeds():
    triples = [((7, 11, 399), 54, 2480154791628997),
               ((19, 399, 627), 43, 8096215475815),
               ((399, 627, 1463), 42, 328650699959)]
    assert set(shared_table()) == {s for s, _, _ in triples}
    verified = [dict(bases=s, r=r, m=m, odd_counts=seed_check(s, r, m))
                for s, r, m in triples]
    # Consecutive depths 4 through 23. From d=24 even three zeros
    # after the fixed prefix retain more than 10 units of margin.
    family = [(49, 205390598123757), (37, 34382935207), (36, 30203886661),
              (32, 446025331), (29, 309828765), (33, 4187538135), (27, 128907765),
              (31, 444583413), (25, 12861223), (24, 4454529), (20, 208869),
              (19, 216761), (18, 99773), (14, 6203), (10, 187), (4, 7),
              (4, 13), (4, 15), (4, 1), (4, 5)]
    for d, (r, m) in enumerate(family, 4):
        p = (1 << d)-1
        seed_check((p, Fraction(1, p), p**3), r, m)
    assert len(family) == 20 and 3**24 > 1 << 38
    return verified


def check_grid():
    # All three possible adjacent triangles plus three consecutive
    # powers of 5. A margin above five suffices for the game.
    seeds = [((1, 5, 25), 17, 31999, (14, 14, 14)),
             ((1, 5, 45), 31, 904089851, (24, 23, 23)),
             ((1, 9, 45), 17, 93543, (14, 15, 14)),
             ((5, 9, 45), 33, 5152799715, (24, 24, 24))]
    for bases, j, x, counts in seeds:
        assert 0 < x < 1 << j and x % 4 == 3
        for base, count in zip(bases, counts):
            t, s, _ = trace(x*base, j)
            assert t is None and s == count and 3**s > 1 << (j+5)
    # Full small tables in Product-differences.md, using least starts.
    reps = range(3, 256, 4)
    for x in reps:
        t, _, _ = trace(x, 8)
        tau = actual(x)
        assert t == (tau if tau <= 8 else None)
    good = {x for x in reps if actual(x) > 8}
    rows = {(1, 5, 25): [255], (1, 5, 125): [], (1, 25, 625): [],
            (5, 9): [227], (5, 9, 45): [227], (1, 5, 45): [251],
            (1, 9, 45): [103, 167, 231]}
    for factors, expected in rows.items():
        assert [x for x in reps if all(x*b % 256 in good for b in factors)] == expected
    assert [u for u in range(64) if -5**u % 256 in good] == [
        0, 1, 2, 8, 9, 16, 20, 26, 28, 32, 34, 40, 41, 44, 48, 50, 56, 57, 60]
    assert [actual(x) for x in (15, 75, 135)] == [7, 5, 7]


def check():
    check_grid()
    independent_times = example((67, 101, 21, 103))
    shared_times = example((951,)*4)
    assert independent_times == [21, 32, 18, 20, 34, 16, 4, 16]
    assert shared_times == [5, 5, 4, 7, 5, 29, 35, 24]
    extended = {loser: [str(m) for m in independent(128, loser)]
                for loser in (3, 11, 19, 627)}
    return dict(bases=BASES, independent_example=independent_times,
                common_951=shared_times, independent_through_128=extended,
                shared_seeds=check_seeds())


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(check(), indent=2))
