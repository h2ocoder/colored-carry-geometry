"""Exact rational certificates for Mixed-blocks.md. Standard library only."""
from fractions import Fraction as F
from itertools import product
from math import gcd
from collections import Counter


def parameters(w):
    c=0
    for j,a in enumerate(w):
        if a:
            c=3*c+(1<<j)
    return 3**sum(w),2**len(w),c


def primitive(w):
    return all(len(w)%j or w!=w[j:]+w[:j] for j in range(1,len(w)//2+1))


def test(U,V,order,stats):
    A,B,c=parameters(U)
    a,b,d=parameters(V)
    L=A-B
    R=b-a
    W=L*d+R*c
    w=sum(([U,V][z] for z in order),())
    M,N,C=parameters(w)
    D=N-M
    if D<=0 or not primitive(w):
        return
    g=gcd(C,D)
    Q=D//g
    h=gcd(Q*W,D)
    gamma=Q*W//h
    x=C//g
    starts=[]
    YV=[]
    ratio=F(1)
    for z in order:
        starts.append(x)
        Y,t=divmod(L*x+Q*c,gamma)
        Z,t2=divmod(R*x-Q*d,gamma)
        assert not (t or t2) and min(Y,Z)>0 and R*Y-L*Z==h
        P,H,f=parameters([U,V][z])
        y,r=divmod(P*x+Q*f,H)
        assert not r and (x-y)%gamma==0
        assert H*(L*y+Q*c)==P*Y*gamma+z*h*gamma
        if z:
            assert Z>=b and Z%b==0
            YV.append(Y)
            ratio*=1+F(h,a*Y)
        else:
            assert Y%B==0
        x=y
    assert x==starts[0] and ratio==F(N,M)
    assert len(starts)==len(set(starts))
    YV.sort()
    assert all((j-i)%(L*b)==0 for i,j in zip(YV,YV[1:]))
    assert all(R*y>=L*b+h+R*j*L*b for j,y in enumerate(YV))
    # As log(N/M) > (N-M)/N, the coarse rational test is necessary.
    assert h*M>0 and h*N*(R+len(YV)-1)>D*a*L*b
    stats['tested']+=1
    if gcd(W,D)*N*(R+len(YV)-1)<=D*a*L*b:
        stats['integer_rejected']+=1
    if len(U)!=len(V):
        stats['unequal_lengths']+=1
    if gcd(W,D)>1:
        stats['shared_factor']+=1


def log_interval(j,terms=160):
    # log((j+1)/(j-1)) = 2 sum x^(2i+1)/(2i+1), x=1/j
    x=F(1,j)
    lo=sum(2*x**k/k for k in range(1,2*terms,2))
    return lo,lo+2*x**(2*terms+1)/(1-x*x)


def long_example():
    n=58747876685935641174643852319853461199
    s=37065783360303743706198517700062797662
    u=485*s-306*n
    v=665*n-1054*s
    assert u>v>0 and 1054*u+485*v==n and 665*u+306*v==s
    assert gcd(n,s)==1
    # Use only rational lower and upper enclosures for the two logarithms.
    lo2,hi2=log_interval(3)
    lo3,hi3=log_interval(2)
    lower=n*lo2-s*hi3
    upper=n*hi2-s*lo3
    assert F(8653,10**42)<lower<upper<F(8654,10**42)
    # From the true minimum, all starts with raw slope <= 2^804
    # have numerator below 2^1054 when Q=1.
    assert s < 3*lower*(1-upper)*2**250
    assert 3**1374 < 2**(804+1374) and 804+1374+1==2179<n
    A,B=3**665,2**1054
    a,b=3**306,2**485
    L,R=A-B,b-a
    assert min(L,R)>0 and lower*a*L*b>(R+n)*2**1408
    # Variable block layouts, including changes on every occurrence.
    # Each of the first K expanding starts has fewer than K preceding U's.
    K=6715125
    assert u>K and u*2**389+v*2**179 < lower*2**631
    assert F(K*L,B)+upper < 423*lo2
    # Even with all corrections, no earlier V can end above the minimum.
    assert B**23*b-A**23*a > upper*B**23*b
    assert A**24*a > B**24*b
    Cmax=2**389*(A-2**665)
    dmax=2**179*(a-2**306)
    Wmax=R*Cmax+L*dmax
    assert B**24 > (L*2**631+Cmax)*2**23625
    assert lower*a*B**24 > 2**23625*v*Wmax
    print('Distinct U layouts required if integral:', K)
    print('First 24 U layouts identical after minimum implies Q > 2^23625')
    for i,j in [(71,43),(1,1),(239,257),(5,7)]:
        U=tuple(int((i*t)%1054<665) for t in range(1054))
        V=tuple(int((j*t)%485<306) for t in range(485))
        assert parameters(U)[:2]==(A,B) and parameters(V)[:2]==(a,b)
        W=R*parameters(U)[2]+L*parameters(V)[2]
        assert gcd(W,pow(2,n,W)-pow(3,s,W))==1
        # Independent cross-check via block powers reduced modulo W.
        assert (pow(B,u,W)*pow(b,v,W)-pow(A,u,W)*pow(a,v,W))%W==(pow(2,n,W)-pow(3,s,W))%W
        print('Templates',i,j,'bits of W',W.bit_length(),'gcd 1')
    print('Counts',u,v,'period',n,'odd steps',s,'four fixed pairs also pass spacing bound Q > 2^1408')


if __name__=='__main__':
    if not __debug__: raise SystemExit('Enable assertions')
    stats=Counter()
    blocks=[w for k in range(1,6) for w in product((0,1),repeat=k)]
    for U in blocks:
        if 3**sum(U)<2**len(U):continue
        for V in blocks:
            if 3**sum(V)>2**len(V):continue
            for r in range(2,7):
                # One copy of each cyclic ordering with both kinds of block.
                for order in product((0,1),repeat=r):
                    if not all(order<order[j:]+order[:j] for j in range(1,r)):continue
                    test(U,V,order,stats)
    print(dict(stats))
    long_example()
