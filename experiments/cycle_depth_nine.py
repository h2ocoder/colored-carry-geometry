"""Exact count, size and rational checks for research/Cycle-depth-nine.md."""
from fractions import Fraction as F

from cycle_depth_eight import count_next


def bounds(x):
    z = F(x - 1, x + 1)
    partial = 2*sum(z**(2*j + 1)/(2*j + 1) for j in range(160))
    return partial, partial + 2*z**321/(321*(1-z*z))


# The global Farey check at depth nine needs more precision than depth eight.
l2, h2 = bounds(2)
l3, h3 = bounds(3)
Q = 10**85
P = int(Q*l3/h2)
assert F(2, 3) < l2 and F(P, Q) < l3/h2 < h3/l2 < F(P+1, Q)


def duration(k):
    value = k*P//Q + 1
    assert (P+1)*k < Q*value
    return value


def upper_neighbor(limit):
    a, b, c, d = 1, 1, 2, 1
    while b + d <= limit:
        if (a+c)*Q < (b+d)*P:
            a, b = a+c, b+d
        else:
            assert (a+c)*Q > (b+d)*(P+1)
            c, d = a+c, b+d
    assert a*Q < b*P and c*Q > d*(P+1)
    assert b*c - a*d == 1 and d <= limit < b+d
    return c, d


def parent_cap(limit):
    c, d = upper_neighbor(limit)
    lo = (P-Q)*d // (Q*c - P*d)
    hi = (P+1-Q)*d // (Q*c - (P+1)*d)
    assert lo == hi
    return 1 + hi + limit


def prefix_maxima(threshold, last):
    times = [duration(i) for i in range(threshold)]
    profiles = [((0, 1), (1, 1))]
    maxima = {}
    for depth in range(2, last+1):
        extensions = []
        maxima[depth] = 0
        for profile in profiles:
            choices, crossing = count_next(profile, threshold, times)
            maxima[depth] = max(maxima[depth], crossing)
            if depth < last:
                extensions.extend(profile + (item,) for item in choices)
        profiles = extensions
    assert all(maxima[j] == 0 for j in range(2, 5))
    return tuple(maxima[j] for j in range(5, last+1))


def test_drop(limit, exponent):
    c, d = upper_neighbor(limit)
    assert (Q*c - (P+1)*d) * (1 << (exponent+1)) > Q*d
    print("y >= 2^%d, k <= %d, time <= %d" % (exponent, limit, duration(limit)))


def check():
    # Depth-eight bound from cycle_depth_eight.py.
    total = parent_cap(1523023625342009070)
    assert total == 1062696487804333056033247418015585720
    assert 3**9 * 1000 < 41 * 2**9 * 999
    for lower, upper, threshold, last, expected in [
        (71, 81, 55, 7, (19236, 2044704, 7547280)),
        (81, 104, 70, 6, (117792, 81424500)),
        (104, 152, 100, 6, (1757376, 280650407040)),
        (152, 242, 160, 6, (876759552, 66352525998409728)),
    ]:
        assert 41*(1 << upper) < 1 << (duration(threshold)-1)
        maxima = prefix_maxima(threshold, last)
        assert maxima == expected
        charge = parent_cap(threshold - 1)
        # If k_last < threshold, iterate the ordinary child-count cap.
        limit = threshold - 1
        for _ in range(9 - last):
            limit = parent_cap(limit)
        # Otherwise use the first depth h with k_h >= threshold.
        for h, prefixes in enumerate(maxima, 5):
            limit = max(limit, charge*(10-h)*(prefixes+1))
        assert 1000*limit < 3*(1 << lower)
        print("threshold", threshold, "charge", charge, "prefix bounds", maxima)
        test_drop(limit, lower)
    test_drop(total, 242)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    check()
