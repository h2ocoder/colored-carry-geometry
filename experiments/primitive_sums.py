"""Integer checks for Primitive-sums.md. No external libraries."""
from functools import lru_cache
from math import gcd


def monic_division(a, b):
    a = list(a)
    assert b[-1] == 1
    q = [0] * (len(a)-len(b)+1)
    for i in reversed(range(len(q))):
        q[i] = a.pop()
        for j,v in enumerate(b[:-1]):
            a[i+j] -= q[i]*v
    return tuple(q), tuple(a)


@lru_cache(None)
def phi(n):
    poly = (-1,) + (0,)*(n-1) + (1,)
    for k in range(1,n):
        if n%k == 0:
            poly, rem = monic_division(poly, phi(k))
            assert not any(rem)
    return poly


@lru_cache(None)
def primes(n):
    out = []
    for k in range(2,n+1):
        if n%k == 0:
            out.append(k)
            while n%k == 0:
                n //= k
    return tuple(out)


def primitive(w):
    n = len(w)
    return all(w != w[n//q:]+w[:n//q] for q in primes(n))


def integral_coordinates(w):
    n = len(w)
    D = 2**n-3**w.count("1")
    assert D>0 and "1" in w
    c = 0
    for i,b in enumerate(w):
        if b == "1":
            c = 3*c+2**i
    g = gcd(c,D)
    x,d = c//g,D//g
    v = []
    for a in w:
        v.append(x)
        assert x%2 == int(a) and gcd(x,d) == 1
        x = (3*x+d)//2 if a=="1" else x//2
    assert x == v[0]
    return d,v


def hidden(w):
    assert primitive(w)
    d,v = integral_coordinates(w)
    rem = monic_division(v,phi(len(w)))[1]
    return gcd(d,*rem)


def guaranteed(n):
    p = primes(n)
    return (len(p)==1 or (len(p)==2 and
            (p[0]*p[1]==n or (p[0]==3 and p[1]>3 and n==9*p[1]))))


def local_checks(w,d,v):
    n = len(w)
    s = [0]
    for x in v*2:
        s.append(s[-1]+x)
    for k in range(1,n):
        i = next(i for i in range(n) if w[i]!=w[(i+k)%n])
        a,b,c = [s[j+k]-s[j] for j in range(i,i+3)]
        u,t = int(w[i]),int(w[(i+k)%n])
        assert 2*(c-b)-3**t*(b-a) == (t-u)*(2*v[i]+d)
        assert gcd(d,a,b,c)==1
    for q in primes(n):
        m = n//q
        assert gcd(d,*(v[i]-v[i+m] for i in range(n-m)))==1


def necklaces(n):
    # Binary necklaces with least period n, via lexicographic extension.
    w = [0] * (n+1)
    def extend(t,p):
        if t > n:
            if p==n:
                yield ''.join(map(str,w[1:]))
            return
        w[t] = w[t-p]
        yield from extend(t+1,p)
        if w[t-p]==0:
            w[t] = 1
            yield from extend(t+1,t)
    yield from extend(1,1)


def example(n):
    a,b = primes(n)[:2]
    m = n//(a*b)
    if m==2:
        assert a==2 and b%2
        return "00"+"10"*(b-1)+"11"+"01"*(b-1)
    if m==3:
        assert n==18
        return "000010010011001001"
    assert m>=4
    for u,v in [(1,1),(1,2)]:
        # The larger prime b is at least three.
        C = 7*a*b+3*b*u+4*a*v
        if gcd(C,2**m-9) < 2**m-9:
            return ''.join(("01" if t%a<u else "10")
                           +("01" if t%b<v else "10")+"0"*(m-4)
                           for t in range(a*b))
    raise AssertionError(n)


def main():
    assert integral_coordinates("00111")== (5,[76,38,19,31,49])
    d,v = integral_coordinates("00010011101")
    assert d==19 and sum(v)==15*d
    assert sum(x*x for x in v)==11009
    assert [sum(v[i:i+2]) for i in (1,2,3)] == [42,21,27]
    d,v = integral_coordinates(example(18))
    assert (d,v[0])==(539,496)
    assert monic_division(v,phi(18))[1]==(748,374,-528,-1276,-638,330)
    assert hidden(example(18))==11
    checked = lags = 0
    for n in range(2,20):
        total = lost = 0
        for w in necklaces(n):
            if 3**w.count('1')>=2**n:
                continue
            d,v = integral_coordinates(w)
            local_checks(w,d,v)
            lost += hidden(w)>1
            total += 1
        print(n, "primitive positive necklaces",total,"primitive-mode loss",lost)
        assert (lost==0)==guaranteed(n)
        checked += total
        lags += total*(n-1)
    print(checked,"necklaces and",lags,"lags checked")
    samples = 0
    for n in range(2,161):
        if not guaranteed(n):
            w = example(n)
            assert len(w)==n and hidden(w)>1
            samples += 1
    print(samples,"exceptional lengths constructed through 160")


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    main()
