"""Rational checks for Drop-landing-cap.md. Python 3.10+, standard library."""
from fractions import Fraction as F
from math import gcd

S, N = 72057431991, 114208327604
B = 1 << 71
P, Q = 301994, 190537
D, T = 111202, 176251
CAP = Q + P*S - Q*N - 1
C = F("0.7218")
FLOOR = F("0.54174")
AREA = F("0.27865")
REMAINDER = 185

# (minimum number of odd starts, strict upper bound on y/B)
LANDING_LIMITS = (
    (197230, F(49, 40)),
    (196748, F(5, 4)),
    (195649, F(4, 3)),
    (194528, F(3, 2)),
    (193383, F(2)),
    (192607, F(4)),
    (192383, F(8)),
    (192294, F(16)),
)


def log_bounds(x, terms=80):
    """Bounds on ln(x) using the series for twice atanh((x-1)/(x+1))."""
    z = F(x-1, x+1)
    lo = 2*sum(z**(2*i+1)/(2*i+1) for i in range(terms))
    j = 2*terms+1
    return lo, lo + 2*z**j/(j*(1-z*z))


def check_arcs(a, b, l2):
    """Here a < log2(3) < b and l2 < ln(2)."""
    assert gcd(S, N) == 1 and 0 < N-S*b < N-S*a < F(1, S)
    assert 3*B*l2*(N-S*b)/S > FLOOR
    assert P*S-Q*N == 6706 and CAP == 197242
    assert P-Q*b > Q/(3*B*l2)
    assert S*(P-Q*b) > 6706
    assert P*D-Q*T == 1 and 0 < D < Q
    assert (D+56*Q)*(P-Q*b) > 1
    assert D+55*Q == 10590737
    assert F(D+55*Q, S) < F("0.00015")
    assert S-(CAP+1)*D == 263065*Q
    assert 1-1/(2*l2) > AREA


def check_phase(a, b, l2, u2):
    """Check the shifted grid bound and the cost for a partial grid."""
    p, q = 1054, 665
    delta = F("0.000064")
    assert gcd(p, q) == 1
    assert 0 < q*a-p and q*b-p+N-S*a < delta
    # exp(t) <= 1/(1-t) and 1-exp(-u) >= u-u^2/2 for 0 <= t,u < 1.
    t, u = delta*u2, l2/q
    assert 0 < t < 1 and 0 < u < u2/q < 1
    assert 1/((1-t)*2*q*(u-u*u/2)) < C
    assert (1-C)*(q-1) < REMAINDER


def landing_bound(r):
    """Return the strict upper bound on y/B for deficit r in the table."""
    f = F(r+1, 6706)
    loss = F(D*Q, S)*(AREA-F(2*r+3, 2*Q))
    threshold = (FLOOR-F(REMAINDER*(CAP+1), S))/C
    assert 0 < f < threshold and 0 < loss < 1-f
    return (1-f-loss)/(threshold-f)


def main():
    if not __debug__:
        raise RuntimeError("Run without -O so assertions check the bounds.")
    l2, u2 = log_bounds(2)
    l3, u3 = log_bounds(3)
    a, b = l3/u2, u3/l2
    check_arcs(a, b, l2)
    check_phase(a, b, l2, u2)
    print(f"At most {CAP:,} odd starts per landing")
    for count, limit in LANDING_LIMITS:
        r = CAP-count
        assert 0 <= r < CAP and landing_bound(r) < limit
        # The printed cutoff is the last deficit certified by this inequality.
        assert landing_bound(r+1) >= limit
        print(f"K >= {count:,} implies y < ({limit}) * 2^71")
    assert landing_bound(0) < F("1.225")
    print("All rational checks passed.")


if __name__ == "__main__":
    main()
