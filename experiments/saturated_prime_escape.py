from math import lcm, prod, log2, gcd
from fractions import Fraction

def v2(x): return (x & -x).bit_length()-1

def v3(x):
    h=0
    while x%3==0:x//=3;h+=1
    return h

def inv2(a,m):
    x=1;n=1
    while n<m:
        n=min(2*n,m);mask=(1<<n)-1
        x=(x*(2-(a&mask)*x))&mask
    assert (a*x-1)&((1<<m)-1)==0
    return x

def step(n): return (3*n+1)//2 if n&1 else n//2

def lift(primes,r,K,d):
    M=prod(primes);L=lcm(*(p-1 for p in primes)) if primes else 1
    k=L*K;b=L*d;n=r*(k+b)
    P=3**k;Q=1<<(k+b);B=P-(1<<k)
    assert P>Q and P<2*Q
    assert all(pow(2,k,p)==pow(3,k,p)==pow(2,b,p)==1 for p in primes)
    A,C,q=1,0,1
    for _ in range(r): A,C,q=P*A,P*C+B*q,Q*q
    assert q==1<<n
    modulus=2*q
    a=((q-C)*inv2(A,n+1))%modulus
    assert (A*a+C-q)%modulus==0
    # CRT imposes x=1 mod 3M, and a positive high representative.
    m=3*M;t=((1-a)*pow(modulus,-1,m))%m
    if t==0:t=m
    x=a+modulus*t
    assert x% m==1 and modulus<=x<(m+1)*modulus
    incoming=(4*x-1)//3
    assert incoming>x and incoming%2 and step(incoming)==2*x and step(2*x)==x
    X=x+1;z=x;peak_max=x;D2=0;D3=0;bits_checked=0
    for i in range(r):
        assert z%2 and v2(z+1)==k
        assert gcd(z+1,M)==1
        D2=max(D2,i*(k+b)+v2(z+1))
        D3=max(D3,v3(z+1)-i*k)
        peak=P*((z+1)>>k)-1
        assert peak>z and v2(peak)==b and gcd(peak+1,M)==1 and gcd(peak,M)==1
        D2=max(D2,i*(k+b)+k+v2(peak))
        D3=max(D3,v3(peak)-(i+1)*k)
        y=peak>>b
        assert y>z and y%2 and gcd(y,M)==1
        assert y%M==z%M==1%M and peak%M==1%M
        if n<=25000:
            a0=z
            for j in range(k+b):
                assert a0%2==int(j<k)
                assert gcd(a0+1 if j<k else a0,M)==1
                a0=step(a0);bits_checked+=1
            assert a0==y
        peak_max=max(peak_max,peak);z=y
    assert D2==n and D3==0
    assert (A*x+C)==q*z
    assert peak_max**r * (1<<(r*k)) >= x**r * 3**(r*k)
    rough=X>>k
    assert gcd(rough,3*M)==1
    assert (1<<n)*rough>X
    # Factorization-free comparison: all variable odd-prime charge
    # would exceed X^(1+1/4) for these examples.
    assert ((1<<n)*rough)**4>X**5
    exponent=(log2(peak_max)-log2(x))/log2(X)
    expected=(log2(3)-1)/(r*log2(3))
    gap=(z-x)/x
    print('S=',primes,'r=',r,'k,b=',k,b,'n=',n,'height_bits=',X.bit_length(),
          'return_gap=',round(gap,9),'excursion_exp=',round(exponent,8),
          'sharp_limit=',round(expected,8),'rough_bits=',rough.bit_length(),
          'D2,D3=',D2,D3, 'direct_bits=',bits_checked,flush=True)
    return n,bits_checked

if __name__=='__main__':
    total=count=direct=0
    for primes in ((5,),(5,7),(5,7,11,13)):
        for r in (1,2,4,8):
            for K,d in ((53,31),(665,389)):
                n,bits=lift(primes,r,K,d);count+=1;total+=n;direct+=bits
    print('arcs:',count,'compressed parity steps:',total,'direct replay:',direct)
