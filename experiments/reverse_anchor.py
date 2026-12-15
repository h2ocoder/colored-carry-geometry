"""Check Reverse-anchor.md with Python 3.9+ and assertions enabled."""
from fractions import Fraction as F
from itertools import product
from math import gcd, prod

N = 58747876685935641174643852319853461199
S = 37065783360303743706198517700062797662


def parameters(bits):
    """Return (3^ones, 2^length, affine carry). Bits are in forward order."""
    a, b, c = 1, 1, 0
    for bit in bits:
        if bit:
            a *= 3
            c = 3*c+b
        b *= 2
    return a, b, c


def local_filter(V, U, cap):
    """Return inclusive bounds, smallest nonnegative CRT root, step and bad index mod 3.
    None means an empty interval. U starts with 11. V ends at the minimum.
    """
    assert U[:2] == (1, 1)
    low, high = 3, cap
    a, b, c = 1, 1, 0
    for bit in reversed(V):
        c = 2*c+a*bit
        b *= 2
        if bit:
            a *= 3
        if b <= a:
            return None
        low = max(low, c//(b-a)+1)
    P, B, C = 1, 1, 0
    for bit in U:
        if bit:
            C = 3*C+B
            P *= 3
        B *= 2
        if B > P:
            high = min(high, (C-1)//(B-P))
    if high < low:
        return None
    u = -C*pow(P, -1, B) % B
    v = c*pow(b, -1, a) % a
    root = u + B*((v-u)*pow(B, -1, a) % a)
    assert (b*root-c) % a == (P*root+C) % B == 0
    ancestor = (b*root-c)//a
    bad = -ancestor*pow(b*B, -1, 3) % 3
    return low, high, root, B*a, bad


def local_direct(V, U, m):
    """Independent backward and forward tests without the CRT formulas."""
    if m <= 1 or m%3 == 0:
        return False
    x = m
    for bit in reversed(V):
        if bit:
            x, rem = divmod(2*x-1, 3)
            if rem:
                return False
        else:
            x *= 2
        if x <= m or x%3 == 0:
            return False
    x = m
    for bit in U:
        if x % 2 != bit:
            return False
        x = (3*x+1)//2 if bit else x//2
        if x <= m or x%3 == 0:
            return False
    return True


def check_short():
    checked = hits = 0
    for d in range(7):
        for V in product((0, 1), repeat=d):
            for f in range(2, 6):
                for extra in product((0, 1), repeat=f-2):
                    U = (1, 1)+extra
                    spec = local_filter(V, U, 180)
                    for m in range(1, 181):
                        direct = local_direct(V, U, m)
                        if spec is None:
                            assert not direct
                        else:
                            lo, hi, root, step, bad = spec
                            t, rem = divmod(m-root, step)
                            assert direct == (lo <= m <= hi and rem == 0 and t%3 != bad)
                        checked += 1
                        hits += direct
    print('Local tests and accepted targets', checked, hits)


def logs(j, terms=160):
    """Enclose log((j+1)/(j-1)) with a geometric tail bound."""
    t = F(1, j)
    lo = sum(2*t**i/i for i in range(1, 2*terms, 2))
    return lo, lo + 2*t**(2*terms+1)/(1-t*t)


def cap_for_example():
    lo2, hi2 = logs(3)
    lo3, hi3 = logs(2)
    # Numerical inputs to inequalities (2), (5), (6) of Phase-reciprocal-budget.md.
    a, q = 79335, 125743
    assert gcd(a, q) == 1 and lo3 > 1
    assert F(a,q)-F(1,q*q) < lo2/hi3 < hi2/lo3 < F(a,q)+F(1,q*q)
    assert F(4,q) + F(2*q,3*2**40) < F(36,10**6)
    assert 2/(3*lo3) < F(607,1000)
    assert F(607,4000)+F(6,10**6) < F(15176,100000)
    assert gcd(N,S) == 1
    lower = F(8653,10**42)
    assert lower < N*lo2-S*hi3 < N*hi2-S*lo3 < F(8654,10**42)
    cap = F(15176,100000)*N/lower
    assert 2**40 < cap < 4*3**156
    return (cap.numerator-1)//cap.denominator


def inverse_mechanical(d, r):
    return tuple((j+1)*r//d-j*r//d for j in reversed(range(d)))


def check_example(d, r, H, expected):
    V = inverse_mechanical(d, r)
    assert sum(V) == r and d+291 < N and 0 < S-r < N-d
    lo, hi, root, step, bad = local_filter(V, (1, 1), H)
    assert hi == H and step == 4*3**r
    # Test all m >= 3, even if the suffix bounds change under a zero insertion.
    assert 3 <= lo <= root < step
    first = 0
    stop = (hi-root)//step+1
    invalid = drops = longest = 0
    for t in range(first, stop):
        m = root+step*t
        if t%3 == bad:
            invalid += 1
            if stop-first == 1:
                a, b, c = parameters(V)
                assert (b*m-c)%(3*a) == 0
            continue
        x = m
        for j in range(1, 292):
            x = (3*x+1)//2 if x & 1 else x//2
            if x < m:
                drops += 1
                longest = max(longest, j)
                break
        else:
            raise AssertionError(('no drop', m))
    result = stop-first, invalid, drops, longest
    print('d, r, CRT candidates, invalid lifts, drops, max drop time', d,r,*result)
    assert result == expected
    e = [i+1 for i,b in enumerate(reversed(V)) if b]
    assert len(e) == r and e[-1] == d
    periods = [2*3**(r-j) for j in range(r)]
    assert all(pow(2, p, 3**(r+1-j)) == 1 for j,p in enumerate(periods))
    room = N-S+r-d
    limits = [room//(r*p) for p in periods]
    count = prod(z+1 for z in limits)
    assert 73 == sum(z > 0 for z in limits)
    digits = 1258 if r==143 else 1256
    assert 10**(digits-1) < count < 10**digits
    extended = []
    delta = 0
    for x,p,z in zip(e, periods, limits):
        delta += p*z
        assert delta % p == 0
        extended.append(x+delta)
    assert extended[-1] <= N-S+r
    modulus = 3**(r+1)
    def address(offsets):
        return sum(3**j*pow(2,-x,modulus) for j,x in enumerate(offsets))%modulus
    u = address(e)
    assert u == address(extended) == parameters(V)[2]*pow(2,-d,modulus)%modulus
    assert (root + step*bad - u) % modulus == 0
    print('Distance-vector lower bound, digits', digits)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    check_short()
    H = cap_for_example()
    print('Integer cap', H)
    check_example(252, 156, H, (1,1,0,0))
    check_example(248, 156, H, (1,0,1,8))
    check_example(227, 143, H, (1522591,507530,1015061,291))
