"""Exact checks for research/Cycle-prime-closure.md. Run with assertions."""
from fractions import Fraction as F
from math import gcd, isqrt, prod

from cycle_product_band import WIDTH, one_sided, number
from cycle_product_transfer import anchored
from cycle_ternary_extension import classes

PRIMES = [p for p in range(5, 500) if all(p % d for d in range(2, isqrt(p)+1))]
SCALE = 64


def ticks(x):
    """Floor of 64 times the binary logarithm of x."""
    return (x**SCALE).bit_length() - 1


def support_bound(height):
    """Upper bound on distinct primes in one odd cycle member."""
    n = 1
    for i, p in enumerate(PRIMES):
        n *= p
        if n > height:
            return i
    raise AssertionError("extend the prime table")


def cost(table, height, count):
    """Lower bound in ticks on the log product outside a prime support."""
    result = 0
    for q in range(1, 128):
        if gcd(q, 6) != 1:
            continue
        used = min(count, table[ticks(height//q)])
        count -= used
        result += ticks(q)*used
        if count == 0:
            break
    return result + 7*SCALE*count


def profile(height, count):
    """Upper bounds on counts, lower bounds on costs for three support sizes."""
    t = support_bound(height)
    upper = max(t+13, 29)
    lower = max(t+6, 22)
    assert 2 <= t < lower < upper <= len(PRIMES)
    table = [1]*(ticks(height)+1)
    for j in range(2, upper+1):
        step = ticks(PRIMES[j-1])
        for i in range(step, len(table)):
            table[i] += table[i-step]
        if j == t:
            smooth = table[-1]
        if j == lower:
            paid = cost(table, height, count)
    return smooth, paid, table[-1]


def small_periods():
    cases = dict(classes())
    labels = ('T0', 'M0', 'M1')
    paths = [anchored(cases[c], 172, WIDTH) for c in labels]
    worst = F(0)
    least = F(2)
    smallest = F(2)
    intervals = 0
    for a, b, _, hi in one_sided():
        bound = 1+int(F(3*b, 8*(a-hi*b)))
        if bound < 1 << 71:
            continue
        intervals += 1
        assert b >= 1 << 36
        k = 1
        while 2*3**k <= 3*bound:
            k += 1
        assert 4 <= k <= 172
        at, am0, am1 = [number(row, k) for row in paths]
        low = F(b*(5999-k), 6000)
        matching = min((low-at)/(2*(k-3)), (low-max(am0, am1))/(k-2))
        assert matching > 0
        count = 4147*b//10000
        smooth, paid, total = profile(4*bound, count)
        worst = max(worst, smooth/matching)
        least = min(least, F(paid, SCALE)*1000/(1585*b))
        smallest = min(smallest, F(count, total))
    assert intervals == 162
    assert 4*worst < 1 and 10*least > 11 and smallest > 1
    print("Intervals", intervals)
    print("Largest smooth/generator bound, rounded up per million",
          -(-10**6*worst//1))
    print("Least outside log cost relative to N, rounded down per million",
          10**6*least//1)
    print("Least survivor count over support bound, rounded down per million",
          10**6*smallest//1)


def large_periods():
    assert prod(PRIMES[:16]) >= 1 << 74 and PRIMES[16] >= 64
    correction = F(1)
    for p in PRIMES:
        if p >= 81:
            break
        k = next(j for j in range(1001) if p*j**4 >= 1000**4)
        correction *= F(2000, 3*(1000-k))
    assert correction < 64
    assert 3**5 < 2**8 and 5*4115 < 1 << 15
    for bits, density in [(130, 4000), (350, 100000)]:
        saving = F(3, 10)*bits - F(87, 4)
        assert saving > 17 and 1 << int(saving) > 8*density
    assert 5*(F(4147, 10000)-F(1, 4096)) > F(11, 10)*F(1585, 1000)


def main():
    # Bounds on N/s, survivor count and the first 18 turns.
    assert 3**200000 < 2**316993
    assert F(316993, 200000) + F(1, 1 << 72) < F(1585, 1000)
    assert 2-F(1585, 1000)-F(1, 6000)-F(5, 1 << 36) > F(4147, 10000)
    assert 71*(F(4147, 10000)-F(1, 1 << 36)) > 18*F(1585, 1000)+F(3, 1 << 36)
    small_periods()
    large_periods()


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    main()
