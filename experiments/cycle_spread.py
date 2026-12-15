"""Audit the finite constants in Cycle-spread.md. Python 3, no dependencies.

Only integer and rational comparisons are used for certification.
The two external inputs (the 2^71 cutoff and the logarithm inequality
past 2^4096) are premises of the paper argument.
"""
from fractions import Fraction as F
from math import gcd


def scaled_log(d, scale):
    """Bounds on scale * ln((d+1)/(d-1)) via the positive atanh series."""
    power, j, lower = d, 1, 0
    while power <= scale:
        lower += 2*scale // (j*power)
        j += 2
        power *= d*d
    # Rounding cost below one per term. Scaled geometric tail < 8/3.
    return lower, lower + j//2 + 4


def logs(x, terms=40):
    """Rational enclosure for ln(x) when 1 <= x <= 3."""
    assert 1 <= x <= 3
    z = (F(x)-1)/(F(x)+1)
    lo = sum(2*z**i/i for i in range(1, 2*terms, 2))
    return lo, lo + 2*z**(2*terms+1)/(1-z*z)


L2, U2 = logs(2)
L3, U3 = logs(3)
PL, PU = L2/U3, U2/L3
ETA = F(1, 2**50)
DISC = F(1, 10**6)


def check_periods():
    assert L2 > F(2, 3) and 1 < L3 < U3 < F(11, 10)
    assert PU < F(631, 1000)
    # Bracket the slope by Farey neighbours.
    a, b, c, d = 6586818670, 10439860591, 65470613321, 103768467013
    assert b*c-a*d == 1 and b+d > 2**36
    assert F(a,b) < PL < PU < F(c,d)
    assert PU / (3*L3*(PL-F(a,b))) < 2**71
    print("Minimum period from the 2^71 premise:", b+d)

    # Euclid only generates candidates. Check each determinant and
    # approximation estimate explicitly at the required precision.
    scale = 1 << (2*4096+100)
    a, b = scaled_log(3, scale)
    c, d = scaled_log(2, scale)
    lo, hi = a*scale//d, (b*scale+c-1)//c
    assert PL < F(lo,scale) < F(hi,scale) < PU
    i, j = lo, scale
    h, k, p, q = 0, 1, 1, 0
    count = peak = 0
    for t, cap, exponent in [(256, 56, 6), (4096, 3309, 12)]:
        while q <= 2**(t+1):
            z, rem = divmod(i,j)
            h, k, p, q = p, q, h+z*p, k+z*q
            i, j = j, rem
            assert abs(h*q-k*p) == 1 and q >= k
            assert q * max(abs(q*lo-p*scale), abs(q*hi-p*scale)) < scale
            count += 1
            if k:
                peak = max(peak, (q+k-1)//k)
        assert peak <= cap and 4*cap*PU/(3*L3) < 2**exponent
        print("Period through 2^%d: %d verified fractions, ratio <= %d, m < 2^%d n^2"
              % (t, count, peak, exponent))
    assert 400/L3 < 2**9

    a, q = 10590737, 16785921
    assert gcd(a, q) == 1
    assert F(a,q)-F(1,q*q) < PL < PU < F(a,q)+F(1,q*q)
    assert F(4,q)+F(2*q,3*2**71)/L3 < DISC
    assert F(72,3*2**71)/L3 < ETA
    assert 6*U3 < 8
    # Stronger height estimate at the proposed example.
    n = 58747876685935641174643852319853461199
    s = 37065783360303743706198517700062797662
    a, b = scaled_log(3, 1 << 400)
    c, d = scaled_log(2, 1 << 400)
    gap = F(n*a-s*d, 1 << 400)
    assert n > 2**125 and gap > 0 and s/(3*gap) < F(n*n,2)


# Entries are W, guaranteed high proportion, k and r.
UNIFORM = [
    ("3",     "1/125",    16,  7),
    ("3.1",   "1/250",    16,  8),
    ("3.2",   "1/1100",   16, 10),
    ("3.23",  "1/6000",   16, 12),
    ("3.238", "1/200000", 16, 17),
]
FINITE = [
    ("3",   "3/50",   7,  4),
    ("3.2", "1/20",   7,  4),
    ("4",   "1/80",   7,  6),
    ("4.3", "3/1000", 7,  8),
    ("4.4", "1/1500", 7, 10),
]
LONG = [
    ("3",    "17/200",  9,  3),
    ("4",    "1/35",    9,  5),
    ("4.5",  "1/100",   9,  6),
    ("5",    "1/400",   9,  8),
    ("5.25", "1/10000", 9, 12),
]
EXAMPLE = [
    ("3",    "9/100",   9,  3),
    ("4",    "4/125",   9,  4),
    ("5",    "1/230",   9,  7),
    ("5.35", "1/3000",  9, 10),
]


def prove(row, regime):
    W, u, k, r = row
    W, u = F(W), F(u)
    T, A, C = regime
    assert 3 <= W <= 6 and 7 <= k <= 16 and 0 < u < 1
    z = F(1,2**r)
    b0, b1 = logs(W/3)
    b0, b1 = b0/U3, b1/L3
    e = F(1,2**k) + ETA
    assert b1+e < PL and PU < F(2,3)
    c = logs(1+z)[1]/L2
    d = b1+2*e+DISC
    assert 0 < c < 1 and d < 1-u
    g = logs(4/(3+z))[0]/U2
    pair = max(0, b0-1+PL-DISC-u)
    rate = (1-u)*c + (1-c)*d + r*u - g*F(54,55)*pair
    assert 0 < rate and A*rate < 1-u
    slack = (1-u)*(T-k-1) - F(3,2)*u - rate*(A*T+C+4-k)
    assert slack > 0, (row, regime)
    return slack


def main():
    check_periods()
    early, middle, late = (36,2,6), (256,2,12), (4096,F(143,10),9)
    special = (125,2,-1)
    for title, rows, regimes in [
        ("All periods", UNIFORM, [early, middle, late]),
        ("Through 2^4096", FINITE, [early, middle]),
        ("From 2^125 through 2^4096", LONG, [(125,2,6), middle]),
        ("Specified pair", EXAMPLE, [special]),
    ]:
        print(title)
        for row in rows:
            slack = min(prove(row, regime) for regime in regimes)
            # Print a downward-rounded margin. Never use it to decide a test.
            print(" W=%-6s u>%-9s k=%2d r=%2d  slack >= %d millionths of a bit"
                  % (*row, int(slack*10**6)))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    main()
