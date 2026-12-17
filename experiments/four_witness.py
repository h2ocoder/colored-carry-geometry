"""Exact certificate of a 467-bit four-state cluster. No large factorization."""
from math import isqrt


def rank_table():
    n=1<<20
    s=bytearray([1])*n
    s[:2]=bytes(2)
    for p in range(2,isqrt(n-1)+1):
        if s[p]:
            s[p*p::p]=bytes(1+(n-1-p*p)//p)
    primes=[p for p,flag in enumerate(s) if flag]
    assert all(p.bit_length()*j<=12*(p-j) for j,p in enumerate(primes,1))
    return primes


def witness():
    # Each tuple is (a,b,p,r) requesting p^r | ax+b.
    # The first three halving counts are 2,1,1 by x=41 mod 96.
    x,m=41,96
    for a,b,p,r in [(1,0,17,29),(3,1,5,49),(9,7,29,24),(27,29,11,32)]:
        d=p**r
        x+=m*((-a*x-b)*pow(a*m,-1,d)%d)
        m*=d
    return x+m


def check():
    primes=rank_table()
    z=witness()
    bits=[]
    for a in (2,1,1,None):
        assert z%6 in (1,5)
        bits.append(z.bit_length())
        c,b=z,1
        for j,p in enumerate(primes,1):
            while c%p==0:
                c//=p
                b*=j
        # R(z)=b R(c) <= 12bc/(12+floor(log2 c)).
        assert (12*b*c)**10 < z**9*(11+c.bit_length())**10
        if a:
            q=3*z+1
            assert q&-q==1<<a
            z=q>>a
    assert bits==[467,467,467,468]
    print('Four consecutive low rank exponents, bit lengths',bits)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
