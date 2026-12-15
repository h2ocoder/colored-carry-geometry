from math import gcd
from fractions import Fraction as F

def order(a,m):
    assert gcd(a,m)==1
    r=a%m; h=1
    while r!=1: r=r*a%m; h+=1
    return h

def word(m,s):
    h=order(2,m)
    # k minimal with 2^(s+hk)>3^s, exact integers
    k=0
    while 1<<(s+h*k)<3**s: k+=1
    return [1+h*((i+1)*k//s-i*k//s) for i in range(s)]

def affine(w):
    C=N=0
    for e in w: C=3*C+(1<<N); N+=e
    return C,N

def orbit(x,w):
    for e in w:
        z=3*x+1
        assert z%(1<<e)==0 and z%(1<<(e+1))!=0
        x=z//(1<<e)
    return x

def check(m,s):
    w=word(m,s); C,N=affine(w); D=(1<<N)-3**s
    assert D>0 and gcd(D,m)==1 and C%m==(-D)%m
    x=F(C,D); q=x.denominator; z=x.numerator
    low=x; high=x
    for e in w:
        assert z%2==1 and (z+q)%m==0 and gcd(z,m)==1
        zz=3*z+q
        assert zz%(1<<e)==0 and zz%(1<<(e+1))!=0
        z=zz//(1<<e); low=min(low,F(z,q)); high=max(high,F(z,q))
    assert z==x.numerator and q>1
    # A positive integer prefix with identical exponents and residues.
    mod=1<<(N+1)
    r=((1<<N)-C)*pow(3**s,-1,mod)%mod
    seed=r+mod*((-1-r)*pow(mod,-1,m)%m)+m*mod
    assert seed%m==m-1 and seed%2==1
    end=orbit(seed,w)
    assert end%m==m-1
    return s,N,max(w),q.bit_length(),float(low),float(high/low)

if __name__=='__main__':
    m=5*11*31
    h=order(2,m); H=order(3*pow(2,-1,m)%m,m)
    print('modulus, two-order, ratio-order:',m,h,H)
    for j in (1,10,100): print('s,N,max e, denominator bits,min,spread:',check(m,1+j*H))
    k=0; E=0; C=0; w=[]
    for i in range(1,1001):
        while 1<<(i+h*(k+1))<3**i: k+=1
        e=i+h*k-E
        assert e in (1,1+h)
        C=3*C+(1<<E); E+=e; w.append(e)
        assert 1<<E<3**i<1<<(E+h)
    mod=1<<(E+1)
    r=((1<<E)-C)*pow(3**len(w),-1,mod)%mod
    seed=r+mod*((-1-r)*pow(mod,-1,m)%m)+m*mod
    x=seed
    for e in w:
        x=orbit(x,[e]); assert seed<x<2**(h+1)*seed and x%m==m-1
    print('1000 strictly above-start odd steps, same residue -1, total halvings:',E)
