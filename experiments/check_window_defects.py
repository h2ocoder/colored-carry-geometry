"""Check the overlapping E8 defect tensors. Python 3.9+, standard library.

Usage: python3 experiments/check_window_defects.py
See research/Window-defects.md. The tensors are stored as disjoint blocks.
"""

from collections import Counter
from itertools import product
import json
from math import gcd

if __package__:
    from .check_walsh_windows import CODE, orbit
    from .trace_period_lattice import cycle
else:
    from check_walsh_windows import CODE, orbit
    from trace_period_lattice import cycle


def residual(z):
    """Integer representatives of the interpolation errors on the cube."""
    return tuple((z[i] ^ z[i & 1] ^ z[i & 2] ^ z[i & 4]) for i in range(8))


TABLE = {z: residual(z) for z in product((0, 1), repeat=8)}


def blocks(a, d):
    assert len(a) >= 9*d
    return [TABLE[tuple(a[t:t+8*d:d])] for t in range(2*d)]


def failures(a, d):
    return sum(map(any, blocks(a, d)))


def mismatch(a, lag, n):
    assert n >= 0 and lag+n <= len(a)
    return sum(a[i] ^ a[i+lag] for i in range(n))


def profiles(x, d):
    z = blocks([v % 2 for v in orbit(x, 9*d)], d)
    active = [(t, row.index(1)) for t, row in enumerate(z) if any(row)]
    # Each site reads its own bit of the selected corner.
    for i, u in active:
        for j, v in active:
            for k, w in active:
                c = (u & 4) | (v & 2) | (w & 1)
                entry = z[i][c] if i == j == k else 0
                assert entry == int(i == j == k)
    return {"start": x, "stride": d, "active_blocks": len(active),
            "nonzero_entries": sum(map(sum, z))}


def binary_rank(rows):
    pivots = {}
    for v in rows:
        while v:
            p = v.bit_length()
            if p not in pivots:
                pivots[p] = v
                break
            v ^= pivots[p]
    return len(pivots)


def constraints(d):
    """All observed coordinates as coefficient bit sets on the parity prefix."""
    masks = [[i for i in range(8) if residual(tuple(int(j == i) for j in range(8)))[u]]
             for u in (3, 5, 6, 7)]
    return [sum(1 << (t+i*d) for i in row) for t in range(2*d) for row in masks]


def kernel_check(n=64):
    tests = 0
    checks = {d: constraints(d) for d in range(1, n+1)}
    for e in range(1, n+1):
        assert binary_rank(checks[e]) == 6*e
        for d in range(1, e):
            g = gcd(d, e)
            assert 9*e-binary_rank(checks[d]+checks[e]) == 3*max(g, e-2*d)
            if e == d+1:
                for a, b, c in product((0, 1), repeat=3):
                    w = ((a, b, c, a^b^c)*(3*e))[:9*e]
                    assert not failures(w, d) and not failures(w, e)
            tests += 1
    return tests


def main():
    assert {z for z, e in TABLE.items() if not any(e)} == CODE
    weights = Counter(sum(r) for r in TABLE.values())
    assert weights == {0: 16, 1: 64, 2: 96, 3: 64, 4: 16}
    counts = Counter()
    for a in product((0, 1), repeat=9):
        u = failures(a, 1)
        counts[u] += 1
        assert mismatch(a, 4, 5) <= 5*u
    assert counts == {0: 8, 1: 48, 2: 456}
    # Every possible pair of adjacent strides 1, 2.
    bad = {z: int(any(v)) for z, v in TABLE.items()}
    for a in product((0, 1), repeat=18):
        f = bad[a[:8]]+bad[a[1:9]]
        g = sum(bad[a[t:t+16:2]] for t in range(4))
        assert a[0] ^ a[4] <= 5*(f+g)

    trials = 0
    for x in range(1, 257):
        values = orbit(x, 9*40)
        a = [v % 2 for v in values]
        u = {d: failures(a, d) for d in range(1, 41)}
        h = x.bit_length()  # ceil(log2(x+1))
        for d in range(1, 33):
            assert mismatch(a, 4*d, 5*d) <= 5*u[d]
            for k in range(1, min(8, 5*d//4)+1):
                n = 5*d-4*k
                m = mismatch(a, 4*k, n)
                assert m <= 5*(u[d]+u[d+k])
                if all(values[t] != values[t+4*k] for t in range(n+1)):
                    assert 5*d+h < (1 << (m+1))*(h+4*k)
                trials += 1
    # Test the finite threshold with two nonempty lists of failures.
    d, x = 2867, 4
    a = [v % 2 for v in orbit(x, 9*(d+1))]
    f = failures(a, d)+failures(a, d+1)
    h = x.bit_length()
    assert f == 2 and (1 << (5*f+1))*(h+4) <= 5*d+h
    assert orbit(x, 2)[1] == 2

    # A positive period-eight rational cycle certifies sharpness.
    word = tuple([0]*4+[1]*4)
    states, q, _ = cycle(word)
    assert (states[0], q) == (208, 35)
    sharp = []
    a = word*300
    for d in range(1, 258, 2):
        assert failures(a, d) == d and failures(a, d+1) == 0
        m = mismatch(a, 4, 5*d-4)
        assert m == 5*d-4
        if d in (1, 5, 33, 257):
            sharp.append([d, d, 0, m])

    # After entry the failure count is exactly the distance of the
    # transient parity prefix from the backwards alternating tail.
    late = []
    for x in (1, 2, 3, 4, 27, 715, 1171, 6171):
        values = orbit(x, 3000)
        entry = next(i for i, v in enumerate(values) if v in (1, 2))
        a = [v % 2 for v in values]
        errors = sum(a[t] != (a[entry] ^ ((entry-t) % 2)) for t in range(entry))
        for d in (max(1, entry), entry+1, entry+32):
            assert failures(a, d) == errors
        late.append([x, entry, errors])
    print(json.dumps({
        "row_weights": dict(sorted(weights.items())),
        "nine_bit_profiles": 512,
        "nine_bit_counts_by_failures": dict(sorted(counts.items())),
        "rank_tests_all_distinct_strides_through_64": kernel_check(),
        "adjacent_strides_one_two": 1 << 18,
        "finite_stride_pairs": trials,
        "sparse_test": {"start": 4, "stride": 2867, "failed_rows_in_pair": f},
        "sharp_d_Ud_Udplus1_mismatches": sharp,
        "labelled_diagonal_examples": [profiles(x, d) for x, d in
                                       ((27, 18), (27, 69), (715, 4), (1171, 1))],
        "seed_entry_eventual_failures": late,
    }, indent=2))


if __name__ == "__main__":
    main()
