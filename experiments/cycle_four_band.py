"""Integer certificate for research/Cycle-four-band.md.

Run python3 experiments/cycle_four_band.py with assertions enabled.
The parameters are search choices; the returned inequalities are verified.
"""
from math import gcd
from functools import lru_cache
from fractions import Fraction as F
from cycle_product_band import log_bounds, continued_fraction

P = 643173071355
Q = 1 << 40


def o(n):
    """Lower possible count of odd inputs across n blocks."""
    a=n*Q//P
    assert a*(P+1)<n*Q
    return a

def L(n):
    return n + o(n)

def W(n):
    return 2**(2*n-o(n)-1)*3**(o(n)+1-n)

def RW(n):
    return 2**(39*(2*n-o(n)-1))*3**(34*(o(n)+1-n))


def root84(num,den):
    # An upper bound on the 84th root using the leading 2000 bits.
    v=num//den
    bits=v.bit_length()
    shift=max(0,(bits-2000)//84)
    v >>= 84*shift
    l,h=0,1<<25
    while h-l>1:
        m=(h+l)//2
        if m**84>v:h=m
        else:l=m
    assert h**84>v
    return h<<shift


def witness(A, B, D):
    # Find a convergent p/q with q>2D. Euclidean remainders x,y.
    x,y=A,B
    e,f=1,0
    while abs(f)<=2*D:
        # Take a batch of quotients on the leading digits.
        shift=max(0,x.bit_length()-192)
        s,t=x>>shift,y>>shift
        a,b,c,d=1,0,0,1
        while t>0:
            k=s//t
            w=a-k*c
            if abs(w)>1<<74 or abs(w*e)+abs((b-k*d)*f)>2*D:break
            s,t=t,s-k*t
            a,b,c,d=c,d,w,b-k*d
        if a==1 and not b:
            k=x//y
            x,y=y,x-k*y
            e,f=f,e-k*f
        else:
            x,y=a*x+b*y,c*x+d*y
            e,f=a*e+b*f,c*e+d*f
            assert x>=y>0
    assert abs(f)*y < B
    return abs(f), y

@lru_cache(None)
def params(n):
    # For each n find b and a uniform cap on one template/defect group.
    X= (31<<L(n))//100
    for b in range(n//2,n):
        a=n-b
        D=X>>L(b)
        if (1<<L(a))*4*D*a >= 3**o(n):continue
        works=True
        for i in [0,1]:
            for j in [0,1]:
                A=1<<(L(n)+i)
                B=3**(o(n)+j)
                q,u=witness(A,B,D)
                f=q if q*A%B==u else -q
                assert (f*A-u)%B==0 and gcd(q,(f*A-u)//B)==1
                assert q>2*D and u*2*D<B
                if 4*q*a*(1<< (L(a)+1))>=B:
                    works=False
                    break
            if not works:break
        if works:
            # The packet count telescopes. W(n) bounds W*V, W(b)*2/3
            # is a lower bound for the ideal W. RW(b) is the past factor.
            assert b>=1 and a>=1 and o(b)>=b and o(b)+1<=2*b
            assert 3*X < (1 << L(n))
            assert 3*(1<<L(n)) < 5*3**o(n)
            assert o(n)+1<=2*n and a+b==n
            num=W(n)**60*RW(b)
            den=(W(b)*2//3)**6
            return b,root84(num,den)
    raise ValueError

def test(M,n,K):
    # H uniform phase intervals, with 1.23*M/H < .31 times 2^L.
    assert 1<=n<=20000
    h=(4*M+(1<<L(n))-1)>>L(n)
    assert 1<=h<10**6 and 123*M<=31*h*(1<<L(n))
    b,grp=params(n)
    assert n+b<=20000
    z=F(5849,10000)
    if K:
        # Code a bad block by a nonzero symbol with five possible values.
        z-=F(4,K)
        exp=(5*K).bit_length()-3
        cost=(n+b)*(F(15,2<<exp)+2*exp/(K*z))
        grp<<= -(-cost.numerator//cost.denominator)
    ss=(grp*(h+n+b)*z.denominator)//z.numerator
    return ss,n,b,h


a,b=log_bounds(5,2000)
c,d=log_bounds(3,2000)

def upper(K):
    # Determinant-one neighbors yield an upper bound on m from s<=K.
    assert K.bit_length()<=700
    x,y,z,w=0,1,1,1
    while y+w<=K:
        n,m=x+z,y+w
        if n*c>m*b:z,w=n,m
        else:
            assert n*d<m*a
            x,y=n,m
    assert z*y-w*x==1 and x*d < y*a and z*c > w*b and y+w>K
    return 3*w*c//(8*(z*c-w*b))

def solve(K,st):
    M=1<<32781
    # Every successful iteration lowers the proven cap on m, or contradicts
    # the claimed lower bound on the period. Search only near the scale of M.
    for step in range(1,501):
        bits=M.bit_length()
        n=((bits-(bits.bit_length()-2)+2)*10000)//27095
        if bits>2000: ns=[n+1]
        elif bits>650: ns=range(n-1,n+2)
        else: ns=range(n-2,n+3)
        s,t,b0,h=min(test(M,r,K) for r in ns)
        if step == 1:
            assert s < 1 << 16384
            print("First period bound uses",s.bit_length(),"bits")
        if s<1<<st:
            print("K =",K,"log2 period cutoff",st,"iterations",step,
                                    "final n,b,H",t,b0,h,"final upper bound on s",s)
            return
        new=4115*s**2 if s.bit_length()>700 else upper(s)
        assert 0<new<M
        M=new
    raise AssertionError("No exclusion at this threshold")



def limiting_rates():
    """Upper endpoints for each positive term in the asymptotic rates."""
    beta0,beta1=F(P,Q),F(P+1,Q)
    alpha0,alpha1=1+beta0,1+beta1
    a0=(2*alpha1-3)/alpha0
    b0=(2-alpha0)/alpha0
    rate=(57*(a0+alpha1*b0)+(39*a0+34*alpha1*b0)/2)/84
    for k,d,r,u in [(0,0,463267,215),(6000,12,468071,213),(1000,10,486382,205)]:
        extra=0
        if k:
            extra=3*beta1/(2*alpha0)*(F(15,2<<d)+2*d/(F(5849,10000)*k-4))
        assert rate+extra<F(r,10**6)<F(100,u)


def main():
    continued_fraction()
    assert P*d < Q*a < Q*b < (P+1)*c
    assert 10000*P>5849*Q and 1000*b < 203*(1<<2000)
    assert 3**5 < 2**8
    limiting_rates()
    for i in range(1,20001):
        j=o(i)
        assert (i*Q-j*(P+1))*10**8 > P+1
        assert ((j+1)*P-i*Q)*10**8 > P
    # C constants for odd inputs at the indicated shortened times.
    for length,forms in [(2,[(0,),(1,)]),(3,[(0,1),(0,2),(1,2)])]:
        mod=3**(length-1)
        cs=[sum(2**j*3**(length-2-i) for i,j in enumerate(pos)) for pos in forms]
        differences=[(c1-c2)%mod for c1 in cs for c2 in cs if c1!=c2]
        assert len(set(differences))==length*(length-1) and 0 not in differences
    for K,st in [(0,128),(6000,150),(1000,400)]:
        solve(K,st)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    main()
