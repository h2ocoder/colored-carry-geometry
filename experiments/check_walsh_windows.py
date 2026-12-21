"""Sharp cutoffs for upper Walsh coefficients, see research/Walsh-windows.md.

Use Python 3.9+ with assertions enabled. No floating-point orbit arithmetic.
"""

from itertools import product
import json
from math import inf

if __package__:
    from .trace_period_lattice import cycle, step
else:
    from trace_period_lattice import cycle, step

ROWS = [tuple((-1)**bin(h & j).count("1") for j in range(8)) for h in range(8)]
CODE = {tuple((1-e*s)//2 for s in row) for e in (1, -1) for row in ROWS}


def valuation(n):
    return (n & -n).bit_length()-1 if n else inf


def orbit(x, length, q=1):
    out = []
    for _ in range(length):
        out.append(x)
        x = step(x, q)
    return out


def coefficient(a, d, h, t):
    return sum(s*a[t+j*d] for j, s in enumerate(ROWS[h]))


def lattice(a, d, t):
    return tuple(n % 2 for n in a[t:t+8*d:d]) in CODE


def realize(bits):
    """Least positive representative of a prescribed parity prefix."""
    m = 1 << len(bits)
    carry = 0
    slope = 1
    for j, bit in enumerate(bits):
        if bit:
            carry = 3*carry+(1 << j)
            slope *= 3
    x = -carry*pow(slope, -1, m) % m or m
    assert [t % 2 for t in orbit(x, len(bits))] == bits
    return x


def check(a, d):
    """Every T available, all four upper coordinates and all bit depths."""
    end = len(a)-7*d-1
    assert end >= 4*d
    w = valuation(a[0]-a[4*d])
    first = all(sum(a[t:t+4*d:d]) % 2 == 0 for t in range(d))
    code = True
    minima = [inf]*4
    for t in range(end+1):
        code &= lattice(a, d, t)
        if t >= 2*d-1:
            assert code == (first and w >= t+3*d+1)
        for i, h in enumerate(range(4, 8)):
            v = valuation(coefficient(a, d, h, t))
            minima[i] = min(minima[i], v)
            if w >= t+3*d:
                assert v == w-t-3*d
                if w != inf:
                    gap = a[t]-a[t+4*d]
                    odd_part = abs(gap) >> (w-t)
                    assert coefficient(a, d, h, t) % odd_part == 0
            if t >= 4*d:
                # Clip below depth two, where the equivalence need not hold.
                assert max(1, minima[i]) == max(1, w-t-3*d)


def cutoff_example(d, h):
    """Force failure exactly at 4d despite passing the first 4d tests."""
    template = orbit((167, 192, 598, 715)[h-4], 11)
    bits = [0]*(11*d+1)
    bits[d-1:11*d:d] = [x % 2 for x in template]
    bits[-1] = (1+sum(bits[4*d:11*d:d])) % 2
    x = realize(bits)
    a = orbit(x, 11*d+1)
    check(a, d)
    assert all(coefficient(a, d, h, i) % 4 == 0 for i in range(4*d))
    assert coefficient(a, d, h, 4*d) % 2 == 1
    assert valuation(x-a[4*d]) < 7*d+1
    return x


def overlap_example(d):
    bits = [0]*(9*d)
    for j in range(4, 8):
        bits[d-1+j*d] = 1
    a = orbit(realize(bits), 11*d+1)
    check(a, d)
    assert all(lattice(a, d, i) for i in range(2*d-1))
    assert not lattice(a, d, 2*d-1)
    assert valuation(a[0]-a[4*d]) == d-1


def first_run(a, d):
    """First start through 4d with 2d consecutive lattice windows."""
    assert len(a) >= 13*d
    consecutive = 0
    for i in range(6*d):
        consecutive = consecutive+1 if lattice(a, d, i) else 0
        if consecutive == 2*d:
            return i+1-consecutive
    return None


def early_runs(x):
    d = 1
    while 3**(8*d)*(x+1) > 2**(13*d):
        d += 1
    a = orbit(x, 1024)
    entry = next(i for i, u in enumerate(a) if u in (1, 2))
    # Once the height test applies the first run starts exactly at entry,
    # provided the search interval reaches entry.
    start = max(d, (entry+3)//4)
    for k in {d, max(d, start-1), start, start+1}:
        assert first_run(a, k) == (entry if 4*k >= entry else None)
    return {"seed": x, "entry": entry, "height_threshold": d,
            "first_qualifying_stride_above_or_at_threshold": start}


def main():
    assert len(CODE) == 16
    census = [0]*4
    two = 0
    for x in range(1, 8193):
        a = orbit(x, 14)
        check(a, 1)
        for i, h in enumerate(range(4, 8)):
            census[i] += all(coefficient(a, 1, h, j) % 4 == 0 for j in range(5))
        if lattice(a, 1, 0) and lattice(a, 1, 1):
            two += 1
            for t in (0, 1):
                for h in range(4, 8):
                    assert (coefficient(a, 1, h, t) == 0) == (x in (1, 2))
    assert two == 128 and census == [16]*4

    # Include all marked primitive rational cycles through length ten.
    marked = 0
    run_checks = 0
    early_matches = 0
    for n in range(1, 11):
        for w in product((0, 1), repeat=n):
            if not any(w) or any(w == w[j:]+w[:j] for j in range(1, n)):
                continue
            a, q, _ = cycle(w)
            data = orbit(a[0], 49, q)
            assert data[:n+1] == a+[a[0]]
            for d in range(1, 5):
                check(data, d)
            if q > 0:
                period = n if n % 2 else n//2
                if n % 4 == 0 and all(sum(w[i::n//4]) % 2 == 0 for i in range(n//4)):
                    period = n//4
                for d in range(1, 2*n+1):
                    start = first_run(a*((13*d+n-1)//n), d)
                    if start is not None and (4*d) % n:
                        # Small strides can pass locally before the height test applies.
                        assert 5*d < n and 2**(13*d) < 3**(8*d)*(a[0]+q)
                        early_matches += 1
                    else:
                        assert start == (0 if d % period == 0 else None)
                    run_checks += 1
            marked += 1

    # Exact dyadic agreements of varying depths on nonclosed paths.
    trials = 0
    for d in range(1, 9):
        template = [(i*i % 7) % 2 for i in range(4*d)]
        for depth in range(3*d, 9*d+1):
            bits = [template[i % (4*d)] for i in range(4*d+depth+1)]
            bits[-1] ^= 1
            a = orbit(realize(bits), 14*d+1)
            assert valuation(a[0]-a[4*d]) == depth
            check(a, d)
            trials += 1

    for d in range(1, 33):
        overlap_example(d)
    short = [[cutoff_example(d, h) for h in range(4, 8)] for d in range(1, 33)]
    a = orbit(60, 9)
    assert lattice(a, 1, 0) and not lattice(a, 1, 1)
    assert coefficient(a, 1, 5, 0) == 0 and a[4] != a[0]

    a = orbit(1171, 14)
    w = valuation(a[0]-a[4])
    r = [coefficient(a, 1, 7, t) for t in range(7)]
    assert all(lattice(a, 1, t) == (t < 6) for t in range(7))
    assert [valuation(c) for c in r] == list(range(6, -1, -1))
    assert a[2]-a[6] == 128*9 and all(c % 9 == 0 for c in r[2:])
    runs = [early_runs(x) for x in range(1, 513)]
    runs.extend(early_runs(x) for x in (1171, 6171))
    print(json.dumps({
        "stride_one_positive_starts": 8192,
        "two_overlapping_lattice_windows": two,
        "five_multiples_of_four_by_label_4_to_7": census,
        "marked_primitive_rational_cycles_lengths_1_to_10": marked,
        "rational_strides": [1, 2, 3, 4],
        "positive_cycle_stride_checks": run_checks,
        "runs_without_return_at_small_strides": early_matches,
        "early_run_seeds": len(runs),
        "examples": [runs[26], *runs[-2:]],
        "prescribed_match_prefixes": trials,
        "short_cutoff_failures": {
            "strides": [1, 32], "lattice": 32, "mod_four": 128,
            "stride_one_seeds_labels_4_to_7": short[0],
        },
        "worked_example": {"x0": a[0], "x4": a[4], "valuation": w,
                           "walsh_111": r, "first_odd": w-3,
                           "odd_divisor_from_time_two": 9},
    }, indent=2))


if __name__ == "__main__":
    main()
