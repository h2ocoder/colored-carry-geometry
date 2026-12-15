"""Exact arithmetic certificate for Pade-height-cap.md. Standard Python 3."""
from fractions import Fraction as F
from math import ceil


def logbounds(z):
    z = F(z)
    assert z>0
    k = z.numerator.bit_length()-z.denominator.bit_length()
    if z < F(2)**k:
        k -= 1
    def small(x):
        t = (x-1)/(x+1)
        assert 0<=t<=F(1,3)
        a = sum(2*t**i/i for i in range(1,101,2))
        return a,a+2*t**101/(101*(1-t*t))
    p,r = small(F(2))
    a,b = small(z/F(2)**k)
    return a+min(k*p,k*r), b+max(k*p,k*r)


def psi():
    # For d>=20000 use Corollary 15.1 of arXiv:2002.11068.
    assert F(94,100)**2<20000*F(7,1000)**2
    assert F(193378,10**13)<F(7,1000)
    assert logbounds(2)[1]<F(693148,10**6)
    N=20000
    composite=bytearray(N)
    ds=[0]*N
    for p in range(2,N):
        if composite[p]:
            continue
        for i in range(2*p,N,p):
            composite[i]=1
        power=p
        while power<N:
            ds[power]=(p**256-1).bit_length()
            power*=p
    s=0
    for d,t in enumerate(ds):
        s+=t
        if d>=6200:
            assert 693148*s<1007000*256*d
    print('psi bound checked from 6200 to 19999 and external constants thereafter')


def integral():
    # W=P/x^34, P=(x-2)^18 (x-3)^26 (x-4)^17 (5x-12)^6 (6x^2-35x+48)^2.
    # On each [i/h,(i+1)/h], upper-bound the linear factors and the
    # quadratic by endpoint absolute values. Also include the vertex.
    h=1<<16
    def quad(i): return 6*i*i-35*i*h+48*h*h
    for i in range(2*h,4*h):
        q=max(abs(quad(i)),abs(quad(i+1)))
        if 12*i<=35*h<=12*(i+1):
            # Vertex is -73/24. Round up in units of 1/h^2.
            q=max(q,(73*h*h+23)//24)
        u=((i+1-2*h)**18*max(abs(i-3*h),abs(i+1-3*h))**26
           *(4*h-i)**17*max(abs(5*i-12*h),abs(5*i+5-12*h))**6*q*q)
        assert 10**25*u < 34*i**34*h**37
    exp=F(1007,1000)
    assert logbounds(F(34,10**25))[1]+37*exp<-F(1677,100)
    t=F(13,5)
    coef=(t+2)**18*(t+3)**26*(t+4)**17*(5*t+12)**6*(6*t**2+35*t+48)**2/t**34
    assert logbounds(coef)[1]+37*exp<139
    assert logbounds(t+3)[1]+exp<3
    assert 2-exp>logbounds(2)[1]
    assert 4096*logbounds(2)[0]>2838 and 37*ceil(F(2840,1)/F(1677,100))+1>=6200
    assert 139*(1/F(1677,100)+(1+2/F(1677,100))/2838)+F(4,2838)<F(835,100)
    print('Integral, denominator, sign-margin and coefficient constants checked')


def packing():
    a,q = 10590737,16785921
    l2,u2=logbounds(2)
    l3,u3=logbounds(3)
    from math import gcd
    assert gcd(a,q)==1 and F(a,q)-F(1,q*q)<l2/u3<u2/l3<F(a,q)+F(1,q*q)
    assert F(4,q)+F(8*q,3*2**4096)+F(q,2**4096)<F(1,10**6)
    # Optional inputs: exp(4.235*0.46057)<9 and 1/ln(4/3)<9.
    assert F(4235,1000)*F(46057,10**5)<2*l3
    assert 9*logbounds(F(4,3))[0]>1
    assert 16*3+F(4,3)<64
    assert F(40968,2**4096)<F(1,10**8)
    assert F(4*40968,3*2**4096)<F(1,10**6)
    assert (1+F(2,10**6))/(1-F(1,10**8))<1+F(5,10**6)
    assert -logbounds(1-F(1,10**8))[0]<l2/1000
    for A,H in [('9.35','3.372'),('5.235','3.697'),('5.054323765','3.724')]:
        A,H=F(A),F(H)
        M=A*4096+8
        beta=logbounds(H/3)[1]/l3
        assert beta+F(1,10**6)<1
        total=logbounds(4*M)[1]/l2+F(1,1000)+(beta+F(5,10**6))*M
        assert total<4096
        print('A =',A,'H =',H,'base-window log2 upper bound below',ceil(1000*total),'/1000')


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    psi()
    integral()
    packing()
