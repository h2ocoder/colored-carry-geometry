"""Exact finite checks for n -> n+1 on M(n)(1,omega). Python 3.10+."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod

ZERO, ONE, OMEGA = (0,0), (1,0), (0,1)


def mul(z,w):
    a,b=z
    c,d=w
    return a*c-b*d,a*d+b*c-b*d


def power(x,e):
    z=ONE
    while e:
        if e%2:
            z=mul(z,x)
        x=mul(x,x)
        e//=2
    return z


def table(limit):
    P=[0]
    E=[None,ONE]+[None]*(limit-1)
    for p in range(2,limit+1):
        if E[p] is not None:
            continue
        a,b=E[len(P)]
        P.append(p)
        E[p]=ONE if p==2 else (a,b+1)
        # Mark composites whose largest prime factor is p.
        for j in range(2,limit//p+1):
            if E[j] is not None:
                E[p*j]=mul(E[p],E[j])
    return P,E


def order(base,p):
    return next(k for k in range(1,p) if pow(base,k,p)==1)


def check():
    N=100000
    P,E=table(N)
    assert len(P)-1==9592
    assert all(E[P[i]]==(E[i][0],E[i][1]+1) for i in range(2,len(P)))
    Z=[p for p in P[1:] if E[p]==ZERO]
    r,s=Z[:2]
    assert (r,s)==(P[243],P[486])==(1543,3467)
    assert E[25]==(-3,0)
    assert all(E[P[25*j]]!=ZERO and
               sum(t*t for t in E[P[25*j]])-prod(E[P[25*j]])>1
               for j in range(1,len(P)//25) if E[j]!=ZERO)
    blocked=set()
    for p in Z:
        blocked.update(range(p,N+1,p))
    assert blocked=={n for n in range(1,N+1) if E[n]==ZERO}
    assert min(blocked)==1543
    pairs=Counter((E[n]==ZERO,E[n+1]==ZERO) for n in range(1,N))
    print('zero primes through',N,len(Z),'first two',Z[:2])
    print('pair counts through',N-1,dict(sorted(pairs.items())))

    A,B=7**5*19,7**5*311
    assert all(E[p]==(1,1) for p in (3,7,19,311))
    EA,EB=(mul(power(E[7],5),E[p]) for p in (19,311))
    assert EA==EB==ONE
    assert [order(x,p) for x in (A,B) for p in (r,s)]==[1542,1733,771,3466]
    g,h=pow(A,1733,r*s),pow(B,771,r*s)
    assert g%s==h%r==1 and order(g,r)==r-1 and order(h,s)==s-1
    # The classes work for any nonzero target. Check three representatives.
    for n in (345,1245,6465):
        i=next(j for j in range(r-1) if n*pow(g,j,r)%r==1)
        k=next(j for j in range(s-1) if n*pow(h,j,s)%s==s-1)
        assert (n*pow(g,i,r*s)*pow(h,k,r*s))%r==1
        assert (n*pow(g,i,r*s)*pow(h,k,r*s))%s==s-1
        assert mul(E[n],mul(power(EA,1733*i),power(EB,771*k)))==E[n]!=ZERO
        print('zero neighbors for',n,'times A^',1733*i,'times B^',771*k)

    # Exhaust all zero/nonzero patterns of length three over the first
    # two local factors, independently checking inclusion-exclusion.
    def density(H):
        return prod(Fraction(p-len({i%p for i in H}),p) for p in (r,s))
    def force(bits):
        H=[i for i,b in enumerate(bits) if not b]
        J=[i for i,b in enumerate(bits) if b]
        return sum((-1)**sum(mask)*density(H+[i for i,b in zip(J,mask) if b])
                   for mask in product((0,1),repeat=len(J)))
    def local(p):
        return Counter(tuple((a+i)%p==0 for i in range(3)) for a in range(p))
    counts=Counter()
    for b,x in local(r).items():
        for c,y in local(s).items():
            counts[tuple(i or j for i,j in zip(b,c))]+=x*y
    assert all(Fraction(counts[b],r*s)==force(b)
               for b in product((0,1),repeat=3))
    print('local pattern formula passed for the first two zero primes')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
