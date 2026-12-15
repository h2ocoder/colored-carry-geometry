"""Condition on prefix growth, including a necessary minimum-cycle barrier."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd
import json
from fixed_count_cuts import critical
from window_divisors import carry

if not __debug__:
    raise RuntimeError("Enable assertions")


def floor_counts(n, s):
    # 3^S_i / 2^i >= min(1, 3^s / 2^n).
    return [next(t for t in range(i+1) if 3**t * 2**n >= 2**i * min(2**n, 3**s))
            for i in range(n+1)]


def counts(n, s, m, holes=()):
    floor = floor_counts(n, s)
    skip = {j for a, b in holes for j in range(a+1, b)}
    table = {0: [1]+[0]*(m-1)}
    for i in range(1, n+1):
        new = {}
        dest = [(3*h + 2**(i-1)) % m for h in range(m)]
        for k in range(max(s-n+i, 0 if i in skip else floor[i]), min(s, i)+1):
            v = table[k][:] if k in table else [0]*m
            if k-1 in table:
                for a, weight in zip(dest, table[k-1]):
                    v[a] += weight
            new[k] = v
        table = new
    return table.get(s, [0]*m)


def census(n, s, m):
    sample = counts(n, s, m)
    total = sum(sample)
    assert total*n >= comb(n, s)
    e = max(abs(m*v-total) for v in sample)
    return dict(n=n, s=s, modulus=m, surviving=total, original=comb(n, s),
                missing=sample.count(0), relative_error=str(Fraction(e, total)),
                ceil_error_times_10power12=(e*10**12+total-1)//total)


def check_holes():
    n, m = 16, 35
    intervals = [(1, 5), (6, 10), (11, 15)]
    rows = []
    for s in (critical(n), critical(n)+1):
        exact = counts(n, s, m)
        signed = [0]*m
        for k in range(1, len(intervals)+1):
            for subset in combinations(intervals, k):
                relax = counts(n, s, m, subset)
                for h, val in enumerate(relax):
                    signed[h] += (-1)**(k+1)*val
        residual = Counter()
        accepted = Counter()
        floor = floor_counts(n, s)
        for w in product((0, 1), repeat=n):
            if sum(w) != s:
                continue
            bad = {i for i in range(n+1) if sum(w[:i]) < floor[i]}
            if not bad:
                accepted[carry(w) % m] += 1
            elif (all(any(a < i < b for a, b in intervals) for i in bad)
                  and all(any(a < i < b for i in bad) for a, b in intervals)):
                residual[carry(w) % m] += 1
                for a, b in intervals:
                    assert 0 <= sum(w[:a])-floor[a] <= b-a
        for h in range(m):
            assert exact[h] == accepted[h]
            assert signed[h]-exact[h] == (-1)**(len(intervals)+1)*residual[h]
        rows.append(dict(n=n, s=s, surviving=sum(exact), signed_sum=sum(signed),
                         outside_valid_but_failing_every_hole=sum(residual.values())))
    return rows


def compare_integer(n):
    s = critical(n)+1
    floor = floor_counts(n, s)
    total = kept = extra = integral = 0
    example = None
    for x in range(1, 2**n):
        v, t, strong, actual = x, 0, True, True
        for i in range(1, n+1):
            t += v % 2
            v = (3*v+1)//2 if v % 2 else v//2
            strong &= t >= floor[i]
            actual &= v >= x
        if t != s:
            continue
        total += 1
        kept += strong
        assert not strong or actual
        if actual and not strong:
            extra += 1
            example = x
        integral += gcd(v-x, 2**n-3**s) == abs(2**n-3**s)
    assert total == comb(n, s) and kept == sum(counts(n, s, 5))
    return dict(n=n, s=s, multiplier_survivors=kept,
                additional_integer_survivors=extra, last_additional_seed=example,
                integral_closures=integral)


if __name__ == "__main__":
    print(json.dumps(dict(holes=check_holes(), integer_comparison=[compare_integer(n)
                         for n in range(3, 19)], counts=[census(n, critical(n)+u, 385)
                         for n in (12, 24, 60, 108, 192) for u in (0, 1)]), indent=2))
