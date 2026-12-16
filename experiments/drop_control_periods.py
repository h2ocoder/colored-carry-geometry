"""Integer checks for Drop-control-periods.md. Python 3.10+."""
from collections import defaultdict
from fractions import Fraction as Q
from math import gcd, isqrt, prod

from cycle_product_band import log_bounds


def primes(n):
    return [p for p in range(2, n+1)
            if all(p % k for k in range(2, isqrt(p)+1))]


def valuation(x, p):
    assert x
    v = 0
    while x % p == 0:
        x //= p
        v += 1
    return v


def order(p):
    return next(i for i in range(1, p)
                if (pow(3, i, p)-pow(2, i, p)) % p == 0)


def check(a, b):
    s = a+b
    N = a+2*b
    D = (1 << N)-3**s
    assert D > 0
    F, G = 3**a-2**a, 4**b-3**b
    assert D == (1 << a)*G-3**b*F
    C = D+2*3**b*F
    assert C+D == (1 << (a+1))*G and gcd(C, D) == gcd(F, G)
    d = D//gcd(C, D)
    path = [C//gcd(C, D)]
    # Traverse actual reduced numerators, preserving the common denominator.
    for bit in '1'*a+'10'*b:
        x = path[-1]
        assert x % 2 == int(bit) and gcd(x, d) == 1
        path.append((3*x+d)//2 if x % 2 else x//2)
    assert path[0] == path[-1] == min(path) and len(set(path)) == N
    assert path[0]-d >= 2*3**b and path[0] > d
    pending, groups = [], defaultdict(list)
    for j, x in enumerate(path):
        while pending and path[pending[-1]] > x:
            i = pending.pop()
            groups[j].append(path[i]-x)
        if j < N and x % 2:
            pending.append(j)
    assert pending == [0] and len(groups) == b
    assert all(len(gaps) in (1, 2) for gaps in groups.values())
    joint = [gcd(*gaps) for gaps in groups.values() if len(gaps) == 2]
    assert len(joint) == a-1
    assert all(x % 2 == 0 and x % 3 for x in joint)
    table = {}
    for p in primes(59)[2:]:
        f, g, t = (valuation(z, p) for z in (F, G, D))
        assert t >= min(f, g)
        if t > min(f, g):
            assert f == g and valuation(d, p) == t-f
            table[p] = (f, g, t, None)
            continue
        assert d % p
        m = (path[0]*pow(d, -1, p)) % p
        assert (m == 1) == (f > g)
        assert (m == p-1) == (f < g)
        shared = sum(x % p == 0 for x in joint)
        assert shared == ((a-1)//order(p) if f > g else 0)
        table[p] = (f, g, t, shared)
    return Q(C, D), table


def compressed(Y, extra=0):
    """A large control with a real error below 1/n**2, no word expansion."""
    ps = primes(Y)
    # Use h_p=ceil(Y/log_2(p)) here, defined by exact powers.
    h = {p: next(j for j in range(1, Y+1) if p**j >= 1 << Y) for p in ps}
    H = 6**extra * prod(p**h[p] for p in ps)
    f = {p: valuation(3**(p-1)-2**(p-1), p)+h[p] for p in ps if p >= 5}
    J = H*prod(p**v for p, v in f.items())
    assert all(H % (p-1) == 0 for p in ps)
    # CRT for n, with n approximately H**3.
    w = 3**(h[3]+extra)
    n = H**3 + (H//w) * (2*pow(H//w, -1, w) % w)-1
    assert n > 10 and all((n-(1 if p == 3 else -1)) % p**h[p] == 0
                          for p in ps)
    # Rational enclosures for beta and for delta=log_2((n+1)/(n-1)).
    target = 100*J*n**4
    bits = 6*target.bit_length()
    lo2, hi2 = log_bounds(3, bits)
    loA, hiA = log_bounds(5, bits)
    loT, hiT = log_bounds(n, bits)
    beta_lo, beta_hi = Q(loA, hi2), Q(hiA, lo2)
    delta_lo, delta_hi = Q(loT, hi2), Q(hiT, lo2)
    z = beta_lo
    r0, r, q0, q = 0, 1, 1, 0
    while q < target:
        digit = int(z)
        r0, r, q0, q = r, digit*r+r0, q, digit*q+q0
        z = 1/(z-digit)
    assert Q(r, q)-Q(1, q*q) < beta_lo < beta_hi < Q(r, q)+Q(1, q*q)
    grid = round(-(beta_lo*H+delta_lo)*q/J)
    t = q+(grid*pow(r, -1, q)) % q
    s = H+J*t
    b = J*round((beta_lo*s+delta_lo)/J)
    a = s-b
    assert 0 < a < s and q <= t < 2*q and s % J == H % J and b % J == 0
    Dlo, Dhi = b-s*beta_hi, b-s*beta_lo
    assert Q(1, n) < min(Dlo, delta_lo) and max(Dhi, delta_hi) < 1
    assert max(Dhi-delta_lo, delta_hi-Dlo) <= Q(3*J, q)
    # |(2/(1-2^-x))'| <= 8 n^2 for x in [1/n,1].
    # (3/4)^b < 1/n^4 by (3/4)^3 < 1/2.
    assert b > 12*n.bit_length() and a > h[2]+extra and b > h[3]+extra
    assert Q(24*n*n*J, q)+Q(4, n**3) < Q(1, n*n)
    for p in ps[2:]:
        # Direct modular calculation independent of the power-lifting proof.
        modulus = p**(f[p]+h[p]+1)
        D = (pow(2, s+b, modulus)-pow(3, s, modulus)) % modulus
        C = ((1 << 1)*pow(2, a, modulus)
             * (pow(4, b, modulus)-pow(3, b, modulus))-D) % modulus
        assert valuation(D, p) == valuation(C, p) == f[p]
        assert (C-n*D) % p**(f[p]+h[p]) == 0
        assert (pow(4, b, modulus)-pow(3, b, modulus)) % modulus == 0
    if extra:
        assert (n+1) % 2**(h[2]+extra) == (n-1) % 3**(h[3]+extra) == 0
        assert 2*3**extra < n*2**extra
        first = n
        for _ in range(extra):
            assert first % 2 and first % 3 == 1
            first = 1+4*((first-1)//3)
        x = first
        for j, bit in enumerate('10'*extra+'1'*extra):
            assert x % 2 == int(bit) and x >= n
            assert (x == n) == (j == 2*extra)
            x = (3*x+1)//2 if x % 2 else x//2
        assert x % 2 and x > n
        print(f'Integer window checked for {extra} odd steps each way.')
    print(f'Compressed control through {Y}, s has {s.bit_length()} bits, '
          f'n has {n.bit_length()} bits, |m-n| < 1/n^2.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    m, table = check(48, 68)
    assert 20 < m < 21
    assert [table[p] for p in [5, 7, 13, 17]] == [
        (1, 2, 1, 0), (1, 1, 1, 0), (1, 0, 0, 11), (1, 0, 0, 2)]
    assert check(24, 36)[1][7] == (1, 1, 2, None)
    a, b = 1728, 2436
    m, table = check(a, b)
    assert table[5] == table[7] == (1, 2, 1, 0)
    total = 0
    for a in range(1, 32):
        for b in range(1, 50):
            if (1 << (a+2*b)) > 3**(a+b):
                check(a, b)
                total += 1
    print(f'{total} small periods and 3 examples passed.')
    compressed(13)
    compressed(23)
    compressed(13, extra=47)
