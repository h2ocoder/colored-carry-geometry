# Finite checks of Multi-conflict.md: sections 1-2 (two paths, all odd m>=3 incl. multiples of 3),
# and the elementary (non-Evertse) inequalities of sections 3-4 on single paths.
import math
from math import gcd
from fractions import Fraction
from collections import defaultdict
from itertools import combinations
def T(x): return (3*x+1)//2 if x&1 else x//2
def orb(x,n):
    v=[x]
    for _ in range(n): v.append(T(v[-1]))
    return v
p=math.log(2)/math.log(3); c=1-p
st=defaultdict(int); marg=defaultdict(lambda: float('inf'))
# Section 1-2: cap H, d=ceil(log2(H/m)), traces through (g+1)d, inputs capped -> we restrict to pairs whose
# inputs before the final step are <=H.
for H in range(4,260):
    for m in range(3,H,2):
        d=max(0,math.ceil(math.log2(H/m)-1e-12))
        while m*2**d<H: d+=1
        while d>0 and m*2**(d-1)>=H: d-=1
        assert m*2**d>=H and (d==0 or m*2**(d-1)<H)
        for g in (1,2):
            n=(g+1)*d
            fib=defaultdict(list)
            for x in range(1,H+1):
                v=orb(x,n)
                if max(v[:n])>H: continue
                fib[tuple(a%m for a in v)].append(v)
            for f in fib.values():
                for X,Y in combinations(f,2):
                    if X[n]==Y[n]: st['merged']+=1; continue
                    bad=[i for i in range(n) if (X[i]-Y[i])%2]
                    # every d-window [j,j+d) with j+d<=n contains a disagreement, all blind
                    for j in range(0,n-d+1): assert any(j<=i<j+d for i in bad)
                    assert all((2*X[i]+1)%m==0 and (2*Y[i]+1)%m==0 for i in bad)
                    k=0; dd=(X[0]-Y[0])//m
                    while dd%2==0: dd//=2; k+=1
                    assert bad[0]==k<d
                    st['nonmerged g=%d'%g]+=1
                    assert len(bad)>=g+1
                    for i,j in zip(bad,bad[1:]):
                        t=j-i; s=sum(X[k]%2 for k in range(i+1,j))
                        u=(X[i+1]-Y[i+1])//(m*2**(t-1))
                        assert X[i+1]-Y[i+1]==m*2**(t-1)*u and u%2 and X[j]-Y[j]==m*3**s*u
                        assert t<=d and m*2**(t-1)<H and m*3**s<H
                        C=0
                        for h in range(t): C=(3 if (h>0 and X[i+h]%2) else 1)*C+2**h
                        assert C%m==0 and C<=2**(t-s+1)*3**s-3**s-2**t
                        assert math.log(m)*(2+c) < math.log(4)+(1+c)*math.log(H)
                        marg['m^(2+c)<4H^(1+c) log margin']=min(marg['m^(2+c)<4H^(1+c) log margin'],math.log(4)+(1+c)*math.log(H)-(2+c)*math.log(m))
                    st['consecutive gaps']+=len(bad)-1
# Sections 3-4, single path chains: exact LHS of (5) vs the bounds used.
def content(v):
    for q in (2,3):
        while v%q==0: v//=q
    return v
for m in (3,5,7,9,11,13,15,25,27,35,77):
    for x in range(1,4001):
        X=orb(x,60)
        hits=[i for i,v in enumerate(X) if (2*v+1)%m==0]
        if len(hits)<2: continue
        for a in range(len(hits)):
            for b in range(a+1,min(len(hits),a+7)):
                sel=hits[a:b+1]
                ys=[(2*X[i]+1)//m for i in sel]
                gaps=[]
                for i,j in zip(sel,sel[1:]):
                    t=j-i; s=sum(X[k]%2 for k in range(i+1,j)); A=s+X[i]%2
                    C=0
                    for h in range(t): C=(3 if (h>0 and X[i+h]%2) else 1)*C+2**h
                    r=C//m; assert C%m==0 and r>0
                    assert 2**t*(2*X[j]+1)==3**A*(2*X[i]+1)+C
                    Lz=min(2*X[k]+1 for k in range(i+1,j+1)); 
                    assert 2*C*Lz<=t*2**t*(2*X[j]+1)
                    gaps.append((t,s,A,r))
                g=len(gaps); Ttot=sum(q[0] for q in gaps)
                v=[3**sum(q[2] for q in gaps)*ys[0]]; D=0; P=0
                for (t,s,A,r) in gaps:
                    P+=A; v.append(2**D*3**(sum(q[2] for q in gaps)-P)*r); D+=t
                assert sum(v)==2**Ttot*ys[-1] and v[0]%2==1
                lhs=Fraction(1)
                for w in v: lhs*=content(w)
                lhs/=2**Ttot   # |sum|_2 = 2^-T since y_g odd
                S=sum(q[1] for q in gaps)
                b1=math.log(ys[0])+g*math.log(2/m)+c*S*math.log(3)
                assert math.log(lhs)<=b1+1e-9
                b2=c*Ttot*math.log(2)+(1-c)*math.log(ys[0])+c*math.log(ys[-1])
                assert math.log(ys[0])+c*S*math.log(3)<=b2+1e-9
                # section 4 form: r/2^t <= t R/(2m), R=max z/min z over selected span
                zs=[2*X[k]+1 for k in range(sel[0],sel[-1]+1)]; R=Fraction(max(zs),min(zs))
                for (t,s,A,r) in gaps: assert Fraction(r,2**t)<=t*R/(2*m)
                st['chains']+=1
print(dict(st)); print(dict(marg))
