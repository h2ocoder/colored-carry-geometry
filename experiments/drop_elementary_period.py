"""Exact certificate for research/Drop-elementary-period.md, Python 3.10+."""
from fractions import Fraction as F
from math import lcm


LIMIT = 10**6
BASE = F(121, 40)
PEAK = F(4023, 10**12)
SCALE = 128 * BASE**11
COEFFICIENT = F(5**7 * 6**11 * 7**4, 3**11)


def log_interval(x):
    """Bounds for ln x from 80 terms of twice the atanh series."""
    v = F(x - 1, x + 1)
    lower = 2 * sum(v**j / j for j in range(1, 161, 2))
    return lower, lower + 2 * v**161 / (161 * (1 - v*v))


def small_lcm():
    """Round 10 log_3(p) upwards and charge it once at every prime power."""
    composite = bytearray(LIMIT + 1)
    weights = bytearray(LIMIT + 1)
    powers = [1]
    while powers[-1] < LIMIT**10:
        powers.append(3 * powers[-1])
    index = 0
    for p in range(2, LIMIT + 1):
        if composite[p]:
            continue
        if p*p <= LIMIT:
            composite[p*p::p] = bytes([1]) * (1 + (LIMIT - p*p) // p)
        target = p**10
        while powers[index] < target:
            index += 1
        assert powers[index - 1] < target <= powers[index]
        q = p
        while q <= LIMIT:
            assert weights[q] == 0
            weights[q] = index
            q *= p
    total = 0
    for y in range(1, LIMIT + 1):
        total += weights[y]
        assert total <= 10*y


def large_lcm():
    for i in range(30):
        v = i - i//2 - i//3 - i//5 + i//30
        assert v in (0, 1) and (not 1 <= i < 6 or v == 1)
    a, A = log_interval(2)
    b, B = log_interval(3)
    c, C = log_interval(5)
    assert a > F(2, 3) and a+b > F(3, 2)
    assert 13 < 6*(a+c) < 6*(A+C) < 14
    assert F(7, 15)*A + F(3, 10)*B + F(1, 6)*C < F(9213, 10000)
    assert F(6, 5)*F(9213, 10000) + F(6*14**2, LIMIT) < F(11068, 10000)
    assert F(11068, 10000) < log_interval(BASE)[0]


def derivative(x):
    """x times the logarithmic derivative of the absolute integrand factor."""
    return 7*x/(x-2) + 11*x/(x-3) + 4*x/(x-4) - 11


def integral_bounds():
    for i in (2304911, 3746838):
        lo, hi = F(i, 10**6), F(i + 1, 10**6)
        assert derivative(lo) > 0 > derivative(hi)
        upper = (hi - 2)**7 * max(abs(lo - 3), abs(hi - 3))**11
        assert upper * (4 - lo)**4 < PEAK * lo**11
    assert SCALE * PEAK < F(1, 10)
    assert (SCALE * COEFFICIENT)**50 < 10**949
    assert F(2, 3) * 200**19 < 2**145
    assert 145 * 50 < 8192
    assert 1 - F(3, 4) > F(1, 2 * 10**18)


def sample_polynomials():
    """Independent expansion checks on the two smallest odd k."""
    for k in (1, 3):
        coeffs = [1]
        for root, multiplicity in ((2, 7*k), (3, 11*k), (4, 4*k)):
            for _ in range(multiplicity):
                new = [0] * (len(coeffs) + 1)
                for j, c in enumerate(coeffs):
                    new[j] -= root*c
                    new[j + 1] += c
                coeffs = new
        d = 11*k
        L = 2**(7*k) * lcm(*range(1, d+1))
        assert 0 < -coeffs[d] < COEFFICIENT**k
        for j, c in enumerate(coeffs):
            if j != d:
                for endpoint in (2, 3, 4):
                    term = F(c * L, j - d) * F(endpoint)**(j - d)
                    assert term.denominator == 1


def scaled_log(v, bits):
    """Integer bounds on 2^bits times ln((v+1)/(v-1))."""
    x = (1 << (bits + 1)) // v
    lower = i = 0
    while True:
        term = x // (2*i + 1)
        if not term:
            return lower, lower + i + 2
        lower += term
        x //= v*v
        i += 1


def continued_fractions():
    bits = 16512
    a, b = scaled_log(2, bits)  # ln 3
    c, d = scaled_log(3, bits)  # ln 2
    x, y, z, w = a, d, b, c
    q, previous = 0, 1
    peak = count = 0
    while q <= 2**8192:
        digit = x // y
        assert digit == z // w
        x, y, z, w = w, z - digit*w, y, x - digit*y
        assert y > 0 and w > 0
        q, previous = digit*q + previous, q
        peak = max(digit, peak)
        count += 1
    assert (peak, count) == (8228, 4748)
    assert 4115 < 2**18
    print(f'Continued-fraction terms: {count}, maximum coefficient: {peak}.')


def avoidance_family():
    # p = n - 5 b < n/5 when b > n log_2(9/8).
    assert 9**25 > 2**79
    assert 2 * (400 * 128)**19 < 2**300
    assert 5*(3+300) < 12*128
    assert 129**19 < 2 * 128**19
    tested = 0
    for n in range(1, 128):
        for b in range(1, (n - 1)//5 + 1):
            p = n - 5*b
            defect = 2**(3*n + b) - 9**n
            if defect > 0:
                assert defect > 5*(9**p - 8**p)
                tested += 1
    assert tested == 231
    print(f'Admissible avoidance-family pairs below n = 128: {tested}.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    small_lcm()
    large_lcm()
    integral_bounds()
    sample_polynomials()
    continued_fractions()
    avoidance_family()
    print('All elementary separation and period-bound checks passed.')
