"""Exact checks for research/Drop-rational-cycles.md. Python 3.10+, standard library."""
from collections import Counter
from fractions import Fraction as F
from math import gcd


def logarithm(x):
    """Bounds for ln(x) for rational x >= 1."""
    u = F(x - 1, x + 1)
    s = 2 * sum(u**j / j for j in range(1, 321, 2))
    return s, s + 2 * u**321 / (321 * (1 - u*u))


def minimum(n, b):
    p = n - 5*b
    assert b >= 1 and p >= 1
    U, V = 9**(5*b), 2**(16*b)
    defect = V * 8**p - U * 9**p
    assert defect == 2**(3*n + b) - 9**n > 0
    z = F(131405, 6487)
    m = (z + 5) * (V - U) * 8**p / defect - 5
    assert m - z == (z + 5)*U*(9**p - 8**p)/defect > 0
    return m


def orbit(n, b):
    """Use the actual parity rule, then check the predicted word."""
    m = minimum(n, b)
    denominator = m.denominator
    assert denominator > 1 and gcd(denominator, 6) == 1
    word = '110' * (n - 5*b) + ('110'*4 + '1100') * b
    x = m.numerator
    states = []
    for bit in word:
        assert x % 2 == int(bit) and x % 3
        states.append(x)
        x = (3*x + denominator) // 2 if x % 2 else x // 2
    assert x == min(states) == m.numerator
    assert len(set(states)) == len(states) == 3*n + b
    assert sum(u % 2 for u in states) == 2*n

    landings = Counter()
    shared = Counter()
    returns = []
    for i, start in enumerate(states):
        if start == m.numerator or start % 2 == 0:
            continue
        j = (i + 1) % len(states)
        while states[j] >= start:
            j = (j + 1) % len(states)
        landings[j] += 1
        if j == 0:
            returns.append((i, start, start * pow(denominator, -1, 3) % 3))
        if (start - states[j]) % 3 == 0:
            shared[j] += 1
    assert sum(landings.values()) == 2*n - 1
    assert len(landings) == n + b
    assert sum(shared.values()) == b - 1 and max(shared.values(), default=0) <= 1
    assert all(states[j] % 2 for j in shared)
    if (n, b) == (11, 2):
        assert m.numerator * pow(denominator, -1, 3) % 3 == 2
        assert returns == [(19, 158077245565, 2), (22, 179698575485, 1),
                           (25, 204022571645, 1), (28, 231387067325, 1),
                           (31, 262172124965, 1)]
    return m, sum(c - 1 for c in landings.values()), max(landings.values())


def check_parameters():
    a, A = logarithm(2)
    c, C = logarithm(3)
    lo, hi = 2*c/A - 3, 2*C/a - 3
    assert F(4, 25) < lo < hi < F(1, 5)
    assert F(1, 2) < a < A < 1
    assert 9**5 == 59049 and 2**16 - 9**5 == 6487
    assert 5*(9**5 - 8**5) == 131405
    assert gcd(6487, 6) == 1
    # A compressed example beyond the 2^71 minimum, including primitive counts.
    n, b = 102816109436699298128, 17471027544324073981
    assert n > 5*b and gcd(2*n, 3*n + b) == 1
    assert 0 < b - n*hi < b - n*lo < F(1, 2**72)

    # Adjacent fractions give a uniform bound below n = 10^6.
    r, s, t, u = 883627, 5200100, 32377, 190537
    assert s*t - r*u == 1 and s + u > 10**6
    assert F(r, s) < lo < hi < F(t, u) - F(1, 10**13)
    assert 5 * 2 * 10**13 < 9**16
    small = []
    for n in range(1, 20):
        for b in range(1, (n - 1)//5 + 1):
            p = n - 5*b
            defect = 2**(3*n + b) - 9**n
            if defect > 0:
                assert defect > 5 * (9**p - 8**p)
                small.append((n, b))
    assert small == [(11, 2), (16, 3), (17, 3)]


def check_lcm_bound():
    """Constants for the factorial estimate for lcm(1,...,y)."""
    for j in range(30):
        v = j - j//2 - j//3 - j//5 + j//30
        assert v in (0, 1) and (not 1 <= j < 6 or v == 1)
    a, A = logarithm(2)
    c, C = logarithm(3)
    d, D = logarithm(5)
    assert A/2 + C/3 + D/5 - (a+c+d)/30 < F(922, 1000)
    assert 5*(a+d) > 11 and 5*(A+D) < 12 and a+c > F(3, 2)
    assert F(6, 5)*F(922, 1000) + F(6*12**2, 100000) < F(113, 100)
    assert F(113, 100) < logarithm(F(31, 10))[0]


def check_integrals():
    """Interval upper and lower bounds for the two positive integrals."""
    h = 1024
    for i in range(2*h, 3*h):
        peak = (i+1-2*h)*(3*h-i)*(4*h-i)
        assert 1000*peak**2 < 11*h**3*i**3
    for i in range(3*h, 4*h):
        peak = (i+1-2*h)*(i+1-3*h)*(4*h-i)
        assert 1000*peak**2 < 4*h**3*i**3
    assert (F(3, 10)*F(6, 10)*F(16, 10))**2 / F(24, 10)**3 == F(6, 1000)
    assert F(3, 2)**10 > 48
    assert F(11, 1000)*3*F(31, 10)**3 < F(99, 100)
    assert 3600*3*F(31, 10)**3 < 2**19
    # For k = 2 floor(n/32), n < 16(k+2). The bound decreases for k >= 62500.
    k = 62500
    assert 32*(k+2)*99**k < 100**k
    assert 99*(k+3) < 100*(k+2)
    assert F(12, 5) - F(19, 16) > 1


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    check_parameters()
    check_lcm_bound()
    check_integrals()
    for n, b in ((11, 2), (17, 3), (47, 8), (94, 16), (153, 26), (306, 52)):
        m, repeats, peak = orbit(n, b)
        print(f'n={n}, b={b}, floor(m)={int(m)}, excess starts={repeats}, '
              f'maximum children={peak}, distinct matching destinations={b-1}')
        if n == 11:
            assert m == F(148402657405, 2978678759)
    print('All rational-cycle and integer-exclusion checks passed.')
