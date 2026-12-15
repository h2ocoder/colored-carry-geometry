"""Checks for Pooled-lifts.md. Uses only standard-library exact arithmetic."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, prod


def carry(bits):
    c = 0
    for i, a in enumerate(bits):
        c = 3**a * c + a * 2**i
    return c


def clocks(bits):
    n, s = len(bits), sum(bits)
    return 2**n - 3**s, 2**(n-s) * 3**s


def cycle_histogram(m):
    seen, hist = set(), Counter()
    for x in range(m):
        if x in seen:
            continue
        r, length = x, 0
        while r not in seen:
            seen.add(r)
            r = (3*r+1) % m
            length += 1
        assert r == x
        hist[length] += 1
    assert hist[1] == 1 and hist[2] == 0
    return hist


def test_capacity(m):
    hist = cycle_histogram(m)

    def derivative_sign(r):
        return m*r/(1-r*r) - sum(
            c*k*r**(k-1)/(1-r**k) for k, c in hist.items()
        )

    lo, hi = Fraction(1, m-1), Fraction(2, m)
    assert derivative_sign(lo) < 0 < derivative_sign(hi)
    if m == 781:
        assert hist == {1: 1, 5: 2, 35: 22}
        lo = Fraction(12820512820859, 10**16)
        hi = lo + Fraction(1, 10**16)
        assert derivative_sign(lo) < 0 < derivative_sign(hi)

        def numerator(r):
            return prod((1-r**k)**(2*c) for k, c in hist.items())

        # Enclose the minimum using monotonicity of numerator and denominator.
        lower = Fraction(999998358449, 10**12)
        upper = lower + Fraction(1, 10**12)
        assert (lower * (1-lo*lo))**m < numerator(hi)
        assert numerator(lo) < (upper * (1-hi*hi))**m
        print('m=781, exact bounds for capacity ratio:', lower, upper)


def audit(word, m, expected):
    bits = tuple(map(int, word))
    n, s = len(bits), sum(bits)
    d, w = clocks(bits)
    c = carry(bits)
    assert d > 1 and d % m == 0 and gcd(m, 6) == 1
    inverse = pow(2, -1, m)
    delta = c * pow(inverse, n, m) % m
    pool = Counter()
    overlaps = Counter()
    returns = []
    closed = bad_in = bad_out = bad_either = branching = 0
    for x in range(m):
        z = [x]
        for a in bits:
            r = z[-1]
            y = (3**a*r+a) * inverse % m
            pool[a, r, y] += 1
            z.append(y)
        assert z[-1] == (x + delta) % m
        returns.append(z[-1])
        divergence = Counter(z[:-1])
        divergence.subtract(z[1:])
        goal = Counter([x])
        goal.subtract([z[-1]])
        assert {i: c for i, c in divergence.items() if c} == {i: c for i, c in goal.items() if c}
        closed += z[-1] == x
        i_bad = len(set(z[:-1])) < n
        o_bad = len(set(z[1:])) < n
        bad_in += i_bad
        bad_out += o_bad
        bad_either += i_bad or o_bad
        branching += len(set(zip(bits, z[:-1]))) > len(set(z[:-1]))
        for i in range(n):
            for j in range(i+1, n+1):
                if (i, j) != (0, n):
                    overlaps[i, j] += z[i] == z[j]
    seen = set()
    lengths = []
    for x in range(m):
        if x in seen:
            continue
        r, length = x, 0
        while r not in seen:
            seen.add(r)
            r = returns[r]
            length += 1
        assert r == x
        lengths.append(length)
    g = gcd(m, c)
    assert lengths == [m//g]*g
    assert m == g or 5*(m-g) >= 4*m
    assert closed == (m if c % m == 0 else 0)
    assert pool == Counter({
        (a, r, (3**a*r+a)*inverse % m): count
        for a, count in enumerate((n-s, s)) for r in range(m)
    })
    for (i, j), value in overlaps.items():
        block = bits[i:j]
        u, weight = clocks(block)
        g = gcd(u, m)
        assert value == (0 if carry(block) % g else g)
        assert (2**(n-j+i) - 3**(s-sum(block))) % g == 0
        assert g < min(weight, w//weight)
    result = (closed, bad_in, bad_out, bad_either, branching)
    print(word, 'm', m, 'D', d, 'C', c, 'shift', delta, 'counts', result)
    assert result == expected
    return pool


def exceptional_seeds(bits, m):
    """Exact union over collisions in either state coordinate of a step table."""
    n = len(bits)
    assert clocks(bits)[0] % m == 0
    bad = set()
    for i in range(n):
        for j in range(i+1, n+1):
            if i == 0 and j == n:
                continue
            block = bits[i:j]
            u, _ = clocks(block)
            v = carry(block)
            g = gcd(m, u)
            if v % g:
                continue
            a = m // g
            base = (v//g)*pow(u//g, -1, a) % a
            for r in range(base, m, a):
                x = (2**i*r-carry(bits[:i])) * pow(3, -sum(bits[:i]), m) % m
                bad.add(x)
    return bad


def rational_control():
    bits = tuple(map(int, '10001011001011010110111010001100000000'))
    d, w = clocks(bits)
    m = carry(bits)
    assert len(bits) == 38 and sum(bits) == 16
    assert m == 3569283899 and d == 77*m == 274834860223
    assert w**2 <= m**3
    assert all(bits[i:] + bits[:i] != bits for i in range(1, len(bits)))
    v = 1
    states = set()
    for a in bits:
        assert v % 2 == a and v not in states
        states.add(v)
        v = (3**a*v+77*a)//2
    assert v == 1
    for modulus, expected in ((m, {1: 323}), (d, {0: 29, 1: 347})):
        shift = m * pow(2, -len(bits), modulus) % modulus
        assert modulus//gcd(modulus, shift) == modulus//m
        exceptions = exceptional_seeds(bits, modulus)
        hist = Counter()
        for x in exceptions:
            z = [x]
            for a in bits:
                z.append((3**a*z[-1]+a)*pow(2, -1, modulus) % modulus)
            assert (z[-1]-z[0]) % modulus == shift
            assert min(len(set(z[1:])), len(set(z[:-1]))) < len(bits)
            b = len(set(zip(bits, z[:-1]))) - len(set(z[:-1]))
            hist[b] += 1
        assert hist == expected
        print('Primitive rational control, modulus', modulus,
              'exceptions by branching count', dict(sorted(hist.items())))


def check_swaps():
    tested = 0
    for n in range(3, 12):
        for bits in product((0, 1), repeat=n):
            d, _ = clocks(bits)
            if d <= 1:
                continue
            for i in range(n-1):
                if bits[i:i+2] != (1, 0):
                    continue
                other = bits[:i] + (0, 1) + bits[i+2:]
                change = carry(other) - carry(bits)
                assert change == 2**i * 3**sum(bits[i+2:])
                assert gcd(change, d) == 1
                tested += 1
    print('Adjacent swaps checked:', tested)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    p = audit('10'*5, 781, (781, 26, 26, 26, 25))
    q = audit('01'+'10'*4, 781, (0, 25, 24, 28, 23))
    assert p == q
    audit('100'*4, 803, (803, 39, 39, 39, 28))
    for m in range(5, 251):
        if gcd(m, 6) == 1:
            test_capacity(m)
    test_capacity(781)
    test_capacity(803)
    rational_control()
    check_swaps()
