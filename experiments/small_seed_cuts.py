"""Same count and growth test, restricted to an initial interval of integers."""
from collections import Counter
from math import comb
import json
from prefix_barrier_cuts import counts, floor_counts

if not __debug__:
    raise RuntimeError("Enable assertions")


def run(n=108, s=69, m=385):
    floor = floor_counts(n, s)
    full = counts(n, s, m)
    totals = []
    residues = Counter()
    retained = 0
    for seed in range(1, 2**20):
        x, t, strong = seed, 0, True
        for i in range(1, n+1):
            t += x % 2
            x = (3*x+1)//2 if x % 2 else x//2
            strong &= t >= floor[i]
            if x < seed or t > s or t+n-i < s:
                break
        else:
            h = 2**n*x - 3**s*seed
            assert 0 < h < 3**n
            retained += 1
            if strong:
                residues[h % m] += 1
            if seed == 192751:
                assert strong and x == 495598
        if (seed+1) in (2**14, 2**16, 2**18, 2**20):
            totals.append(dict(seed_bound_exclusive=seed+1, no_descent_count=retained,
                               multiplier_survivors=sum(residues.values()),
                               distinct_carry_residues=len(residues),
                               colliding_pairs=sum(comb(v, 2) for v in residues.values()),
                               zero_residue=residues[0]))
    return dict(n=n, s=s, M=m, full_count=comb(n, s),
                full_multiplier_survivors=sum(full), full_residues=m-full.count(0),
                small_seed_census=totals, final_histogram=dict(sorted(residues.items())))


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
