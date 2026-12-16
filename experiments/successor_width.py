"""Exact finite checks of the CRT construction in Successor-width.md.
The asymptotic estimates there use the Subspace Theorem.
"""
from itertools import product
from math import gcd,prod
from prime_tree_geometry import P,M,factors


def impose(x,m,y,d):
    assert gcd(m,d)==1
    return x+m*((y-x)*pow(m,-1,d)%d),m*d


def construct(widths,word=None):
    h=len(widths)-1
    odd=word is not None
    slopes=[1]
    const=[0]
    B=1
    if odd:
        assert len(word)==h
        for a in word:
            assert a>0
            slopes.append(3*slopes[-1])
            const.append(3*const[-1]+B)
            B*=2**a
        x,m=impose(1,3,(B-const[-1])*pow(slopes[-1],-1,2*B),2*B)
    else:
        slopes=[1]*(h+1)
        const=list(range(h+1))
        x,m=0,1
    rank=sorted(range(h+1),key=lambda i:-widths[i])
    assigned=P[3:4+h] if odd else P[1:h+2]
    for i,p in zip(rank,assigned):
        d=p**widths[i]
        x,m=impose(x,m,-const[i]*pow(slopes[i],-1,d),d)
    assert m==(6*B if odd else 1)*prod(p**widths[i] for i,p in zip(rank,assigned))
    start=x or m
    assert 1<=start<=m
    z=[start]
    if odd:
        assert gcd(start,6)==1
        for a in word:
            n=3*z[-1]+1
            assert n&-n==2**a
            z.append(n>>a)
    else:
        z=[start+i for i in range(h+1)]
    assert all(z[i]%p**widths[i]==0 for i,p in zip(rank,assigned))
    return z


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    for n in range(1,4097):
        assert min(i+j for i,j in M(n))==len(list(factors(n)))
    total=0
    for h in (1,2,3):
        for w in product(range(3),repeat=h+1):
            construct(w)
            total+=1
            for a in product((1,2,5,9),repeat=h):
                construct(w,a)
                total+=1
    z=construct((20,8,37,12),(50,1,81))
    print(total,'small CRT cases plus a large word with bit lengths',[v.bit_length() for v in z])
