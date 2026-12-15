"""Exact tests for cancellation across overlapping scalar parity windows."""
from math import gcd, lcm, prod
import json
from prime_cuts import path

if not __debug__:
    raise RuntimeError("Enable assertions")


def carry(word):
    h = 0
    for j, bit in enumerate(word):
        if bit:
            h = 3*h + (1 << j)
    return h


def closure(word):
    h = carry(word)
    s = sum(word)
    d = (1 << len(word)) - 3**s
    assert 0 <= h < 3**len(word)
    assert 2*carry(word[1:] + word[:1]) == 3**word[0]*h + word[0]*d
    return s, abs(d), gcd(h, d)


def check(w, n, counts, states=None):
    k = len(w)-n+1
    assert 1 <= k <= n+1
    data = [closure(w[i:i+n]) for i in range(k)]
    counts["blocks"] += 1
    if states is not None:
        for i, (_, d, g) in enumerate(data):
            assert g == gcd(states[i+n]-states[i], d)
            counts["integer_endpoint_checks"] += 1
    changes = [0]
    for i in range(k-1):
        if w[i] != w[i+n]:
            changes.append(i+1)
        else:
            assert data[i] == data[i+1]
            counts["rotation_steps"] += 1
    distance = 0
    joint = 1
    for t, j in enumerate(changes):
        for i in changes[:t]:
            u, v = w[i:j], w[i+n:j+n]
            assert u != v
            a = gcd(data[i][2], data[j][2])
            diff = abs(sum(u)-sum(v))
            if diff:
                bound = 3**diff-1
                counts["unequal_counts"] += 1
            else:
                bound = abs(carry(u)-carry(v))
                counts["equal_counts"] += 1
            assert 0 < bound < 3**(j-i) and bound % a == 0
            if a > 1:
                counts["shared_pairs"] += 1
                assert j-i >= 3
            if a > 1 and j-i == 3:
                counts["returns_at_three"] += 1
            distance += j-i
            joint *= a
    budget = lcm(*(data[i][1] for i in changes))
    used = prod(data[i][2] for i in changes)
    assert used <= budget*joint <= budget*3**distance
    return dict(lag=n, windows=k, representatives=len(changes),
                odd_counts=len({x[0] for x in data}), product=used,
                max_cancelled=max(x[2] for x in data), first_use_lcm=budget,
                pair_gcd_product=joint, sum_distances=distance)


def main():
    stats = dict.fromkeys(("blocks", "integer_endpoint_checks", "rotation_steps",
                           "unequal_counts", "equal_counts", "shared_pairs", "returns_at_three"), 0)
    for n in range(1, 9):
        for u in range(1 << (2*n)):
            w = [(u >> i) & 1 for i in range(2*n)]
            check(w, n, stats)
    actual = []
    for seed, n in [(27, 35), (192751, 54), (837799, 80), (2**96-1, 48)]:
        xs = path(seed, 2*n)
        actual.append(dict(seed=seed, **check([x % 2 for x in xs[:-1]], n, stats, xs)))
    # Two unequal length-6 windows can both cancel 5. Matching rotations
    # can retain every factor even on adjacent windows.
    examples = []
    for text, n in [("10101010", 4), ("011000110", 6), ("00001111", 4)]:
        w = [int(b) for b in text]
        gs = [closure(w[i:i+n])[2] for i in range(len(w)-n+1)]
        examples.append(dict(word=text, lag=n, cancellations=gs))
    assert examples[1]["cancellations"][::3] == [5, 5]
    print(json.dumps(dict(counts=stats, trajectories=actual, examples=examples), indent=2))


if __name__ == "__main__":
    main()
