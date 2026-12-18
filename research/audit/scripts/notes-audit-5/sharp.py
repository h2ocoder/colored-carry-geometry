# Independent check of the sharpness construction (Trace-injectivity.md section 5) following the
# note's own selection rule literally, plus the worked examples quoted in both notes/manuscript.
from math import gcd
from fractions import Fraction
import math
def T(x): return (3*x+1)//2 if x&1 else x//2
def orbit(x,n):
    v=[x]
    for _ in range(n): v.append(T(v[-1]))
    return v
def clog2(n):  # exact ceil(log2 n) for n>=1
    return (n-1).bit_length()
p=math.log(2)/math.log(3)
worst=[]
for t in range(2,401):
    q=3**t
    d=clog2(q)+4; D=2**d
    m0=(-pow(D,-1,q))%q
    if m0%2==0: m0+=q
    assert 1<=m0<2*q and m0%2==1
    if m0>=q/2: m=m0
    else:
        d+=1; D*=2
        m=(m0+q)//2
        assert Fraction(q,2)<m<Fraction(3*q,4)
        if m%2==0: m+=q
    assert (m*D+1)%q==0 and m%2==1 and gcd(m,6)==1 and 2*m>=q and m<2*q
    assert D>=16*q
    u=(1+m*D)//q; assert u%2==1 and u>16*m
    j=1 if (u-m)%4==0 else 3; assert (u-j*m)%4==0
    A=(u-j*m)//2; B=(u-3*j*m)//2
    assert A%2==0 and B%2==1 and 0<B<A<=D
    H=2**t*D; l=clog2(H); assert l==t+d
    x=2**t*A-1; y=2**t*B-1; assert 1<=y<x<=H
    X=orbit(x,l); Y=orbit(y,l)
    assert all((a-b)%m==0 for a,b in zip(X,Y))
    assert [i for i in range(l) if (X[i]-Y[i])%2]==[t]
    assert all(X[i]-Y[i]==3**i*2**(t-i)*j*m for i in range(t+1))
    assert X[t+1]-Y[t+1]==m*2**(d-1) and X[l]!=Y[l]
    worst.append(math.exp(math.log(m)-math.log(H)/(1+p)))
    if t==2: print("t=2:",dict(H=H,m=m,x=x,y=y,d=d,j=j,A=A,B=B,outputs=(X[l],Y[l])))
print("t=2..400 ok; m/H^(1/(1+p)) in [%.4f, %.4f]"%(min(worst),max(worst)))
# examples
X=orbit(127,7); Y=orbit(27,7)
print("127,27 mod 25:", [a%25 for a in X]==[b%25 for b in Y], "mismatches",[i for i in range(7) if (X[i]-Y[i])%2], "outputs",X[7],Y[7])
X=orbit(559,10); Y=orbit(427,10)
print("559,427 mod 11:", [a%11 for a in X]==[b%11 for b in Y], X[10],Y[10])
# merger family, Trace-injectivity line 60
for m in range(5,2000):
    if m%4==3 and gcd(m,6)==1:
        x=(m-1)//2; y=(3*m-1)//2
        assert x%2==1 and y%2==0 and T(x)==T(y) and y-x==m
print("merger family ok")
# Multi-conflict line 117
for x in range(1,10001,2): assert T(x)==T(3*x+1) and (3*x+1-x)==2*x+1
print("1,4:",T(1),T(4))
