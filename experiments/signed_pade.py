"""Rational certificate for Signed-pade.md, using only the Python standard library."""
from fractions import Fraction as Q
from math import ceil, comb, lcm

C = Q("1.0101")
DECAY = Q("2.814")
GROWTH = Q("11.714")
MU = Q("4.18")


def log_bounds(q):
    """Bracket log(q) after dyadic range reduction by a positive power series."""
    q = Q(q)
    assert q > 0
    k = q.numerator.bit_length() - q.denominator.bit_length()
    if q < Q(2) ** k:
        k -= 1

    def reduced(x):
        t = (x-1) / (x+1)
        assert 0 <= t <= Q(1, 3)
        lo = sum(2 * t**i / i for i in range(1, 61, 2))
        return lo, lo + 2 * t**61 / (61 * (1 - t*t))

    lo, hi = reduced(q / Q(2)**k)
    a, b = reduced(Q(2))
    return lo + min(k*a, k*b), hi + max(k*a, k*b)


def psi():
    # Direct range from log lcm(1,...,d) < bit_length(lcm)*log(2).
    # Refine by raising the lcm to the 4th power to avoid rounding slack.
    ell = 1
    assert log_bounds(2)[1] < Q(693148, 10**6)
    for d in range(1, 10000):
        ell = lcm(ell, d)
        if d >= 2000:
            assert 693148 * (ell**4).bit_length() < 4 * 1010100 * d
    # Broadbent et al., Cor. 15.1, with b = log(10000).
    assert Q("0.94") / 100 < C-1 and Q("0.0000000193378") < C-1
    print("log(lcm) checked for 2000..9999, constants checked for d >= 10000")


def kernel():
    # On [0,25], [25,49], a critical point solves h(y)=0.
    # There is also a third root above 1225, exhausting this cubic.
    def h(y):
        return -y**3 + 3675*y*y - 180075*y + 1500625

    assert h(1225) > 0 > h(10000)
    for a, b in ((Q("10.63479338"), Q("10.63479339")),
                 (Q("38.92081"), Q("38.92082"))):
        assert h(a) * h(b) < 0
        assert b * max(abs(a-25), abs(b-25)) * (49-a) < Q("0.00397448") * (1225-b)**2
    # Scaling and the coefficient majorant at t=2.
    assert all(840 % r == 0 for r in (28, 30, 35, 40, 42, 70))
    assert 2*28*30*35**2*40*42 == 70**2*840**2
    assert 3675*3650*3626 == 8103*2450**2
    assert 3675 < 53*70
    print("Integral kernel < 0.00397448, residue majorant 53 * 8103^k")


def constants():
    lo2, hi2 = log_bounds(2)
    assert 4096*lo2 > 2838
    assert 2 * ceil(2843 / DECAY) + 1 >= 2000
    assert 2*C + hi2 + log_bounds(Q("0.00397448"))[1] < -DECAY
    assert C + log_bounds(Q(70*7*49, 1176))[1] < Q("4.1")
    assert 5-Q("4.1") > hi2
    assert 2*C + hi2 + log_bounds(8103)[1] < GROWTH
    assert C + log_bounds(70*53)[1] < Q("9.3")
    assert Q("9.3") + hi2 < 10
    assert GROWTH/DECAY + (10 + GROWTH * (1 + 5 / DECAY)) / 2838 < MU
    print("For n > 2^4096, positive gap > n^(-4.18), cycle minimum < n^5.18 / 3")


def longer_periods():
    lo2, hi2 = log_bounds(2)
    c, decay, growth = Q("1.00135"), Q("2.832"), Q("11.6958")
    assert 10**6 * lo2 > 693147
    assert 2 * ceil(693152 / decay) + 1 >= 488000
    assert Q("0.94")**2 < (c-1)**2 * 488000
    assert Q("0.0000000193378") < c-1
    assert 3625*3600*3576 == Q("8101.875")*2400**2
    assert 2*c + hi2 + log_bounds(Q("0.00397448"))[1] < -decay
    assert 2*c + hi2 + log_bounds(Q("8101.875"))[1] < growth
    assert c < C
    assert growth/decay + (10 + growth * (1 + 5 / decay)) / 693147 < Q("4.13")
    print("For n >= 2^1000000, positive gap > n^(-4.13), cycle minimum < n^5.13 / 3")


def small_checks():
    # Extra sanity test. Expand x^(2k+1) F(x) at zero directly, then
    # compare with the independent generalized binomial formula in y.
    for k in range(1, 13):
        c = 25 if k % 2 == 0 else 49
        def mul(a, b):
            p = [Q(0)] * (2*k+1)
            for i,r in enumerate(a):
                for j,s in enumerate(b):
                    if i+j <= 2*k:
                        p[i+j] += r*s
            return p
        p = [Q(comb(2*k+j,j), 70**(2*k+1+j)) for j in range(2*k+1)]
        for r in [28, 30, 35, 35, 40, 42]*k:
            p = mul(p, [-r,1])
        p = mul(p, [1225-c,-70,1])
        for j,v in enumerate(p):
            assert (v*70*2**k / 840**(2*k-j)).denominator == 1
        coeffs = [Q(1)]
        for j in range(1, 2*k+1):
            coeffs.append(coeffs[-1] * (k+Q(1,2)-j) / j)
        for r in [25,49]*k + [c]:
            coeffs = mul(coeffs,[1225-r,1225])
        a = coeffs[-1] / (70*1225**k)
        assert p[-1] == a and 0 < a < 53*8103**k
    print("Independent expansions agree for k = 1..12")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    psi()
    kernel()
    constants()
    longer_periods()
    small_checks()
