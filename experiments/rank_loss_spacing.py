"""Rational constants, sparse products and exact finite orbit certificates."""
from fractions import Fraction as Q
from itertools import combinations
from math import gcd, isqrt, prod
from prime_tree_geometry import P
from successor_rank_loss import log_bounds, cost


def constants():
    b,h = (v/10 for v in cost(11,5))
    a,A = log_bounds(Q(2))
    c,C = log_bounds(Q(3,2))
    assert Q('0.3041249')<b<h<Q('0.304125')
    assert (1-h)*a>C
    assert (4*b-1)/((1-b)*A)>Q('.448')
    assert (4*b-1)/(C+(1-b)*log_bounds(Q(16,3))[1])>Q('.137')
    assert (4*b-1)/((1-b)*C)>Q('.767')
    assert C/b<Q('1.333219')
    assert Q('1.0777796')<3/(4*(1-b))<3/(4*(1-h))<Q('1.0777797')
    assert 45*a+1>32 and 14*a>9 and log_bounds(Q(9))[0]>Q('2.1')
    assert all(j**10<P[j]**9 for j in range(1,2**14))
    assert 99*2**6>100*60
    print('rank constants and first 16383 prime indices passed')


def orbit(x,d):
    z=[x]
    A=[0]
    for i in range(d):
        n=3*z[-1]+1
        a=(n&-n).bit_length()-1
        A.append(A[-1]+a)
        z.append(n>>a)
    assert all(gcd(v,6)==1 for v in z)
    return z,A


def sparse():
    total=0
    for x in (5,7,11,23,83,7883,2**47-1,(2**122-1)//3):
        z,A=orbit(x,10)
        Y=[Q(v<<a,3**i) for i,(v,a) in enumerate(zip(z,A))]
        for k in (0,1,2,3):
            for middle in combinations(range(1,10),k):
                seq=(0,)+middle+(10,)
                product=x*prod(Q(3**j,2**A[j]) for j in seq)
                offsets=1
                for i,j in zip(seq,seq[1:]):
                    r=j-i
                    B=A[j]-A[i]
                    c=sum(3**(j-1-t)*2**(A[t]-A[i]) for t in range(i,j))
                    assert 0<c<=2**(B-r)*(3**r-2**r)
                    assert (z[j]<<B)==3**r*z[i]+c
                    assert Y[j]-Y[i]==Q(c<<A[i],3**j)
                    assert Q(c,2**B)<=Q(r*z[j],3*min(z[i:j+1]))
                    product*=Y[j]-Y[i]
                    offsets*=c
                assert product==Q(x*offsets,2**A[-1])<x*Q(3,2)**10
                total+=1
    print(total,'exact sparse products passed')


def trial_prime(n):
    return n>=2 and all(n%a for a in range(2,isqrt(n)+1))


def examples():
    z,A=orbit(2**47-1,3)
    assert A==[0,1,2,3] and max(z)<2**50
    print('four marked states',z)
    u=8*16012798675272758+6
    z,A=orbit(16*u+1,4)
    assert z==[16*u+1,12*u+1,9*u+1,(27*u+4)//2,(81*u+14)//4]
    assert A==[0,2,4,5,6] and min(z)==z[2]>2**60
    factors=[
        [2]*5+[5,296753,43168018319],
        [2]*3+[3,5,296753,43168018319],
        [2,3,3,5,296753,43168018319],
        [2,37,1229,19015484539501],
        [2]*3+[5,7,4409,2101280971871],
    ]
    assert all(trial_prime(p) for p in {p for f in factors for p in f})
    for n,f in zip(z,factors):
        assert prod(f)==n-1
        # A unit of order n-1 implies phi(n) >= n-1.
        w=next(w for w in range(2,500) if pow(w,n-1,n)==1 and
               all(pow(w,(n-1)//p,n)!=1 for p in set(f)))
        print('unmarked prime',n,'full-order witness',w)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    constants()
    sparse()
    examples()
