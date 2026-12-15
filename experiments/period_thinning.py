"""Exact checks for Period-thinning.md. Run beside signed_pade.py."""
from fractions import Fraction as Q
from math import gcd, comb, ceil
from bisect import bisect_left

from signed_pade import log_bounds


def exponents():
    l2,h2=log_bounds(2)
    l3,h3=log_bounds(3)
    p=Q('0.630929')
    assert p<l2/h3<h2/l3<Q(2,3)
    ent=(-p*log_bounds(p)[0]-(1-p)*log_bounds(1-p)[0])/l2
    beta=Q('.94997')
    assert ent<Q('.94996')<beta
    assert beta/(1+beta)<Q('.4872')
    kappa=Q('4.13')
    assert kappa*beta/(1+beta+kappa*beta)<Q('.668')
    print('Entropy below 0.94996, off-line exponent below 0.4872, full exponent below 0.668')
    # Extra factor y-100 for a negative logarithmic form.
    # Reuse the numerical bounds established in signed_pade.py, section 5.
    c,decay,growth=Q('1.00135'),Q('2.832'),Q('11.6958')
    assert 10**6*l2>693147
    assert 2*ceil(693159/decay)+3>=488000
    assert 2*c+h2+log_bounds(Q('0.00397448'))[1]<-decay
    assert 2*c+h2+log_bounds(Q('8101.875'))[1]<growth
    assert 3*c+log_bounds(Q(70*7*49*100,1176))[1]<11
    assert 3*c+log_bounds(70*53*3525)[1]<20
    assert h2<1
    assert growth/decay+(21+growth*(1+12/decay))/693147<kappa
    print('Two-sided gap constants checked above 2^1000000')


def budget():
    L=2**71
    K=512
    powers=[3**j for j in range(K+2)]
    tails=[[0]*(k+2) for k in range(K+1)]
    for k in range(1,K+1):
        for j in range(k,0,-1):
            tails[k][j]=tails[k][j+1]+comb(k-1,j-1)
    boxes={}
    for c in range(1,25):
        for k in range(60,K+1):
            x=c<<k
            if L<x<=1<<K:
                boxes.setdefault(x,[]).append((c,k))
    P=[L]+sorted(boxes)
    U=[0]
    for idx,x in enumerate(P[1:],1):
        opts=[]
        for c,k in boxes[x]:
            for j in range((k*63)//100-10,(k*63)//100+2):
                i=bisect_left(P,c*powers[j])
                if i<idx:
                    opts.append(U[i]+(c-c//3)*tails[k][j+1])
        U.append(min(opts))
    assert P[-1]==1<<K
    rho=Q(967,1000)
    assert 2*rho**20>1
    total=sum(u*Q(y-x,x*y) for u,x,y in zip(U[1:],P,P[1:]))
    total+=Q(U[-1],2**K)+4*rho**(K+1)/(1-rho)
    cap=Q('.08651')
    assert total/3 < cap
    print('Collective gap bound below',ceil(total*10**9/3),'/ 10^9 under the 2^71 floor')
    a,q=753110839881,1193652440098
    assert gcd(a,q)==1 and 10**12<q
    l2,h2=log_bounds(2)
    l3,h3=log_bounds(3)
    assert Q(a,q)-Q(1,q*q)<l2/h3<h2/l3<Q(a,q)+Q(1,q*q)
    R=434000
    assert Q((R-3)*(R-2),2*q)*l3>cap
    print('Fewer than',R,'distinct periods in any 10^12 consecutive lengths')
    for d in range(1,9):
        b=min(max(d*l2-j*h3,j*l3-d*h2) for j in range(d+1))
        assert b > cap/(1 if d<8 else 2)
    print('No period-length differences 1 through 7 and at most one pair at difference 8')
def scan():
    # Smoke tests for the fixed-time image bound and affine-line test.
    for k in range(1,15):
        bins=[0]*(k+1)
        for x in range(1<<k):
            y=x
            w=0
            for _ in range(k):
                b=y%2
                y=(3*y+1)//2 if b else y//2
                w+=b
            bins[w]+=1
            assert y<3**w
        assert bins==[comb(k,j) for j in range(k+1)]
    print('Dyadic images and word counts checked to length 14')
    # Exact integer order of the smallest positive logarithmic gaps
    # via comparison of rational numbers 2^n/3^s.
    def point(n):
        s=0
        while 3**(s+1)<2**n:
            s+=1
        return (n,s)
    def slope(P):
        n,s=P
        return Q(2)**n/Q(3)**s
    def shift(P,A):
        return (P[0]-A[0],P[1]-A[1])
    def det(P,A):
        return P[0]*A[1]-P[1]*A[0]
    for N in range(1,66):
        D=[]
        for q in range(1,N+1):
            _,a=point(q)
            D.extend([(q,a),(-q,-a-1)])
        d=min(D,key=slope)
        assert gcd(*d)==1 and slope(d)>1
        for h in (0,11,82,377):
            ordered=sorted([point(h+k) for k in range(1,N+1)],key=slope)
            A=ordered[0]
            off=[P for P in ordered if det(shift(P,A),d)!=0]
            for j,P in enumerate(off,start=1):
                assert slope(P)**(8*N)>=3**j
    print('Affine-line rank test checked on 260 finite arithmetic windows')


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    exponents()
    budget()
    scan()
