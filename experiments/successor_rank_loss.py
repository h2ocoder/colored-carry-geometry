"""Exact certificates for the two rank-product transition exponents."""
from fractions import Fraction as Q
from math import isqrt


def verify_prime_order():
    n = 2**19
    sieve = bytearray([1])*n
    sieve[:2] = bytes(2)
    for p in range(2,isqrt(n-1)+1):
        if sieve[p]:
            sieve[p*p::p] = bytes((n-1-p*p)//p+1)
    rank = {p:j for j,p in enumerate((i for i,b in enumerate(sieve) if b),1)}
    small = [(p,j) for p,j in rank.items() if j**60<=p**41]
    assert small == [(2,1),(3,2),(5,3),(11,5)]
    assert 2**3 < 3**2 and 5**3 > 11**2
    assert 5**31 < 11**21 and 3**31 > 5**21
    assert 19**2 > 6*60 and 2**6 > 3*19
    assert 5**10<11**7 and 3**10<5**7 and 10**10<29**7
    print('primes with rank^60 <= prime^41:',small)


def log_bounds(x):
    t = (x-1)/(x+1)
    assert Q(0)<t<Q(1)
    n = 120
    low = sum(2*t**(2*i+1)/(2*i+1) for i in range(n))
    return low,low+2*t**(2*n+1)/((2*n+1)*(1-t*t))


def cost(p,j):
    a,b = log_bounds(Q(p))
    c,d = log_bounds(Q(p,j))
    return a/d,b/c


def exponent(primes,floor15):
    x,y = [sum(parts) for parts in zip(*(cost(p,j) for p,j in primes))]
    assert Q(floor15,10**15)<1-1/x<=1-1/y<Q(floor15+1,10**15)
    print(f'exponent for {primes} starts 0.{floor15:015d}')


def examples():
    # x = 0 mod 2^1000, x+1 = 0 mod 3^1710.
    b,c = 2**1000,3**1710
    m = b*c
    x = m + b*(-pow(b,-1,c)%c)
    assert m<=x<x+1<=2*m and x%b==(x+1)%c==0
    # Both losses exceed (269/1000) log(2m).
    assert c>2**1710*b and b**1000>(2*m)**269
    print('adjacent starts with both relative rank exponents <0.731:',x.bit_length(),'bits')

    # x = 1 mod 24, x = 0 mod 5^1000, 3x+1 = 0 mod 11^648.
    b,c = 5**1000,11**648
    m = 24*b*c
    z = b*pow(b,-1,24)
    x = m + z + 24*b*((-1-3*z)*pow(72*b,-1,c)%c)
    y = (3*x+1)//4
    assert 1<y<x and m<=x<2*m and x%24==1
    assert 3*x+1==4*y and y%2 and x%b==y%c==0
    # Both losses exceed (161/1000) log(2m).
    assert c*3**1000>5**648*b and b**1000>3**1000000*(2*m)**161
    print('first drop with both relative rank exponents <0.839:',x.bit_length(),'bits')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    verify_prime_order()
    exponent(((2,1),(3,2)),730422710309185)
    exponent(((11,5),(5,3)),838498924969554)
    examples()
