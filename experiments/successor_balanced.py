"""Exact finite certificate for Successor-balanced.md, Python 3.10+."""
from math import gcd, isqrt, prod


def bad_primes():
    N = 1 << 19
    sieve = bytearray([1])*N
    sieve[:2] = bytes(2)
    for p in range(2,isqrt(N)+1):
        if sieve[p]:
            sieve[p*p::p] = bytes((N-1-p*p)//p+1)
    assert 99**25*2**(19*6)>(100*19)**25
    return [p for i,p in enumerate((k for k,f in enumerate(sieve) if f),1)
            if i**25<=p**19]


def compose(word):
    A=C=0
    for a in word:
        C=3*C+(1<<A)
        A+=a
    return A,C


def test(m=379,h=2,q=7588):
    assert 20*m<=q<=21*m
    T=3**q
    p=T.bit_length()
    assert 2*T**4<1<<(4*p) and (1<<(3*p))<2*T**3
    D=(1<<p)-T

    def A(i):
        return (3**i).bit_length()-1

    initial=[A(i+1)-A(i) for i in range(2*m)]
    suffix=[A(i+1)-A(i) for i in range(q-h,q-1)]+[p-A(q-1)]
    front=back=m
    for a,b in zip(initial[:h],reversed(suffix)):
        z=3*front+1
        assert z&-z==2**a
        front=z>>a
        back,r=divmod((back<<b)-1,3)
        assert r==0 and back>m and front>m and gcd(back*front,6)==1

    def base(K):
        r=q-h-K-2*m
        b=A(q-h)-A(K)-3*m-r
        assert 0<b<r
        w=initial[:K]+[1,2]*m+[1]*(r-b)+[2]*b+suffix
        exp,C=compose(w)
        assert exp==p and len(w)==q
        return w,C

    K,H=h,2*m
    assert base(K)[1]<m*D<base(H)[1]
    while K+1<H:
        i=(K+H)//2
        if base(i)[1]<=m*D:
            K=i
        else:
            H=i
    assert initial[K]==2
    word,C=base(K)
    B=m//2
    weight=(1<<(A(K)+1))*3**(q-K-2)
    for j in range(B):
        if C+weight<=m*D:
            C+=weight
            start=K+2*j
            word[start:start+2]=2,1
        assert weight%9==0
        weight=8*(weight//9)
    for code in range(1<<min(16,m-B)):
        w=word.copy()
        for j in range(code.bit_length()):
            if code>>j&1:
                start=K+2*(B+j)
                w[start:start+2]=2,1
        exp,C=compose(w)
        if gcd(C,D)==1:
            break
    else:
        raise AssertionError("no coprime choice in sample")
    assert 0<abs(C-m*D)*9**B<14*8**B*D
    print('m, h, q, p, K, late code',m,h,q,p,K,code)
    print('D bits, certified error below 2^-k for k =',D.bit_length(),
          (D//abs(C-m*D)).bit_length()-1)
    M=prod(bad_primes())
    n=C
    top=1
    for i,a in enumerate(w):
        assert (n==C if i==0 else n>C) and gcd(n,6)==1
        g=gcd(M,n)
        bad=1
        while g>1:
            bad*=g
            g=gcd(g,n//bad)
        top=max(top,bad)
        z=3*n+D
        assert z&-z==2**a
        n=z>>a
    assert n==C and top**76<C
    print('largest small-prime part in bits',top.bit_length())
    print('all numerator rank exponents exceed 3/4')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    test()
