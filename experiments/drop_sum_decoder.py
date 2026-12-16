"""Exact checks for Drop-sum-decoder.md. Python 3, no packages needed."""
from fractions import Fraction as Q
from math import gcd
from itertools import product


def carry(w):
    c = 0
    for j, bit in enumerate(w):
        if bit == '1':
            c = 3*c + (1 << j)
    return c


def residue(w):
    mod = 1 << len(w)
    return -carry(w) * pow(3**w.count('1'), -1, mod) % mod or mod


def multiplier(w):
    return Q(3**w.count('1'), 1 << len(w))


def slope(w):
    return 10*Q(carry(w[::-1]), 1 << len(w)) + 2*(1-multiplier(w))


def decode(L):
    """Decode on the theorem's domain. Does not certify occurrence."""
    if L <= 0 or L.denominator & (L.denominator-1):
        raise ValueError(L)
    k = L.denominator.bit_length()
    N = L.numerator
    m = 1 << k
    choices = [s for s in range(k) if 3**s < m < 6*3**s and
               (N-m+3**s) % 5 == 0]
    if len(choices) != 1:
        raise ValueError(L)
    s, = choices
    R = (N-m+3**s)//5
    w = ['0']*k
    prev = 0
    for t in range(s,0,-1):
        if R <= 0:
            raise ValueError(L)
        v = (R & -R).bit_length()-1
        if not prev < v < k:
            raise ValueError(L)
        w[k-1-v] = '1'
        R -= (3**(t-1)) << v
        prev = v
    if R:
        raise ValueError(L)
    return ''.join(w)


def path(w,x):
    """Check prescribed parities using individual ordinary operations."""
    y, total, odd, early = x, 0, 0, False
    for i,b in enumerate(w):
        assert int(b) == y % 2
        total += y
        if y % 2:
            odd += y
            y = 3*y+1
            total += y
        y //= 2
        if i+1 < len(w) and y < x:
            early = True
    assert total == 5*odd + 2*w.count('1') + 2*(x-y)
    assert (total - 7*w.count('1') - 2*(x-y)) % 10 == 0
    assert (y << len(w)) == 3**w.count('1')*x+carry(w)
    return y,total,(not early and y < x)


def construct(w):
    """Return (least positive start, stride, inclusive low, inclusive high).
    None for the high endpoint means no upper bound. Empty if lo exceeds hi
    or the congruence class misses the interval.
    """
    if not w:
        raise ValueError(w)
    lo,hi = 2,None
    C,p = 0,1
    for i,b in enumerate(w,1):
        if b == '1':
            C,p = 3*C+(1 << (i-1)),3*p
        D = (1 << i)-p
        if i == len(w):
            if D <= 0:
                hi = 0
            else:
                lo = max(lo,C//D+1)
        elif D > 0:
            hi = C//D if hi is None else min(hi,C//D)
    return residue(w),1 << len(w),lo,hi


def checks(n=14):
    tested = decoded = swaps = drops = 0
    for k in range(1,n+1):
        for bits in product('01', repeat=k):
            w = ''.join(bits)
            x,m,lo,hi = construct(w)
            s = w.count('1')
            a,f,first = path(w,x)
            b,g,second = path(w,x+m)
            assert b-a == 3**s
            assert slope(w) == Q(g-f,m)
            tested += 1
            eligible = w.endswith('0') and 3**s < m < 6*3**s
            if eligible:
                assert decode(Q(g-f,m)) == w
                decoded += 1
            for y,isdrop in [(x,first),(x+m,second)]:
                assert isdrop == (y >= lo and (hi is None or y <= hi))
                if isdrop:
                    drops += 1
                    assert eligible
                    assert not any(w[:j]==w[-j:] for j in range(1,k))
            for i in range(k-1):
                if w[i:i+2] != '01':
                    continue
                u,v = w[:i],w[i+2:]
                z = u+'10'+v
                ds = slope(z)-slope(w)
                db = Q(carry(w)-carry(z),m)
                assert ds == 5*multiplier(u)/2 and db == multiplier(v)/4
                assert ds*db == 5*multiplier(w)/6
                D = m-3**s
                if D > 1:
                    assert carry(w)%D or carry(z)%D
                swaps += 1
    print('words',tested,'count-admissible decodings',decoded,
          'actual drops among two lifts',drops,'adjacent exchanges',swaps)


def examples():
    for w in ['1100','11010','11100','1110100','1101100']:
        x = residue(w)
        d,f,ok = path(w,x)
        e,g,ok2 = path(w,x+(1 << len(w)))
        assert ok and ok2 and decode(slope(w)) == w
        print(w,'start',x,'end',d,'sum',f,'next sum',g,'slope',slope(w))
    w,z = '1110100','1101100'
    m,n = int(128*slope(w)),int(128*slope(z))
    assert (m,n,gcd(m,n)) == (4214,3494,2)
    for t in [0,1,2,10**20]:
        d,f,ok = path(w,8327+223616*t)
        e,g,ok2 = path(z,10043+269696*t)
        assert ok and ok2 and f == g == 274162+7361858*t
    print('Equal sums at full length 11 verified at t = 0, 1, 2 and 10^20')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    examples()
    checks()
