"""Independent subset count and conditional CRT baselines for the A2 projector."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd
import json

from su3_weights import rot, step


def counts(k, positions, factors):
    """Condition first on the positions A of the first named color."""
    s = len(positions)
    d = 2**k - 3**s
    a, b = factors
    assert gcd(a, b) == 1 and a*b == abs(d)
    weights = [3**(s-1-i)*2**j for i, j in enumerate(positions)]
    full = (1 << s)-1
    H = sum(weights)
    subs = [0]
    for w in weights:
        subs += [v+w for v in subs]
    allowed = [[i for i, v in enumerate(subs) if (3*v-H) % m == 0]
               for m in (a, b, a*b)]
    assert set(allowed[2]) == set(allowed[0]).intersection(allowed[1])
    # These are counts of ordered colorings, not counts of subsets.
    by_A = []
    by_shape = []
    for m, masks in zip((a, b, a*b), allowed):
        hits, shapes = Counter(), Counter()
        for A in masks:
            for B in masks:
                if A & B:
                    continue
                C = full ^ A ^ B
                hits[A] += 1
                shapes[tuple(sorted((A.bit_count(), B.bit_count(), C.bit_count())))] += 1
                if m == abs(d):
                    u, v, w = subs[A], subs[B], subs[C]
                    assert (u-w) % d == (v-w) % d == 0
                    z = ((u-w)//d, (v-w)//d)
                    state = z
                    for j in range(k):
                        actual = (state[0] % 2) + 2*(state[1] % 2)
                        bit = 1 << positions.index(j) if j in positions else 0
                        assert actual == (1 if bit & A else 2 if bit & B else 3 if bit else 0)
                        state = step(*state)
                    assert state == z
        by_A.append(hits)
        by_shape.append(shapes)
    L, R, J = (sum(t.values()) for t in by_A)
    mono = (0, 0, s)
    assert all((sum(t.values())-t[mono]) % 6 == 0 and t[mono] in (0, 3)
               for t in by_shape)
    mixed = [sum(t.values())-t[mono] for t in by_shape]
    # Align local successes uniformly within free Weyl orbits for this word.
    weyl = by_shape[2][mono] + Fraction(mixed[0]*mixed[1], 3**s-3)
    shape = Fraction()
    for sh, l in by_shape[0].items():
        i, j, _ = sh
        multiplicity = (1, 3, 6)[len(set(sh))-1]
        n = multiplicity * comb(s, i) * comb(s-i, j)
        shape += Fraction(l*by_shape[1][sh], n)
    fixed = sum((Fraction(by_A[0][A]*by_A[1][A], 2**(s-A.bit_count()))
                 for A in allowed[2]), Fraction())
    return dict(left=L, right=R, joint=J, word=Fraction(L*R, 3**s), weyl=weyl,
                shape=shape, first_block=fixed), by_shape[2]


def check_small(k, s, factors):
    for pos in combinations(range(k), s):
        stats, _ = counts(k, pos, factors)
        h = [3**(s-1-i)*2**j for i, j in enumerate(pos)]
        brute = Counter()
        for colors in product(range(3), repeat=s):
            u, v, w = [sum(x for x, c in zip(h, colors) if c == j) for j in range(3)]
            for name, m in zip(('left', 'right', 'joint'), (*factors, abs(2**k-3**s))):
                brute[name] += int((u-w) % m == (v-w) % m == 0)
        assert all(stats[k] == brute[k] for k in ('left', 'right', 'joint'))
    return comb(k, s)*3**s


def cell(k, s, factors):
    groups = defaultdict(Counter)
    shapes = defaultdict(Counter)
    for pos in combinations(range(k), s):
        mask = sum(1 << i for i in pos)
        orbit = {rot(mask, k, i) for i in range(k)}
        if mask != min(orbit):
            continue
        size = len(orbit)
        key = 'primitive' if size == k else 'repeated'
        stats, shape = counts(k, pos, factors)
        groups[key]['words'] += size
        for label, count in stats.items():
            groups[key][label] += size * count
        for sh, total in shape.items():
            shapes[key][str(sh)] += size * total
    assert sum(c['words'] for c in groups.values()) == comb(k, s)
    def report(v):
        return dict(exact=str(v), decimal=round(float(v), 6)) if isinstance(v, Fraction) else v
    return {key: {**{name: report(v) for name, v in row.items()},
                  'joint_shapes': dict(sorted(shapes[key].items()))}
            for key, row in groups.items()}


if __name__ == '__main__':
    out = dict(brute=check_small(7, 5, (5, 23)) + check_small(9, 6, (7, 31)))
    out['16,10'] = cell(16, 10, (13, 499))
    out['19,12'] = cell(19, 12, (23, 311))
    print(json.dumps(out, indent=2))
