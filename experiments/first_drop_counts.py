"""Exact integer checks for First-drop-counts.md. Standard Python 3 only."""
from fractions import Fraction as Q
from math import comb

K = 22
LIMIT = 3 << K
N = 256


def log_lower(d, terms=6):
    # ln((d+1)/(d-1)) via the positive atanh expansion.
    return sum(Q(2, i*d**i) for i in range(1, 2*terms, 2))


def large_starts(k0):
    L = 3 << k0
    assert (3*L+1)**63 < (L**63 << 100)
    a = Q(29, 30)
    assert Q(4,3)**100 < Q(5,3)**63 * a**100
    # The initial odd costs <= 1/(3L), whether or not divisible by 3.
    first = Q(1, 3*L)
    boundary = Q(k0+2, 9 << (k0-1))
    finite = sum(Q(2*sum(comb(k,i) for i in range(63*k//100, k+1)), 9 << k)
                 for k in range(k0, N))
    tail = Q(10,27)*a**N/(1-a)
    total = first+boundary+finite+tail
    def up(v):
        return (v.numerator*10**9+v.denominator-1)//v.denominator
    print("K =",k0,"upper bounds in billionths for first, boundary, finite, tail, total")
    print(*map(up,(first,boundary,finite,tail,total)))
    return total


def small_starts():
    # A first strict drop x -> d has 3^s < 2^k. Test the other side
    # directly too, with no logarithms, overflow or trajectory cutoff.
    largest_steps = 0
    longest_start = 0
    checked = 0
    pairs = set()
    for x in range(2, LIMIT+1):
        y, k, s = x, 0, 0
        while y >= x:
            if y & 1:
                y = (3*y+1) >> 1
                s += 1
            else:
                y >>= 1
            k += 1
        if not (3**s < 1 << k < 6*3**s):
            raise AssertionError((x, k, s, y))
        checked += 1
        pairs.add((k,s))
        if k > largest_steps:
            largest_steps, longest_start = k, x
    assert checked == LIMIT-1
    assert all(3**s < 1 << k < 3**(s+1) for k,s in pairs)
    print("Starts 2 through", LIMIT, "checked",checked, "different (k,s) pairs",len(pairs))
    print("Maximum shortened dropping time",largest_steps,"first attained at",longest_start)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    assert large_starts(K) < Q(1097,1000) < log_lower(2)
    # Separate stronger count for shortened length uses a published check
    # below the higher floor. It is not needed for the full-length result.
    assert 3 << 60 < 28*10**18
    assert large_starts(60) < Q(23,100) < log_lower(5)
    small_starts()
