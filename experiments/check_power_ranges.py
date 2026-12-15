"""Independent audit of the first-drop histograms, plus old deadline counts.

Run python3 experiments/check_power_ranges.py after generating the range
and sparse certificates. This complements the exhaustive C++ computation.
"""
import json
from collections import defaultdict
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent


def bits_in_common(p):
    return ((p+1) & -(p+1)).bit_length()-1


def verify(p, m, steps):
    # Use blocks ending at the next odd value. Recompute the affine
    # coefficients. The first drop may occur partway through the final
    # block of halvings. Check its preceding step by the slope below.
    remaining = steps
    z = pow(p, m, 1 << (steps+1))
    a = 1
    c = elapsed = odd_count = 0
    while remaining:
        assert z % 2
        a *= 3
        c = 3*c + (1 << elapsed)
        y = 3*z + 1
        e = min(remaining, (y & -y).bit_length()-1)
        assert 0 < e <= remaining
        z = y >> e
        odd_count += 1
        elapsed += e
        remaining -= e
        gap = (1 << elapsed) - a
        dropped = gap > 0 and (m >= elapsed or gap * p**m > c)
        assert dropped == (elapsed == steps)
        assert c < 3**elapsed
    assert (1 << (steps-1)) < a < (1 << steps)
    return odd_count


@lru_cache(None)
def positive(d, length):
    # d ones then a zero are compulsory for odd exponents. Store
    # exact counts by number of odd decisions in a surviving word.
    assert length >= d+1
    paths = {d: 1}
    for j in range(d+2, length+1):
        nxt = defaultdict(int)
        for s, mult in paths.items():
            for v in (s, s+1):
                if 3**v > 1 << j:
                    nxt[v] += mult
        paths = nxt
    return sum(paths.values())


def count_survivors(d, k, length):
    # A complete period on any interval of 2^k consecutive exponents,
    # here for a base p == 3 mod 4 with d = v2(p+1).
    if length < 2:
        return 1 << k
    assert k >= 1 and length <= k+d
    if length <= d+1:
        return 1 << (k-1)
    return positive(d, length) << (k+d-length)


def audit(block):
    header, columns, *lines = block.strip().splitlines()
    p, _, interval, _, last, _, maximizer = header.split()
    p, bound, last, maximizer = map(int, (p, interval[3:], last, maximizer))
    K, d = bound.bit_length()-1, bits_in_common(p)
    assert p % 4 == 3 and 1 << K == bound and columns == 'first_drop count least_exponent'
    data = {}
    for line in lines:
        step, count, m = map(int, line.split())
        assert step not in data and count > 0 and 0 < m <= bound
        verify(p, m, step)
        data[step] = count, m
    assert max(data) == last and data[last][1] == maximizer
    assert sum(count for count, m in data.values()) == bound
    for j in range(K+d+1):
        survivors = sum(count for step, (count, _) in data.items() if step > j)
        assert survivors == count_survivors(d, K, j)
    # m=2^K drops immediately at step 2. The preceding exponents
    # partition into the K complete dyadic blocks, starting at m=1.
    missed = sum(count_survivors(d, k, k) for k in range(K))
    return dict(base=p, upper=bound, missed_old_deadline=missed,
                maximum=last, times_attained=data[last][0], first_maximizer=maximizer,
                odd_steps_in_maximum=verify(p, maximizer, last))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    ranges = (HERE/'exponent_range_results.txt').read_text().split('base ')[1:]
    sparse = json.loads((HERE/'sparse_power_descent_results.json').read_text())
    for row in sparse:
        verify(row['base'], int(row['attaining_exponent']), row['sharp_uniform_maximum'])
    results = [audit(b) for b in ranges]
    assert [row['base'] for row in results] == [3, 7, 11, 19, 23]
    print(json.dumps(results, indent=2))
