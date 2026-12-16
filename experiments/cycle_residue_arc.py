"""Integer certificate for research/Cycle-residue-arc.md.

Use Python 3.10+ with NumPy, assertions enabled. No floating-point tests.
The 31 witnesses below contain the block count, lower cell numerator
(after trimming), and positions to vary. Everything else is rederived.
"""
import csv
from math import prod
from pathlib import Path

import numpy as np

from cycle_phase_pair import P, Q, preliminary

GRID = 1 << 31
TRIM = 10**6
WITNESSES = [
    (29, 438156415352, (2, 3, 4, 8, 14, 15, 18, 24, 25)),
    (31, 21496461828, (1, 8, 9, 11, 12, 13, 15, 16, 23, 24, 27, 29)),
    (28, 251321900418, (2, 3, 4, 8, 15, 18, 24, 25)),
    (29, 438156415352, (2, 3, 4, 8, 15, 18, 24, 25)),
    (30, 1000000, (2, 3, 4, 8, 14, 15, 18, 24, 25, 27)),
    (30, 1000000, (1, 8, 9, 12, 13, 15, 16, 24, 27, 28)),
    (29, 438156415352, (1, 8, 12, 13, 15, 16, 24, 27)),
    (31, 21496461828, (1, 8, 9, 12, 13, 15, 16, 24, 27, 29)),
    (30, 477835018249, (1, 8, 12, 13, 15, 16, 24, 27, 28)),
    (31, 21496461828, (2, 3, 4, 8, 15, 18, 24, 25, 27)),
    (31, 21496461828, (1, 8, 12, 13, 15, 16, 23, 24, 27, 29)),
    (32, 21496461828, (1, 8, 11, 12, 13, 15, 16, 24, 28, 31)),
    (32, 208330976762, (1, 8, 13, 15, 16, 24, 28, 30, 31)),
    (33, 21496461828, (1, 8, 9, 12, 15, 16, 24, 25, 26, 27, 32)),
    (34, 21496461828, (2, 6, 8, 9, 11, 12, 15, 16, 24, 25, 26, 28)),
    (36, 21496461828, (4, 6, 7, 8, 12, 14, 15, 16, 20, 24, 25, 28, 31)),
    (33, 395165491696, (1, 8, 9, 12, 15, 16, 24, 25, 26)),
    (35, 125661450209, (2, 9, 12, 15, 16, 24, 25, 26, 30, 31)),
    (36, 21496461828, (2, 9, 12, 15, 16, 24, 25, 26, 29, 31, 34)),
    (37, 499330480077, (2, 12, 16, 24, 25, 26, 29, 31, 32)),
    (38, 42991923656, (2, 16, 24, 25, 26, 29, 31, 32, 33, 36)),
    (40, 416660953524, (2, 11, 16, 19, 24, 25, 26, 30, 31, 32)),
    (41, 42991923656, (2, 6, 16, 18, 19, 22, 24, 25, 26, 30, 31, 32)),
    (45, 64487385484, (2, 8, 13, 16, 19, 22, 24, 25, 26, 30, 31, 32, 40)),
    (48, 64487385484, (1, 4, 6, 7, 8, 13, 16, 24, 28, 30, 31, 36, 39, 42, 47)),
    (47, 438156415352, (2, 13, 16, 19, 22, 24, 25, 26, 30, 31, 32, 34, 42)),
    (50, 438156415352, (2, 8, 13, 16, 19, 22, 24, 25, 26, 30, 31, 32, 37, 44, 48)),
    (57, 3313320759, (2, 8, 13, 15, 16, 18, 19, 22, 24, 25, 26, 30, 31, 32, 37, 48, 50, 54)),
    (56, 190147835693, (2, 8, 13, 16, 19, 22, 24, 25, 26, 30, 31, 32, 37, 48, 49, 54)),
    (63, 24808782587, (1, 4, 6, 7, 8, 13, 16, 24, 28, 30, 31, 36, 41, 48, 51, 54, 58, 60)),
    (62, 24808782587, (4, 6, 7, 8, 13, 16, 24, 28, 30, 31, 36, 41, 48, 51, 53, 54, 57)),
]


def cell(n, lo):
    assert 1 <= n <= 128
    cuts = sorted([(i*Q) % P for i in range(-n, 1)]+[P])
    start = cuts.index(lo-TRIM)
    hi = cuts[start+1]-TRIM
    assert 50000*(hi-lo) > P
    counts = [-((lo-i*Q)//P) for i in range(-n, 1)]
    pattern = [b-a for a, b in zip(counts, counts[1:])]
    assert all(t in (1, 2) for t in pattern)
    return hi, pattern


def contributions(pattern, indices):
    """Grid coordinates of each selected digit, in chronological order."""
    assert tuple(sorted(set(indices))) == indices
    assert all(0 <= i < len(pattern) for i in indices)
    odd = sum(pattern)
    modulus = 3**odd
    length = len(pattern)+odd
    rows = []
    for i, t in enumerate(pattern):
        odd -= t
        if i in indices:
            coefficient = (3**odd * pow(2, -length, modulus)) % modulus
            alphabet = (0, 1) if t == 1 else (0, 2, 5)
            rows.append(tuple((a*coefficient % modulus)*GRID//modulus
                              for a in alphabet))
        length -= t+1
    assert length == odd == 0
    return rows


def grid_sums(rows):
    """All modular sums with multiplicity. Each addition is below 2*GRID."""
    sums = np.empty(prod(len(row) for row in rows), dtype=np.uint32)
    sums[0] = 0
    size = 1
    for row in rows:
        assert row[0] == 0 and all(0 <= x < GRID for x in row)
        for i, x in enumerate(row[1:], 1):
            dst = sums[i*size:(i+1)*size]
            np.add(sums[:size], np.uint32(x), out=dst)
            np.bitwise_and(dst, np.uint32(GRID-1), out=dst)
        size *= len(row)
    assert size == len(sums)
    sums.sort()
    return sums


def arc_bound(a, diameter, limit):
    """No closed circular interval of this diameter holds limit+1 points."""
    assert 0 < limit < len(a) and 0 <= diameter < GRID
    for i in range(0, len(a)-limit, 1 << 19):
        j = min(len(a)-limit, i+(1 << 19))
        assert int((a[i+limit:j+limit]-a[i:j]).min()) > diameter
    assert int((a[:limit]+np.uint32(GRID)-a[-limit:]).min()) > diameter


def certify(s, cap, witness):
    n, lo, indices = witness
    hi, pattern = cell(n, lo)
    X = 812*cap*(2*P+hi)*(hi-lo)//(2000*P*P)
    modulus = 3**sum(pattern)
    assert X < modulus
    target = s*(50000*(hi-lo)-P)//(50000*Q)+1
    words = prod(t+1 for t in pattern)
    rows = contributions(pattern, indices)
    selected = prod(len(row) for row in rows)
    assert words % selected == 0
    outside = words//selected
    limit = (target-1)//outside
    diameter = X*GRID//modulus+len(rows)
    arc_bound(grid_sums(rows), diameter, limit)
    assert outside*limit < target
    return target, outside*limit, selected


def main():
    preliminary()
    path = Path(__file__).with_name('cycle_phase_pair.csv')
    with path.open() as stream:
        reader = csv.reader(stream)
        assert next(reader) == ['s','N','strict_upper_bound_on_m']
        pairs = [tuple(map(int, row)) for row in reader]
    assert len(pairs) == len(WITNESSES) == 31
    assert len({(s, n) for s, n, cap in pairs}) == len(pairs)
    for i, ((s, period, cap), witness) in enumerate(zip(pairs, WITNESSES), 1):
        needed, bound, count = certify(s, cap, witness)
        print(i, 'odd period',s,'required',needed,'at most',bound,
              'grid sums',count,flush=True)
    print('Excluded all 31 rows.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
