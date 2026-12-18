"""Theorem 1 of research/One-circuit-case.md tested where it is not vacuous.

No configuration with real carries is known, so on real data both sides of
`configuration exists  <=>  F | c^2` are always false.  Three tests avoid this.

A. Real carries, rational form.  For every ordered pair of different words of one class with
   S <= SA and every v in 1..6:  y0 = 3^v c^2 / F and y1 = 3^v c c' / F (rational numbers)
   satisfy  D z0 = N y0 + c,  4^v y1 = 3^v z0,  D z1 = N y1 + c',  4^v y2 = 3^v z1,
   valleyCoord(w, y0) = valleyCoord(w', y1), peakCoord(w, z0) = peakCoord(w', z1), y1 != y0,
   with  z0 = 4^v c c'/F,  z1 = 4^v c'^2/F,  y2 = 3^v c'^2/F  (the five numbers of the relaxed
   model), and y0 is the only rational number with these properties.
   valleyCoord(w, y) = y (N - D)/c,  peakCoord(w, z) = -(z (N - D)/c) - 1  (Lean definitions).

B. Synthetic "carries".  c, c' are arbitrary different positive odd integers, c' prime to three
   (the only properties of carries that the equivalence uses).  The configuration is tested from
   the definition (all five endpoints integers, y0 != 0, y1 and y2 odd, y1 != y0) and compared
   with F | c^2, with gcd(c, c') = g, Delta | g, |F| <= g^2 and sign F = sign y0.
   Data: (i) c' next to 3^a c / 2^beta, (ii) forced solutions c = k Delta t0, c' = h Delta t0.

C. The remark `F is prime to three` (needed to pass from F | 3^v c^2 to F | c^2) for real carries.

Usage (from the repository root):  python3 research/audit/scripts/notes-audit-8/check2_theorem1.py
"""
import json
import random
from fractions import Fraction as Fr
from itertools import combinations
from math import gcd


def compositions(S, r, lo=2):
    free = S - lo * r
    if free < 0 or r < 1:
        return
    for bars in combinations(range(free + r - 1), r - 1):
        prev = -1
        out = []
        for b in bars + (free + r - 1,):
            out.append(b - prev - 1 + lo)
            prev = b
        yield tuple(out)


def carry(w):
    c, D = 0, 1
    for a in w:
        c = 3 ** a * c + D * (3 ** (a - 1) - 2 ** (a - 1))
        D *= 2 ** (a + 1)
    return c


def rational_configuration(S, r, v, c, c2):
    """the unique rational solution of the equations of a configuration, or None if F = 0."""
    N, D = 3 ** S, 2 ** (S + r)
    a, beta = S + v, S + r + 2 * v
    F = 2 ** beta * c2 - 3 ** a * c
    if F == 0:
        return None
    y0 = Fr(3 ** v * c * c, F)
    z0 = (N * y0 + c) / D
    y1 = 3 ** v * z0 / 4 ** v
    z1 = (N * y1 + c2) / D
    y2 = 3 ** v * z1 / 4 ** v
    return F, y0, z0, y1, z1, y2


def part_a(SA=11):
    n = 0
    for S in range(4, SA + 1):
        for r in range(1, S // 2 + 1):
            ws = list(compositions(S, r))
            cs = [carry(w) for w in ws]
            N, D = 3 ** S, 2 ** (S + r)
            for c in cs:
                for c2 in cs:
                    if c == c2:
                        continue
                    for v in range(1, 7):
                        F, y0, z0, y1, z1, y2 = rational_configuration(S, r, v, c, c2)
                        assert F % 3 != 0 and F % 2 != 0
                        assert y1 == Fr(3 ** v * c * c2, F)
                        assert z0 == Fr(4 ** v * c * c2, F) and z1 == Fr(4 ** v * c2 * c2, F)
                        assert y2 == Fr(3 ** v * c2 * c2, F)
                        assert y0 * (N - D) / c == y1 * (N - D) / c2
                        assert -(z0 * (N - D) / c) - 1 == -(z1 * (N - D) / c2) - 1
                        assert y1 != y0 and y0 != 0
                        # uniqueness: y1 = (3^a y0 + 3^v c)/2^beta and c y1 = c' y0
                        a, beta = S + v, S + r + 2 * v
                        assert y0 == Fr(3 ** v * c, 1) / (Fr(2 ** beta * c2, c) - 3 ** a)
                        n += 1
    return dict(S_max=SA, triples_checked=n)


def is_configuration(S, r, v, c, c2):
    sol = rational_configuration(S, r, v, c, c2)
    if sol is None:
        return False
    F, y0, z0, y1, z1, y2 = sol
    if any(x.denominator != 1 for x in (y0, z0, y1, z1, y2)):
        return False
    return y0 != 0 and y1 % 2 == 1 and y2 % 2 == 1 and y1 != y0


def part_b(seed=8):
    rnd = random.Random(seed)
    st = dict(near_tests=0, near_configurations=0, forced_tests=0, forced_configurations=0,
              disagreements=0)

    def one(S, r, v, c, c2, key):
        a, beta = S + v, S + r + 2 * v
        F = 2 ** beta * c2 - 3 ** a * c
        conf = is_configuration(S, r, v, c, c2)
        div = (F != 0 and (c * c) % F == 0)
        st[key + '_tests'] += 1
        if conf != div:
            st['disagreements'] += 1
        if conf:
            st[key + '_configurations'] += 1
            g = gcd(c, c2)
            k, h = c // g, c2 // g
            Delta = h * 2 ** beta - k * 3 ** a
            assert F == g * Delta and g % Delta == 0
            t0 = g // Delta
            assert F == Delta * Delta * t0 and abs(F) <= g * g
            sol = rational_configuration(S, r, v, c, c2)
            assert sol[1] == 3 ** v * k * k * t0 and sol[3] == 3 ** v * h * k * t0
            assert (F > 0) == (sol[1] > 0)
        else:
            g = gcd(c, c2)
            k, h = c // g, c2 // g
            Delta = h * 2 ** beta - k * 3 ** a
            assert Delta == 0 or g % Delta != 0     # Delta | g  <=>  F | c^2
    # (i) c' next to 3^a c / 2^beta
    for _ in range(200000):
        S = rnd.randint(2, 7)
        r = rnd.randint(1, 3)
        v = rnd.randint(1, 3)
        a, beta = S + v, S + r + 2 * v
        c = 2 * rnd.randint(0, 3000) + 1
        c2 = (3 ** a * c) // 2 ** beta + rnd.randint(-3, 4)
        if c2 <= 0 or c2 % 2 == 0 or c2 % 3 == 0 or c2 == c:
            continue
        one(S, r, v, c, c2, 'near')
    # (ii) forced solutions
    for _ in range(4000):
        S = rnd.randint(2, 9)
        r = rnd.randint(1, 4)
        v = rnd.randint(1, 4)
        a, beta = S + v, S + r + 2 * v
        k = 2 * rnd.randint(0, 40) + 1
        h = 2 * rnd.randint(0, 40) + 1
        if gcd(h, k) != 1 or h % 3 == 0 or h == k:
            continue
        Delta = h * 2 ** beta - k * 3 ** a
        t = rnd.choice([1, 5, 7, 11, 13, 17, 19, 23, 25])
        t0 = t if Delta > 0 else -t
        c, c2 = k * Delta * t0, h * Delta * t0
        assert c > 0 and c2 > 0
        one(S, r, v, c, c2, 'forced')
        assert is_configuration(S, r, v, c, c2)
    return st


def main():
    out = dict(part_A=part_a(), part_B=part_b())
    print(json.dumps(out, indent=1))


if __name__ == '__main__':
    main()
