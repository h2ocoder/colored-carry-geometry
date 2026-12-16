"""Exact checks for the depth-ten extension. Run with Python 3."""
from fractions import Fraction as F
from cycle_depth_nine import prefix_maxima


def log_bounds(x):
    z = F(x-1, x+1)
    partial = 2*sum(z**(2*j+1)/(2*j+1) for j in range(320))
    return partial, partial + 2*z**641/(641*(1-z*z))


l2, h2 = log_bounds(2)
l3, h3 = log_bounds(3)
Q = 10**170
P = int(Q*l3/h2)
assert F(2, 3) < l2 and F(P, Q) < l3/h2 < h3/l2 < F(P+1, Q)


def neighbor(limit):
    a, b, c, d = 1, 1, 2, 1
    while b+d <= limit:
        if (a+c)*Q < (b+d)*P:
            a, b = a+c, b+d
        else:
            assert (a+c)*Q > (b+d)*(P+1)
            c, d = a+c, b+d
    assert a*Q < b*P and c*Q > d*(P+1)
    assert b*c - a*d == 1 and d <= limit < b+d
    return c, d


def parent_cap(n):
    c, d = neighbor(n)
    lo = (P-Q)*d // (Q*c - P*d)
    hi = (P+1-Q)*d // (Q*c - (P+1)*d)
    assert lo == hi
    return 1+n+hi


def duration(i):
    value = (P*i)//Q+1
    assert (P+1)*i < Q*value
    return value


def test_drop(limit, exponent):
    c, d = neighbor(limit)
    assert (Q*c-(P+1)*d) * (1 << (exponent+1)) > Q*d
    print("y >= 2^%d, k <= %d, time <= %d" % (exponent, limit, duration(limit)))


def check():
    # The depth-nine universal cap is proved by cycle_depth_nine.py.
    total = parent_cap(1062696487804333056033247418015585720)
    assert duration(total) < 1 << 242
    assert 3**5 * 1000 < 8 * 2**5 * 999
    previous = 71
    for lower, upper, threshold, last in [
        (71, 76, 50, 8),
        (76, 87, 57, 8),
        (87, 107, 70, 7),
        (107, 139, 90, 7),
        (139, 155, 100, 7),
        (155, 313, 200, 6),
        (313, 482, 320, 6),
    ]:
        assert lower == previous
        previous = upper
        assert 8*(1 << upper) <= 1 << (duration(threshold)-1)
        maxima = prefix_maxima(threshold, last)
        charge = parent_cap(threshold-1)
        limit = threshold-1
        for _ in range(10-last):
            limit = parent_cap(limit)
        for h, prefixes in enumerate(maxima, 5):
            limit = max(limit, charge*(11-h)*(prefixes+1))
        assert 1000*limit < 3*(1 << lower)
        print("threshold", threshold, "charge", charge, "prefix bounds", maxima)
        test_drop(limit, lower)
    test_drop(total, previous)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    check()
