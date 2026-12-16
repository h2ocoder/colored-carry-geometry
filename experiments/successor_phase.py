"""Exact phase and first-drop density certificate for 2*x -> 2*x+1.

Python 3.10+, standard library. Default 46 steps. The breadth-first count
uses no random samples. Cross-check directly on smaller parity cylinders.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache


def C(x):
    return (3*x+1)//2 if x%2 else x//2


def first(x):
    z = x
    for k in range(1,2000):
        z = C(z)
        if z<x:
            return k,z
    raise RuntimeError('sample did not drop')


@lru_cache(None)
def power(s):
    assert s>=0
    return 3**s


def step(s,t,c,e):
    f = c%2
    u,v = s+e,t+f
    b,d = max(0,s-t),max(0,u-v)
    z = power(f+d-b)*c + f*power(d) - 2*e*power(max(0,v-u))
    assert z%2==0
    return u,v,z//2


def direct(k):
    """Independent forward simulation on all 2^k residues."""
    hits = 0
    alive = Counter()
    for x in range(1<<k):
        X,Y = x,2*x+1
        s=t=0
        for i in range(1,k+1):
            s+=X%2
            t+=Y%2
            X,Y = C(X),C(Y)
            if 3**min(s,t)<1<<i:
                break
            if s==t and Y==2*X:
                hits+=1
                break
        else:
            c = 3**max(0,s-t)*Y-2*3**max(0,t-s)*X
            alive[s,t,c]+=1
    return hits,alive


def density(kmax=46):
    alive = Counter({(0,0,1):1})
    hits = 0
    for k in range(1,kmax+1):
        nxt = Counter()
        new = 0
        for (s,t,c),count in alive.items():
            for e in (0,1):
                u,v,z = step(s,t,c,e)
                if power(min(u,v))<1<<k:
                    continue
                if u==v and z==0:
                    new+=count
                else:
                    nxt[u,v,z]+=count
        hits = 2*hits+new
        alive = nxt
        if k<=16:
            assert (hits,alive)==direct(k)
        if 4<=k<=17:
            assert new==1
        if k==18:
            assert new==7
        if k in (18,32,kmax):
            print('depth, hit, unresolved, total',k,hits,sum(alive.values()),1<<k)
    # Half the mass of synchronizing cylinders succeeds. Dividing by
    # the density of odd x cancels that half for this relative density.
    lo = Fraction(hits,1<<kmax)
    hi = Fraction(hits+sum(alive.values()),1<<kmax)
    if kmax>=46:
        assert Fraction(12522,100000)<lo<=hi<Fraction(12534,100000)
    print('relative to odd x:',lo,hi)


def examples():
    for x in (11,83,7883,17407):
        k,r = first(x)
        l,s = first(2*x+1)
        print(x,k,r,2*x+1,l,s)
        assert (2*r==s)==(x!=83)
    for x in range(3,100000,2):
        a=((x+1)&(-x-1)).bit_length()-1
        w=(x+1)>>a
        if a<2 or (3**a*w-1)%4!=2:
            continue
        m=a+2
        X,Y=x,2*x+1
        for _ in range(m):
            X,Y=C(X),C(Y)
        assert x<X and Y==2*X
        j=m
        while X>2*x:
            X=C(X)
            j+=1
            if j>2000:
                raise RuntimeError('sample horizon exceeded')
        assert first(2*x+1)==(j+1,X)
        k,r=first(x)
        assert (2*r==X)==(X%2==0 and X<2*x)
        if x%32==11:
            assert (k,r)==(5,(27*x+23)//32)
    print('direct early-alignment checks through 99999 passed')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    examples()
    density()
