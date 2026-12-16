"""Matula trees, the Liu polynomial and simultaneous local freedom.
Python 3.10+, standard library. Run from the repository root.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import gcd, isqrt, prod


def primes(limit):
    s = bytearray([1])*(limit+1)
    s[:2] = bytes(2)
    for i in range(2,isqrt(limit)+1):
        if s[i]:
            s[i*i::i] = bytes(1+(limit-i*i)//i)
    return [0]+[i for i,b in enumerate(s) if b]


P = primes(390000)
index = {p:i for i,p in enumerate(P) if p}
assert P[32768]==386093


def factors(n):
    assert n>=1
    for p in P[1:]:
        if p*p>n:
            break
        while n%p==0:
            yield p
            n//=p
    if n>1:
        assert n in index
        yield n


def ranks(n):
    return tuple(index[p] for p in factors(n))


def partitions(m,start=2):
    if m==1:
        yield ()
        return
    for d in range(start,isqrt(m)+1):
        if m%d==0:
            for rest in partitions(m//d,d):
                yield (d,)+rest
    if m>=start:
        yield (m,)


def drop(n):
    m=n
    for j in range(1,1000):
        m=3*m+1 if m%2 else m//2
        if m<n:
            return m,j
    raise AssertionError('sample did not drop')


# Polynomials represented by coefficients keyed by (X power,Y power).
X,Y,ONE = {(1,0):1},{(0,1):1},{(0,0):1}


def add(a,b):
    return dict(Counter(a)+Counter(b))


def mul(a,b):
    r=Counter()
    for (i,j),u in a.items():
        for (k,l),v in b.items():
            r[i+k,j+l]+=u*v
    return dict(r)


@lru_cache(None)
def M(n):
    if n==2:
        return X
    f=ONE
    for p in factors(n):
        f=mul(f, X if p==2 else add(M(index[p]),Y))
    return f


def lattice(n):
    a,b,c = [sum(v for (i,j),v in M(n).items() if j%3==k) for k in range(3)]
    return a-c,b-c


def examples():
    rows=sorted((prod(P[i] for i in parts),parts) for parts in partitions(54))
    assert [n for n,_ in rows]==[251,299,305,309,325,345,375]
    assert [drop(n) for n,_ in rows]==[(244,44),(253,8),(229,3),(232,3),
                                      (244,3),(259,3),(317,8)]
    for n,r in rows:
        assert ranks(n)==r
        print(n,r,lattice(n),drop(n))
    assert lattice(299)==lattice(305)==(-4,-2) and M(299)!=M(305)
    assert M(345)==mul(mul(add(X,Y),add(X,add(Y,Y))),
                       add(mul(add(X,Y),add(X,Y)),Y))
    assert add(M(345),mul(Y,M(15)))==M(1245)
    for j,n in enumerate((9,23,83,431,3001)):
        assert lattice(n)==(0,j+1)
        assert lattice(15*n)==(-j-1,-2*(j+1))
        assert M(n).get((0,1),0)==j
    assert lattice(P[243])==(0,0)
    assert all(lattice(p)==(1,1) for p in (3,7,19,53,131))
    assert [7**5*p%72 for p in (19,53,131)]==[13,59,29]
    assert [drop(15*p)[1] for p in (23,83,431,3001)]==[3,3,3,8]
    assert 61**2-61*16+16**2==3001
    assert len({tuple(sorted(M(n).items())) for n in range(1,10001)})==10000
    for n in range(2,2049):
        assert M(P[n])==add(M(n),Y)


# Moves on prime multiplicities, with negative entries interpreted as removal.
Q = [P[2**i] for i in range(2,16)]
W = (2,-1,0,-6,3,0,6,-3,0,-2,1)  # (2-z)(1-z^3)^3
D = [tuple([0]*j+list(W)+[0]*(3-j)) for j in (0,2,3)]


def residue(e,m):
    return prod(pow(p,a,m) for p,a in zip(Q,e))%m


def stats(e):
    # Diagram area and moments through order 2 in each class of i mod 3.
    return (sum(a*2**i for i,a in enumerate(e,2)),
            *(sum(a*i**j for i,a in enumerate(e,2) if i%3==b)
              for b in (0,1,2) for j in range(3)))


def local(k,l):
    m=2**k*3**l
    size=2**(k-2)*3**(l-1)
    t=24*(size+2)
    ref=stats((t,)*len(Q))
    seen=set()
    for j,b,c in product(range(size),range(2),range(2)):
        e=tuple(t+(2*j+b)*u+c*v+j*w for u,v,w in zip(*D))
        assert min(e)>0 and stats(e)==ref and sum(e)%6==0
        seen.add(residue(e,m))
    assert seen=={i for i in range(m) if gcd(i,m)==1}
    print('covered',len(seen),'units mod',m)


def additive_obstruction():
    # 3*5^m+1 is 0 modulo 2^k. One extra bit determines each exponent lift.
    m=1
    for k in range(3,80):
        u=2**k
        if (3*pow(5,m,u)+1)%u:
            m+=1<<(k-3)
        assert (3*pow(5,m,u)+1)%u==0
    # Finite sanity checks for evaluation at Y=-X/2. Work over integers
    # by setting X=2T and Y=-T instead, obtaining polynomials in T.
    for n in range(1,10001):
        coeff=Counter()
        for (i,j),a in M(n).items():
            coeff[i+j]+=a*2**i*(-1)**j
        assert (not any(coeff.values()))==(n%5==0)


def check():
    additive_obstruction()
    examples()
    assert Q==[7,19,53,131,311,719,1619,3671,8161,17863,38873,84017,180503,386093]
    assert all(M(p)=={(i,0):1,(0,1):1} for i,p in enumerate(Q,2))
    assert all(not any(stats(v)) for v in D)
    assert [residue(v,72) for v in D]==[11,41,37]
    assert (11**2*37)%72==13
    for k,l in ((3,2),(5,3),(8,4)):
        local(k,l)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    check()
