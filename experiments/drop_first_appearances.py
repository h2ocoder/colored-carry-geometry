"""Exact first members and joint switch phases. Python 3.10+, standard library."""
from collections import Counter
from fractions import Fraction
from math import isqrt


def sieve(n):
    a = bytearray(b'\1') * (n+1)
    a[:2] = b'\0\0'
    for p in range(2, isqrt(n)+1):
        if a[p]:
            a[p*p::p] = b'\0' * ((n-p*p)//p+1)
    return a


def follow(x):
    y = x
    h = 0
    while y >= x:
        if y & 1:
            y = 3*y+1
            h += 1
        y //= 2
        h += 1
    return h, y


def records():
    primes = sieve(34303)
    rows = {h: [] for h in [6,8,19,91,96,44,39,114,109,104,99]}
    pi = 0
    for x in range(2,34304):
        pi += primes[x]
        h,y = follow(x)
        if h in rows:
            rows[h].append((x,pi if primes[x] else 0,y))
    assert [v[0] for v in rows[96][:3]] == [27,19903,25243]
    assert rows[96][0]==(27,0,23) and rows[91][0]==(31,11,23)
    assert rows[96][1][1] == 0
    tests = [(3,2), (11,5), (231,76), (31,11), (27,2785), (251,54),
             (283,61), (4255,2680), (13439,2972), (6887,3291), (1819,3666)]
    for h,(A,B) in zip(rows,tests,strict=True):
        x,i,d = next(v for v in rows[h] if v[1])
        assert rows[h][0][0]==A and i==B
        if h in (44,39):
            assert d==244
        print(h, 'first', A, 'first prime index', B, 'prime', x)
    for h,r,x in zip((114,109,104,99),(3,7,2,4),(24091,27103,30491,34303)):
        assert rows[h][r-1][0]==x and rows[h][r-1][1] and rows[h][r-1][2]==20098
        assert not any(v[1] for v in rows[h][:r-1])
    print('length 96 first three starts and landings',[(x,y) for x,_,y in rows[96][:3]])


def ladder():
    xs = (24091,27103,30491,34303)
    assert [8*y-9*x for x,y in zip(xs,xs[1:])] == [5,1,5]
    assert xs[1]%128==95 and (243*xs[1]+211)//128==51455
    tail = None
    for j,(x,prefix) in enumerate(zip(xs,('1101111100','1111100','1101','1'))):
        k,s = 70-3*j,44-2*j
        y,w,t = x,'',0
        while y>=x:
            bit = y%2
            w += str(bit)
            t += bit
            y = (3*y+1)//2 if bit else y//2
            assert (3**t > 2**len(w)) == (y>=x)
            if len(w)==len(prefix):
                assert y==51455
        assert w.startswith(prefix) and len(w)==k and t==s and y==20098
        if tail is None:
            tail = w[len(prefix):]
        assert w[len(prefix):]==tail
        assert follow(x+9**j*2**k) == (s+k, y+3**44)
    assert len(tail)==60 and tail.count('1')==37
    print('two pairs and common tail verified')


def offsets(s,k):
    def generate(n,t,c):
        if t>s or t+k-n<s:
            return
        if n==k:
            yield c
        elif not n or 3**t > 1<<n:
            yield from generate(n+1,t,c)
            yield from generate(n+1,t+1,3*c+(1<<n))
    yield from generate(0,0,0)


def small():
    primes = sieve(4*2**21)
    for s in range(8,14):
        V = 3**s
        k = V.bit_length()
        U = 1 << k
        seen = set()
        bins = Counter()
        prime = four_composite = 0
        for C in offsets(s,k):
            x = (-C*pow(V,-1,U)) % U
            assert x not in seen
            seen.add(x)
            a = x
            while a<=1 or (U-V)*a<=C:
                a += U
            d = (V*a+C)//U
            assert (k+s,d)==follow(a) and (U-V)*a>C
            bins[a%5,d%5]+=1
            prime += primes[a]
            four_composite += not any(primes[a+j*U] for j in range(4))
        print('s, families, prime first, four composite, min/max cell mod 5',
              s,len(seen),prime,four_composite,min(bins.values()),max(bins.values()))
    assert (len(seen),prime,four_composite)==(8045,1175,4349)


def offset(w):
    c = 0
    for j,b in enumerate(w):
        if b=='1':
            c = 3*c+(1<<j)
    return c


def phases():
    # Actual two-switch phases, arbitrary five-bit intervening blocks.
    for middle in ('11111','01101','11011','11101'):
        z = '11101'+middle+'11101'
        s = z.count('1')
        V = 3**s
        k = V.bit_length()
        w = z+'0'*(k-len(z))
        assert len(w)==k
        U = 1<<k
        for m in (5,23,23*83):
            for f,b in ((-5,1),(0,2),(23,0)):
                def character(c):
                    return Fraction(f*((-c*pow(m*V,-1,U))%U), U)+Fraction(b*c,m)
                prev = None
                for j in range(3):
                    t = w[:5*j].count('1')
                    K = k-5*j-2
                    delta = (1<<(5*j+2))*3**(s-t-3)
                    theta = character(delta) % 1
                    if w[5*j:5*j+5]=='11101':
                        new = w[:5*j]+'11011'+w[5*j+5:]
                        assert offset(new)-offset(w)==delta
                        assert (character(offset(new))-character(offset(w)))%1==theta
                    Z = m*2**K*((theta+Fraction(1,2))%1-Fraction(1,2))
                    assert Z.denominator==1 and (3**(t+3)*Z+f)%2**K==0
                    if prev is not None:
                        assert (theta*3**(t-last)-32*prev)%1==0
                    last,prev = t,theta
    print('CRT increments and recurrences verified')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    records()
    ladder()
    small()
    phases()
