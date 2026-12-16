"""Exact small-input decoder and checks for research/Cycle-order-extension.md."""
from csv import reader
from fractions import Fraction as F
from pathlib import Path
from itertools import permutations
from math import gcd
from random import Random


def v2(n):
    assert n > 0
    return (n & -n).bit_length() - 1


def match(labels, valuations):
    """Return input ranks in sorted image order or None on failure."""
    unused = list(range(len(labels)))
    order = []
    for w in valuations:
        for j in unused:
            if min(1, 2 - labels[j]) <= w:
                unused.remove(j)
                order.append(j)
                break
        else:
            return None
    return order


def orbit_and_marks(order, p):
    """Recover rank orbit and the cuts crossed by an inversion."""
    s = len(order)
    step = [None] * s
    prefix_max = -1
    marks = []
    for k, j in enumerate(order):
        step[j] = (k + p) % s
        prefix_max = max(prefix_max, j)
        if prefix_max > k:
            marks.append(k)
    orbit = [0]
    while step[orbit[-1]] != 0:
        orbit.append(step[orbit[-1]])
    return orbit, marks


def fractions(labels, order, p):
    """Compute the fractional parts by the grid recurrence."""
    s = len(labels)
    h = max(1, max(labels)) - 1
    if not h:
        return [F(0)] * s
    d = 1 << h
    inv3 = pow(3, -1, d)
    c = [0 if z == 0 else d >> (z - 1) for z in labels]
    grid = [0] * s
    for _ in range(h):
        nxt = [0] * s
        for k, j in enumerate(order):
            r = (k + p) % s
            a = 1 + (k + p >= s)
            nxt[j] = ((grid[r] << a) - c[j]) * inv3 % d
        grid = nxt
    return [F(q, d) for q in grid]


def preceding_gap(j, next_gap, tau, p):
    a = 1 + (j + p >= len(tau) - 1)
    return ((next_gap << a) - tau[j + 1] + tau[j] + 1) // 3


def decode(s, n, labels, seed=None):
    """Return validated odd states in time order or None.

    Use the first gap in the only unmarked residue class as seed.
    If every class is marked, the seed is ignored. Also allow the
    trivial fixed point as a positive control. Intended for small s.
    """
    p = n - s
    if s < 1 or len(labels) != s or not (0 < p < s or p == s == 1):
        return None
    if labels[0] or any(z < 0 or z == 1 for z in labels):
        return None
    g = gcd(s, p)
    r = [(j + p) % s for j in range(s)]
    a = [1 + (j + p >= s) for j in range(s)]
    order = match(labels, [min(1, a[k] + 1 - labels[r[k]]) for k in range(s)])
    if order is None:
        return None
    orbit, marks = orbit_and_marks(order, p)
    if len(orbit) != s:
        return None
    f = fractions(labels, order, p)
    if f[0] or any((F(1 << (z - 1)) * f[j]) % 2 != 1 if z else f[j] != 0
                   for j, z in enumerate(labels)):
        return None
    tau = [int((3 * f[j] - (1 << a[j]) * f[r[j]]) // 1) + 1 for j in range(s)]
    u = order[0]
    if u and labels[u] < 3:
        return None
    b0 = 3 * f[u] + F(2, 1 << labels[u])
    first_correction = b0 - (1 << a[0]) * f[r[0]]
    if first_correction not in (tau[0], tau[0] + 1):
        return None
    tau.append(int(2 * first_correction))
    anchors = {}
    for j in marks:
        if not 0 < (f[j + 1] - f[j]) % 1 < F(2, 3):
            return None
        anchors.setdefault(j % g, (j, int(f[j + 1] < f[j])))
    assert len(anchors) >= g - 1
    gaps = [None] * s
    for residue in range(g):
        j, value = anchors.get(residue, (residue, seed))
        if value is None or value < 0:
            return None
        gaps[j] = value
        for _ in range(s // g):
            i = (j - p) % s
            value = preceding_gap(i, value, tau, p)
            if value < 0 or gaps[i] not in (None, value):
                return None
            gaps[i] = value
            j = i
    q = sum(gaps)
    if q % 4 != 2:
        return None
    m = q // 2
    ranked = []
    for j, gap in enumerate(gaps):
        y = q + f[j]
        if not y < q + gap + f[(j + 1) % s]:
            return None
        x = y.numerator >> v2(y.numerator)
        z = (x // m).bit_length() - 1
        if z < 0 or (0 if z < 2 else z) != labels[j] or y != F(2 * x, 1 << z):
            return None
        ranked.append(x)
        q += gap
    if ranked[0] != m or len(set(ranked)) != s:
        return None
    xs = [ranked[j] for j in orbit]
    total = 0
    for i, x in enumerate(xs):
        y = 3 * x + 1
        e = v2(y)
        if y >> e != xs[(i + 1) % s]:
            return None
        total += e
    return xs if total == n else None


def local_controls():
    """Actual odd inputs and images, without assuming cycle closure."""
    rng = Random(731)
    inversions = 0
    for _ in range(100):
        m = rng.randrange(3, 100, 2)
        pairs = {}
        # Select one representative per distinct image to prevent ties.
        for z in range(15):
            for x in [(m << z) | 1] + [rng.randrange((m << z) | 1, m << (z + 1), 2)
                                       for _ in range(10)]:
                c = F(2, 1 << z)
                pairs.setdefault(c * (3 * x + 1), (c * x, z))
        rows = sorted((y, z, u) for u, (y, z) in pairs.items())
        labels = [0 if z < 2 else z for y, z, u in rows]
        w = [min(1, v2(u.numerator) - v2(u.denominator)) for u in sorted(pairs)]
        order = match(labels, w)
        assert order == sorted(range(len(rows)), key=lambda j: rows[j][2])
        _, marks = orbit_and_marks(order, 1)
        for j in marks:
            y, yy = rows[j][0], rows[j + 1][0]
            assert 0 < yy - y < F(2, 3)
            assert yy // 1 - y // 1 == int(yy % 1 < y % 1)
        for j, u in enumerate(sorted(pairs)):
            assert 0 < u - 3 * rows[j][0] <= 2
        inversions += sum(j > i for i, j in enumerate(order))
    assert inversions > 0
    return inversions


def permutation_controls():
    count = 0
    for s in range(2, 8):
        for order in permutations(range(s)):
            for p in range(1, s):
                orbit, marks = orbit_and_marks(order, p)
                if len(orbit) == s:
                    g = gcd(s, p)
                    free = set(range(g)) - {j % g for j in marks}
                    assert len(free) <= 1
                    c = sum(x > y for i, x in enumerate(order) for y in order[i+1:])
                    assert c >= len(marks) and (c - g + 1) % 2 == 0
                    if free:
                        b = min(free)
                        error = 0
                        errors = []
                        for j in orbit:
                            errors.append(error)
                            error += order.index(j) - j
                        assert sorted(errors) == sorted(list(range(b+1-g, b+1)) * (s//g))
                    else:
                        assert c >= g + 1
                    count += 1
    return count


def arithmetic_controls():
    rng = Random(1919)
    for _ in range(500):
        s = rng.randrange(2, 60)
        p = rng.randrange(1, s)
        labels = [rng.choice([0] + list(range(2, 16))) for _ in range(s)]
        order = rng.sample(range(s), s)
        f = fractions(labels, order, p)
        for k, j in enumerate(order):
            a = 1 + (k + p >= s)
            assert (3*f[j] - (1 << a)*f[(k+p) % s] + F(2, 1 << labels[j])) % 1 == 0
        # Build integer equations with arbitrary bits and test every wrap.
        q = sorted(rng.sample(range(1000, 1900), s))
        q[0] = 1000
        q.append(2*q[0])
        eps = [rng.randrange(2) for _ in range(s)]
        tau = [(q[(j+p) % s] << (1 + (j+p >= s))) - 3*q[j] - eps[j] for j in range(s)]
        tau.append(2*(tau[0] + eps[0]))
        gaps = [q[j+1]-q[j] for j in range(s)]
        for j in range(s):
            assert preceding_gap(j, gaps[(j+p) % s], tau, p) == gaps[j]


def period_examples():
    """Bound (6) and the adjacent-swap test with rational endpoints only."""
    from cycle_product_band import log_bounds

    a, b = log_bounds(5, 600)  # ln(3/2) and ln 2 in a common scale
    c, d = log_bounds(3, 600)
    cap = F(1, 1 << 72)
    grouped = []
    undecided = []
    with Path(__file__).with_name("cycle_phase_pair.csv").open() as handle:
        rows = list(reader(handle))[1:]
    assert len(rows) == 31
    for row in rows:
        s, n, _ = map(int, row)
        g = gcd(s, n)
        w = s // g
        lo = F(n - s, s) - F(b, c)
        hi = F(n - s, s) - F(a, d)
        assert 0 < lo < hi < cap
        t = pow(n // g, -1, w)
        if all(w*min(h*hi, (s-h)*(cap-lo)) <= 1 for h in range(t, s, w)):
            grouped.append((s, g))
            if g == 1:
                assert s*t*hi <= 1
        else:
            assert g == 1 and s*s*hi < 3 and s*((2*t) % s)*hi < 2
            undecided.append((s, n))
    assert len(grouped) == 28 and sum(g > 1 for s, g in grouped) == 8
    assert undecided == [(209585477303, 332185122221), (1028166930505, 1629606029332),
                         (16981022613318, 26914284066007)]
    return len(grouped), len(undecided)


if __name__ == "__main__":
    print("Pairs passing (6), remaining pairs allowing only adjacent swaps:", period_examples())
    assert decode(1, 2, [0], 2) == [1]
    assert all(decode(1, 2, [0], d) is None for d in range(10) if d != 2)
    arithmetic_controls()
    print("Grid and rounding checks passed for 500 synthetic systems.")
    print(f"Checked {permutation_controls()} transitive permutations with shifts.")
    print(f"Local sorting checks passed with {local_controls()} displaced inputs moving earlier.")
    print("The fixed point 1 passes full reconstruction. No nontrivial cycle is assumed.")
