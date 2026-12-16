"""Prime-index links in first-drop strides. Python 3.10+, standard library."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import gcd, isqrt, lcm
from itertools import combinations


def log_interval(d):
    # log((d+1)/(d-1)), bounding omitted positive denominators by one.
    n = 112
    a = sum(F(2, (2*i+1)*d**(2*i+1)) for i in range(n))
    return a, a+F(2, d**(2*n+1))/(1-F(1, d*d))


def log_floor(B):
    u,v = log_interval(2)
    x,y = log_interval(3)
    assert int(B*u/y) == int(B*v/x)
    return int(B*u/y)


B = 10**60
A = log_floor(B)  # A/B < log2(3) < (A+1)/B


def primes(N):
    sieve = bytearray([1])*(N+1)
    sieve[0:2] = b'\0\0'
    for i in range(2, isqrt(N)+1):
        if sieve[i]:
            sieve[i*i::i] = bytes((N-i*i)//i+1)
    return [0]+[p for p in range(N+1) if sieve[p]]


def factors(n):
    for p in range(2, isqrt(n)+1):
        if n%p == 0:
            yield p
            while n%p == 0:
                n //= p
    if n > 1:
        yield n


@lru_cache(None)
def single(p):
    # Integer basis (t,h), (0,w) for 3^s = 2^k mod the small prime p.
    m = p-1
    divisors = [m//f for f in factors(m)]
    g = next(i for i in range(2,p) if all(pow(i,d,p)!=1 for d in divisors))
    step = isqrt(m)+1
    small, y = {}, 1
    for i in range(step):
        small[y] = i
        y = y*g % p
    inv = pow(y,-1,p)

    def index(x):
        z = x
        for j in range(step):
            if z in small:
                r = j*step+small[z]
                assert pow(g,r,p)==x
                return r
            z = z*inv % p
        raise AssertionError('incomplete power table')

    u,v = index(3),index(2)
    d = gcd(u,v,m)
    u,v,m = u//d,v//d,m//d
    t = gcd(v,m)
    w = m//t
    h = u*pow(v//t,-1,w)%w
    assert pow(3,t,p)==pow(2,h,p) and pow(2,w,p)==1
    return t,h,w


def intersect(left, right):
    t,h,w = left
    a,b,c = right
    T = (t//gcd(t,a))*a
    x,y = h*(T//t), b*(T//a)
    d = gcd(w,c)
    e = d//gcd(d,x-y)
    W = (w//d)*c
    H = (e*x + w*((y-x)*e//d)*pow(w//d,-1,c//d)) % W
    return T*e,H,W


def lattice(chain):
    L = (1,0,1)
    for p in chain:
        L = intersect(L,single(p))
    return L


@lru_cache(None)
def certificate(L):
    # Find two basis vectors with signed errors x,-y in (-1,1).
    # The proof needs only the assertions at the end of this function.
    t,h,w = L
    assert w>1
    a = b = t
    x = (h*B-t*A) % (w*B)
    y = w*B-x
    while x>=B or y>=B:
        assert min(x,y)>0
        if x>=y:
            r = min(x//y, (x-B)//y+1)
            x -= r*y
            a += r*b
        else:
            r = min(y//x, (y-B)//x+1)
            y -= r*x
            b += r*a
    k,l = (a*A+x)//B, (b*A-y)//B
    assert a>0 and b>0 and a%t==b%t==0
    assert (k-h*(a//t))%w==(l-h*(b//t))%w==0
    assert k*b-l*a==t*w
    assert 0 < k*B-(A+1)*a < k*B-A*a < B
    assert 0 < A*b-l*B < (A+1)*b-l*B < B
    assert k*B-(A+1)*a + A*b-l*B > B
    return a,k,b,l


def first(L):
    return certificate(L)[:2]


def check():
    P = primes(800000)
    ps = [p for p in P if 5<=p<=50000]
    assert len(ps)==5131 and len(P)>50000
    groups = Counter()
    debuts = []
    for p in ps:
        q = P[p]
        L = lattice([p,q])
        s,k = first(L)
        assert pow(2,k,p*q)==pow(3,s,p*q)
        groups[gcd(*L)] += 1
        i,j = first(single(p))[0],first(single(q))[0]
        assert s>=max(i,j)
        if s in (i,j):
            debuts.append((p,q,i,j,s))
    assert debuts == [(7,17,2,38,38), (19,67,19,30,30), (23,83,7,7,7),
                      (37,157,31,87,87), (15641,171697,6724,71742,71742)]
    assert groups[1]==1884
    print('sample',len(ps),'allow primitive hits',groups[1],'linked debuts',debuts)

    # Permute only within groups having all right endpoints > all left.
    mean = variance = F(0)
    twins = []
    groups = [ps[:2],ps[2:8]]+[ps[j:j+8] for j in range(8,len(ps),8)]
    for group in groups:
        n = len(group)
        assert max(group)<P[min(group)]
        rows,cols = Counter(),Counter()
        for p in group:
            for r in group:
                q = P[r]
                if gcd(*lattice([p,q]))==1:
                    rows[p]+=1
                    cols[r]+=1
                if first(single(p))==first(single(q)):
                    twins.append((p,r,q,n))
        T = sum(rows.values())
        Q = sum(x*x for x in rows.values())+sum(x*x for x in cols.values())
        mean += F(T,n)
        variance += F(T*n*n-n*Q+T*T,n*n*(n-1))
    assert mean==F(44395,24) and variance==F(13103911,20160)
    assert twins==[(23,23,83,6),(149,167,991,8)]
    print('grouped control mean and variance',mean,variance,'twin cells',twins)

    assert (1<<12)-3**7==23*83
    assert first(single(431))==(49,78)
    cases = [([5,11],142,226,2), ([7,17],38,61,1), ([19,67],30,48,3),
             ([23,83],7,12,1), ([37,157],87,138,3), ([11,31],990,1570,10),
             ([83,431],6257,9918,1), ([23,83,431],25913,41072,1),
             ([23,83,431,3001],51524642,81664626,2),
             ([59,277,1787,15299],80850110433,128144393216,1)]
    for chain,s,k,g in cases:
        assert all(P[p]==q for p,q in zip(chain,chain[1:]))
        L = lattice(chain)
        a,u,b,v = certificate(L)
        assert (a,u,gcd(*L))==(s,k,g)
        assert lcm(*(gcd(*lattice(pair)) for pair in combinations(chain,2)))==g
        assert all(pow(2,k,p)==pow(3,s,p) for p in chain)
        print(chain,'basis',L,'first',s,k,'gaps',a,b,a+b,'forced gcd factor',g)
    four = [23,83,431,3001]
    assert [pair for pair in combinations(four,2) if gcd(*lattice(pair))>1]==[(83,3001)]
    assert single(83)==(1,72,82) and single(3001)==(1,1353,1500)
    assert gcd(25913,41072)==gcd(80850110433,128144393216)==1
    assert gcd(51524642,81664626)==2


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
