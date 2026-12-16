"""Check Drop-overlap-avoidance.md, using only the Python 3.10+ standard library."""
from collections import Counter
from fractions import Fraction as F
from math import gcd


def logarithm(x):
    """Lower and upper rational bounds for ln(x), x >= 1."""
    z = F(x - 1, x + 1)
    lo = 2 * sum(z**j / j for j in range(1, 321, 2))
    return lo, lo + 2 * z**321 / (321 * (1 - z*z))


A, B = logarithm(2)
C, D = logarithm(3)
LO, HI = C / B, D / A
M = 1 << 71
S = 72057431991
RISE = F(58496, 100000)
LAST = F(7, 5)
# P, Q, upper bound on P-Q*alpha
CUTS = ((301994, 190537, F(94, 10**9)), (485, 306, F(1475, 10**6)),
        (65, 41, F(16538, 10**6)), (8, 5, F(75188, 10**6)))


def constants():
    assert A > F(2, 3)
    assert LO > 1 + RISE
    assert (8 * M - 1)**5 > 2**7 * (3 * M)**5
    a, b, c, d = 103768467013, 65470613321, 10439860591, 6586818670
    assert F(a, b) < LO < HI + F(1, 2*M) < F(c, d)
    assert b*c - a*d == 1 and b+d == S
    for p, q, slack in CUTS:
        assert F(p, q) > HI + F(1, 2*M)
        assert p - q*LO < slack
    # Small integer thresholds for the structural results (m >= 64 here).
    assert (3*64 + 1)**3 < 4 * (2*64)**3
    assert F(8*64-1, 3*64) > F(9*64+5, 4*64)*F(9*64+5, 8*64)
    assert F(16*64-1, 12*64) > F(9*64+5, 8*64)


def majorants():
    """Polynomial upper bounds for the depth counts."""
    result = [[F(1, S)]]
    for _, q, slack in CUTS:
        old = result[-1]
        new = [slack] + [q*x/(i+1) for i, x in enumerate(old)]
        for i, x in enumerate(old):
            new[i] += x
        result.append(new)
    return result


def check_density():
    polys = majorants()
    rows = ((5, 23220, F(5, 10**6)), (8, 30000, F(32, 10000)),
            (10, 33220, F(35, 10000)), (16, 40000, F(55, 1000)),
            (20, 43220, F(11, 100)), (25, 46439, F(16, 100)),
            (32, 50000, F(40, 100)))
    for r, log_num, target in rows:
        assert r**10000 <= 2**log_num
        upper = F(log_num, 10000)
        assert upper < 2*RISE*len(polys)
        mass = F(0)
        for depth, coefficients in enumerate(polys):
            for offset in (0, RISE, LAST):
                x = upper - 2*RISE*depth - offset
                if x >= 0:
                    mass += sum(c*x**j for j, c in enumerate(coefficients))
        assert mass < target
        print(f'R={r:2d}, upper bound {float(mass):.10f} (rounded), '
              f'certified below {target}')


def check_recursion():
    """Counts and ideal gains for the rational construction, without expansion."""
    s, n = 2, 3
    b, B = 7-4*HI, 7-4*LO
    for j in range(7):
        g, G = s*LO-n, s*HI-n
        assert 0 < g < G
        t = int(b/G)+1
        assert (t-1)*G < b < B < t*g
        if j:
            assert G < F(1, 50)
        if j == 1:
            assert (s, n, t) == (12, 19, 34)
        a, k = 4+(t-1)*s, 7+(t-1)*n
        assert 0 < k-a*HI < k-a*LO < g
        print(f'j={j}, t={t}, root odd inputs={a}, root shortened length={k}')
        s, n = 4+t*s, 7+t*n
    assert 2**1 * 8**25 < 9**25  # 2^(1/25) < 9/8


def orbit(exponents, avoid_three):
    """Check a rational example by parity iteration and every actual first drop."""
    c, u = 0, 1
    for e in exponents:
        c, u = 3*c + u, u << e
    m = F(c, u - 3**len(exponents))
    d = m.denominator
    assert m > 7 and d > 1 and gcd(d, 6) == 1
    x = m.numerator
    path = []
    for e in exponents:
        for j in range(e):
            assert x % 2 == int(j == 0)
            path.append(x)
            x = (3*x + d)//2 if x % 2 else x//2
    assert x == m.numerator == min(path)
    assert len(path) == len(set(path))
    path.append(x)
    starts = Counter()
    matching = Counter()
    for i in range(1, len(path)-1):
        if path[i] % 2:
            t = next(k for k in range(i+1, len(path)) if path[k] < path[i])
            starts[t] += 1
            if (path[i]-path[t]) % 3 == 0:
                matching[t] += 1
    assert all(count == 1 for t, count in starts.items() if path[t] % 2)
    assert (max(matching.values(), default=0) <= 1) == avoid_three
    print(f's={len(exponents)}, floor(m)={int(m)}, '
          f'landing multiplicities={dict(sorted(Counter(starts.values()).items()))}')
    return m, Counter(starts.values()), matching


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    constants()
    check_density()
    check_recursion()
    w0 = (1, 2)
    w1 = (1, 1) + w0*4 + (1, 4)
    m, counts, matches = orbit((1, 1) + w1*33 + (1, 4), True)
    assert 1827 < m < 1828 and len(matches) == 34
    assert counts == {1: 200, 5: 33, 34: 1}
    # A smaller example where the common factor 2 is avoided but 3 is shared.
    other = (1, 1) + w0*2 + (3,)
    orbit((1, 1) + other*2 + (3,), False)
