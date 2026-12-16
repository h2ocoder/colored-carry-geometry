"""Verify the lower-edge exclusion with Python 3.9+, using only integers and rationals."""
from fractions import Fraction
from math import ceil

N = 58747876685935641174643852319853461199
S = 37065783360303743706198517700062797662


def log_bounds(j, terms=320):
    """Enclose log((j+1)/(j-1)) by truncating the series for 2 atanh(1/j)."""
    t = Fraction(1, j)
    lo = sum(2*t**i/i for i in range(1, 2*terms, 2))
    return lo, lo + 2*t**(2*terms+1)/(1-t*t)


def count_suffixes(n):
    """Count suffixes passing the odd-count test, then the charge test."""
    dp = [1]
    for r in range(1, n+1):
        nxt = [0]*(r+1)
        for q, c in enumerate(dp):
            for b in (0, 1):
                if 3**(q+b+1) > 2**r:
                    nxt[q+b] += c
        dp = nxt

    def count(r, remaining):
        # remaining = 2*3^q times the unspent part of 3/2 after r suffix bits.
        if r == n:
            return 1
        odds = count(r+1, 3*remaining)
        charge = 2 << r
        evens = count(r+1, remaining-charge) if remaining > charge else 0
        return odds+evens

    return sum(dp), count(0, 3)


def check(initial_odds=68, length=350):
    t = Fraction(2, 3)
    eps = t**2000
    assert 0 < initial_odds < length < 2000 < S < N
    lo2, hi2 = log_bounds(3)
    lo3, hi3 = log_bounds(2)
    lo, hi = N*lo2-S*hi3, N*hi2-S*lo3
    assert 0 < lo < hi < 1
    # Enclosures of E = exp(N log 2 - S log 3) - 1.
    E_lo = lo + lo**2/2
    E_hi = hi + hi**2/(2*(1-hi))
    A = initial_odds
    floor = ceil((1-eps)/E_hi)
    stop = ceil((1+t**(A-1)-2*eps)/E_hi)
    assert floor == ceil(1/E_lo)
    assert stop == ceil((1+t**(A-1))/E_lo)
    step = 1 << A
    first = (floor // step + 1)*step - 1
    assert floor <= first < floor + step
    lifts = range(first, stop, step)
    if A == 68:
        n = (stop-floor-1).bit_length()-A
        assert n == 20 and A+n <= S-4
        assert 2*6**n*t**(2000-A) < 1
        counts = count_suffixes(n)
        assert counts == (126743, 26856)
        print('suffix bits, ballot bound, charge bound', n, *counts)

    # At scale M round the available budget upward and all charges downward.
    M = 1 << 250
    assert (M << length)*eps < 1
    rate = ceil(M*E_hi)
    cost = [(M << u) // (3**u) for u in range(length)]
    multiplier = 3**A
    triples = breaches = longest = 0
    for x in lifts:
        if x%3 == 0:
            triples += 1
            continue
        cur = multiplier*((x+1) >> A) - 1
        remaining = x*rate - M + 1
        v = 0
        for j in range(A, length):
            if cur & 1:
                cur = (3*cur+1) >> 1
            else:
                remaining -= cost[j-v] << v
                if remaining < 0:
                    longest = max(longest, j+1)
                    breaches += 1
                    break
                v += 1
                cur >>= 1
        else:
            raise AssertionError(('unresolved candidate', x))
    assert triples + breaches == len(lifts)
    print('lower edge, new bound, width', floor, stop, stop-floor)
    print('lifts, multiples of 3, breaches, maximum steps',
          len(lifts), triples, breaches, longest)
    return floor, stop, len(lifts), triples, breaches, longest


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    assert check() == (115559895576511924111805073135966251221,
                       115559895576695871143445961397827517575,
                       623237, 207745, 415492, 309)
