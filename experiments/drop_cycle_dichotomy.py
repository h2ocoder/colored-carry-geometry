"""Check research/Drop-cycle-dichotomy.md with Python 3.10+ and exact arithmetic."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb, gcd

from cycle_product_band import P as ANCHOR_P, Q as ANCHOR_Q, WIDTH, number
from cycle_product_transfer import anchored


Q = 1 << 20
P = 1_661_954
LIMIT = 72
MINIMUM = 1 << 71
ALPHABET = range(1, 6)
COMMON = ((1, 2, 1, 2, 2), (1, 2, 1, 2, 3), (1, 2, 1, 1, 3))
SHARED_8 = ((2, 1, 2, 2), (2, 1, 2, 3), (1, 1, 1, 3), (3, 1, 1, 3))
SHARED_13 = COMMON[:2] + ((1, 1, 2, 1, 1, 3), (3, 1, 2, 1, 1, 3))
WIDTH_41 = WIDTH + (ANCHOR_Q + 27) // 28
WIDTH_45 = WIDTH + (17 * ANCHOR_Q + 99) // 100


def log_interval(n):
    """Rational bounds on ln(n), via the series for twice atanh((n-1)/(n+1))."""
    u = F(n - 1, n + 1)
    lower = 2 * sum(u ** j / j for j in range(1, 80, 2))
    return lower, lower + 2 * u**81 / (81 * (1 - u**2))


def check_parameters():
    a, b = log_interval(2)
    c, d = log_interval(3)
    lower, upper = c / b, d / a
    assert a > F(2, 3)
    assert P - F(1, 2) < Q * lower < Q * upper < P + F(1, 2)
    assert F(1, 2) + F(Q, 2 * MINIMUM) < 1
    assert upper + F(1, 2 * MINIMUM) < F(8, 5)
    first, second = F(103768467013, 65470613321), F(10439860591, 6586818670)
    assert first < lower < upper + F(1, 2 * MINIMUM) < second
    p, q = first.numerator, first.denominator
    r, t = second.numerator, second.denominator
    assert q * r - p * t == 1 and q + t == 72057431991 > 2**36
    assert 15 * 3 * 4115 < 2 * 305**2
    assert 3 * 16 * MINIMUM + 1 < 64 * MINIMUM


def check_drops():
    """Check every proper slope, strict last decrease, length and destination."""
    words = [('10', 3, 1)]
    words += [('110' * r + '1100', 5 * r + 6, -1) for r in range(5)]
    for word, length, sign in words:
        U, V, C = 1, 1, 0
        for j, bit in enumerate(word):
            if bit == '1':
                V, C = 3 * V, 3 * C + U
            U *= 2
            if j + 1 < len(word):
                assert V > U
        assert (U - V) * MINIMUM > C
        assert (C - sign * U) % 3 == 0
        assert len(word) + word.count('1') == length


def transitions():
    """Remember the longest suffix that can still begin an excluded pattern."""
    forbidden = {(i, j) for i in ALPHABET if i % 2 == 0
                 for j in ALPHABET if j >= 2}
    forbidden.update((i,) + (1, 2) * r + (1, j)
                     for i in ALPHABET if i % 2 == 1
                     for j in ALPHABET if j >= 3 for r in range(5))
    prefixes = {word[:i] for word in forbidden for i in range(len(word))}
    result = {}
    for state in prefixes:
        edges = []
        for e in ALPHABET:
            new = state + (e,)
            if any(new[-len(f):] == f for f in forbidden):
                continue
            target = max((p for p in prefixes if not p or new[-len(p):] == p),
                         key=len)
            edges.append((target, P - Q * e))
        result[state] = edges
    return result


def count_words():
    """Count by suffix, current height minus minimum, maximum minus height."""
    edges = transitions()
    counts = {((), 0, 0): 1}
    totals = [1]
    for _ in range(LIMIT):
        following = defaultdict(int)
        for (suffix, a, b), count in counts.items():
            for target, delta in edges[suffix]:
                x, y = max(0, a + delta), max(0, b - delta)
                if x + y <= 4 * Q + LIMIT:
                    following[target, x, y] += count
        counts = following
        totals.append(sum(counts.values()))
    return totals


def check_counts(A):
    assert A[19] == 31683 and A[19]**2 < 3**19
    assert max(A[:54]) == 5657013510 and 3 * max(A[:54]) < 2**36
    assert A[54] == 7985697721
    assert all(10**12 * A[j]**2 < 1048**2 * 3**j for j in range(54, 73))
    assert 3 * 305 * 1048 < 10**6
    assert all(2**j * A[j] < 23 * 3**j for j in range(69))
    assert A[69] == 1385437447698 and 2**69 * A[69] < 3**69
    assert 23 * 305 * F(3, 4)**48 < F(1, 50)
    assert 1 - F(96, 150) > F(1, 3)
    assert 1 - F(136, 150) > F(1, 50)


def check_marked_runs():
    for r in (1, 2):
        assert comb(4 + (8 * (r + 1)) // 5, r + 1) <= 21**r
    # 2^(4 + 8(r+1)/5) < 21^r at r=3 and at every subsequent r.
    assert 2**(20 + 8 * 4) < 21**15 and 2**8 < 21**5
    assert 23 * 21 < 215 * F(3, 2)**2
    t = F(1, 32000)
    assert (F(3, 2) * (1 + 215 * t))**148 < t * F(81, 50)**148
    assert 23 * 305 * F(81, 50)**136 < F(74, 75) * 3**68


def check_common_drops():
    """The two 13-operation drops and their respective 8-operation suffixes."""
    for word in ('11010', '11100'):
        for bits, length in ((word, 8), ('110' + word, 13)):
            U, V, C = 1, 1, 0
            for j, bit in enumerate(bits):
                if bit == '1':
                    V, C = 3 * V, 3 * C + U
                U *= 2
                if j + 1 < len(bits):
                    assert V > U
            assert (U - V) * MINIMUM > C
            assert len(bits) + bits.count('1') == length
    # The anchor precision is independent of the precision for the six drops.
    a, b = log_interval(2)
    c, d = log_interval(3)
    assert ANCHOR_P < ANCHOR_Q * (c / b - 1)
    assert ANCHOR_Q * (d / a - 1) < ANCHOR_P + 1
    assert gcd(ANCHOR_P, ANCHOR_Q) == 1 and ANCHOR_Q > 1800
    assert WIDTH == 2 * ANCHOR_Q + 2**20
    assert 1800 * (1 + F(ANCHOR_Q, 2 * MINIMUM)) < 2**20
    assert 41**28 < 2 * 40**28
    assert 9**100 < 2**317
    assert 3 * F(9, 2) * MINIMUM + 1 < 16 * MINIMUM
    # At R <= 4.5 a marked run of r vertices has at most 10^r digit lists.
    for r in (1, 2):
        assert comb(int(F(217, 100) + F(8, 5) * (r + 1)), r + 1) <= 10**r
    assert F(217, 100) + F(8, 5) * 4 < 9 and 2**9 < 10**3 and 2**8 < 10**5


def check_example(x, word, starts, end):
    """Check both overlapping first drops, with positions counted in bits."""
    path = [x]
    for bit in word:
        assert x % 2 == int(bit)
        x = (3 * x + 1) // 2 if x % 2 else x // 2
        path.append(x)
    assert x == end
    for j in starts:
        assert end < path[j] < min(path[j + 1:-1])
    return path


def check_common_bound(patterns, R, width, block, growth, prefactor, spacing,
                       run_cost, denominator, bits, cutoff, t, rate):
    """Verify one row of the common-destination bound, including all short k."""
    data = anchored(patterns, block, width)
    A = [number(data, j) for j in range(block + 1)]
    assert 3 * (R - 1) * 4115 < 2 * spacing**2
    assert A[block] < growth**block
    assert all(n < prefactor * growth**j for j, n in enumerate(A))
    b = denominator
    assert cutoff <= min(block, b - 1)
    for j in range(1, cutoff):
        assert (b * A[j] < (b - 1 - j) * 2**bits
                or (b * spacing * A[j])**2 < (b - 1 - j)**2 * 3**j)
    assert 10 * prefactor < run_cost * growth**2 and prefactor > growth
    assert (growth * (1 + run_cost * t))**(b - 2) < t * rate**(b - 2)
    assert rate**2 < 3
    assert (b * prefactor * spacing * rate**cutoff)**2 < (b - 2)**2 * 3**cutoff
    name = {COMMON: 'Common landing', SHARED_8: 'Shared 3 at length 8',
            SHARED_13: 'Shared 3 within length 13'}[patterns]
    print(f'{name} at R={R}: count > s/{b} for s >= 2^{bits}.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    check_parameters()
    check_drops()
    totals = count_words()
    check_counts(totals)
    check_marked_runs()
    print('Word counts:', {j: totals[j] for j in (19, 53, 54, 69, 72)})
    print('All checks passed for the bound B > s/150.')
    check_common_drops()
    assert check_example(379, '11011010', (0, 3), 361)[3] == 427
    assert check_example(475, '11011100', (0, 3), 452)[3] == 535
    for x, w, starts, end in ((427, '11010', (0, 3), 361),
                               (23, '11100', (0, 1), 20),
                               (731, '11011100', (0, 4), 695)):
        path = check_example(x, w, starts, end)
        assert all((path[j] - end) % 3 == 0 for j in starts)
    check_common_bound(COMMON, 4, WIDTH, 1024, F(67, 40), 53, 137, 190,
                       700, 208, 620, F(1, 130000), F(1707, 1000))
    check_common_bound(COMMON, F(41, 10), WIDTH_41, 1800,
                       F(1689, 1000), 71, 139, 250,
                       900, 296, 896, F(1, 220000), F(17143, 10000))
    check_common_bound(SHARED_8, 4, WIDTH, 512, F(1638, 1000), 30, 137, 112,
                       375, 115, 350, F(1, 42000), F(169, 100))
    check_common_bound(SHARED_8, F(41, 10), WIDTH_41, 768, F(165, 100), 32, 139, 118,
                       425, 138, 420, F(1, 50000), F(1697, 1000))
    check_common_bound(SHARED_8, F(9, 2), WIDTH_45, 1800, F(1713, 1000), 65, 147, 222,
                       2400, 595, 1800, F(1, 530000), F(17232, 10000))
    check_common_bound(SHARED_13, 4, WIDTH, 1800, F(169, 100), 79, 137, 277,
                       950, 304, 920, F(1, 260000), F(17143, 10000))
    check_common_bound(SHARED_13, F(41, 10), WIDTH_41, 1800, F(1709, 1000), 60, 139, 206,
                       1750, 507, 1700, F(1, 360000), F(17226, 10000))
