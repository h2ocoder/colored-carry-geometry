"""Rational certificates for research/Cycle-rank-obstruction.md."""
from fractions import Fraction as F
from math import gcd
from cycle_product_band import log_bounds


def certify(s, n, length, threshold):
    # The common scale in log_bounds is 2**(bits-1).
    bits = 600
    scale = 1 << (bits - 1)
    a, b = log_bounds(5, bits)  # ln(3/2)
    c, h = log_bounds(3, bits)  # ln 2
    lower = (F(n-s, s)*c-b)/scale
    upper = (F(n-s, s)*h-a)/scale
    assert 0 < lower < upper
    m = 1 << 71
    g = gcd(s, n)
    if g == 1:
        d = pow(n, -1, s)
        assert s*d*upper <= F(c, scale)
        budget = F(h, scale)
    else:
        d = s // g
        budget = 2*d*(s-d)*upper
    offset = (n*d) // s
    cost = F(6*3**length*m, m+2*3**length)
    rate = 3*m*(s*lower - budget/cost)/(s*(length+1))
    assert rate > threshold
    # Certify the timing comparison from section 7 of the order note.
    w = s // g
    t = pow(n // g, -1, w)
    cap = F(1, 2*m)
    assert all(w*min(i*upper*scale/c, (s-i)*(cap-lower*scale/h)) <= 1
               for i in range(t, s, w))
    assert rate*s-g > F(s, 50)
    assert s*upper < 1
    k = (F(scale, 2*c)+F(1, w))/(1-s*upper)
    lhs = 3*lower + 3*(s*lower-budget/(6*3**length))/(8*s*(length+1))
    rhs = k + F(g, 8*s) + budget/(8*s*(length+1))
    assert lhs > 0 and rhs/lhs < 313*10**19
    print("Certified upper bound for m:", (rhs/lhs).__ceil__())
    print("s =", s, "d =", d, "n =", offset,
          "J >=", (rate*s).__ceil__(), "rate >", threshold)


if __name__ == "__main__":
    certify(72057431991, 114208327604, 25, F(203, 10000))
    certify(144114863982, 228416655208, 24, F(207, 10000))
