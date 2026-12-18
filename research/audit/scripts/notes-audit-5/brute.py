# Brute-force test of every finite inequality of Trace-injectivity.md sections 1-4 and of
# Multi-conflict.md sections 1-2, for ALL heights 2<=H<=HMAX (not only powers of two) and all
# 5<=m<H coprime to six (Trace-injectivity) / odd m>=3 (Multi-conflict).
import sys, math
from math import gcd
from collections import defaultdict, deque
from itertools import combinations
def T(x): return (3*x+1)//2 if x&1 else x//2
def clog2(n): return (n-1).bit_length()
def gbfs(m):
    inv=(m+1)//2; dist={0:0}; Q=deque([0])
    while Q:
        z=Q.popleft()
        for a in (1,3):
            w=(a*z+1)*inv%m
            if w==0: return dist[z]+1
            if w not in dist: dist[w]=dist[z]+1; Q.append(w)
LOGP=math.log(2)/math.log(3)
HMAX=int(sys.argv[1]) if len(sys.argv)>1 else 400
stats=defaultdict(int); margins=defaultdict(lambda: float('inf'))
gcache={}
for H in range(2,HMAX+1):
    l=clog2(H)
    paths=[]
    for x in range(1,H+1):
        v=[x]
        for _ in range(l): v.append(T(v[-1]))
        paths.append(v)
    Ulist=[H]
    for _ in range(l+1): Ulist.append((3*Ulist[-1]+1)//2)
    for m in range(5,H):
        if gcd(m,6)!=1: continue
        g=gcache.setdefault(m,gbfs(m))
        assert 3**g>m  # g(m)>log_3 m
        J=((H-1)//m).bit_length()-1
        assert m*2**J<=H-1<m*2**(J+1)
        fib=defaultdict(list)
        for v in paths: fib[tuple(a%m for a in v)].append(v)
        V=H; M=len(fib)
        nons=sum(len(f) for f in fib.values() if len(f)>1)
        assert nons*m<(J+3)*H; stats['sec1 cases']+=1
        margins['sec1 nons*m/((J+3)H)']=min(margins['sec1 nons*m/((J+3)H)'],1-nons*m/((J+3)*H))
        for tr,f in fib.items():
            if len(f)<2: continue
            b=sum(1 for i in range(J+1) if (2*tr[i]+1)%m==0)
            assert len(f)<=2**b<=2**(1+J//g)
            for X,Y in combinations(f,2):
                stats['pairs']+=1
                bad=[i for i in range(l) if (X[i]-Y[i])%2]
                assert bad, "zero mismatch impossible"
                t=bad[0]; assert t<=J and (2*X[t]+1)%m==0
                if X[t]%2==0: X,Y=Y,X
                if X[l]==Y[l]: stats['merged']+=1; continue
                d=(bad[1] if len(bad)>1 else l)-t
                diff=X[t+1]-Y[t+1]; assert diff!=0 and diff%(m*2**(d-1))==0
                assert m*2**(d-1)<=Ulist[t+1]-1
                assert (Ulist[t+1]+1)*2**(t+1)<=3**(t+1)*(H+1)
                ok1 = m*2**(l-t-1)<=Ulist[t+1]-1
                ok2 = t+g<l and m*2**(g-1)<=Ulist[t+1]-1
                assert ok1 or ok2
                allst=X+Y; L=min(allst); U=max(allst); W=U-L
                # section 4 exact equation
                s=sum(X[i]%2 for i in range(t)); c=0
                for i in range(t):
                    if X[i]%2: c=3*c+2**i
                assert 2**t*X[t]==3**s*X[0]+c and 2**t*Y[t]==3**s*Y[0]+c
                assert 0<=c<=2**(t-s)*3**s-2**t
                bb=diff//(m*2**(d-1)); k=(Y[0]-X[0])//(m*2**t)
                assert (Y[0]-X[0])==m*2**t*k and k!=0
                assert 3**s*(3*X[0]-Y[0])+2*c+2**t==m*2**(t+d)*bb
                assert abs(k)<=(H-1)//(m*2**t) and abs(bb)<=4*H*3**s//(m*2**(t+d))
                if len(bad)==1:
                    stats['single']+=1
                    assert m*2**l<3**(t+1)*(H+1)
                    # m^(1+1/p) < 3(1+1/H) H^(1/p) equivalently
                    assert m*m*2**(l-1)<=W*W
                    margins['single m^2 2^(l-1)/W^2']=min(margins['single m^2 2^(l-1)/W^2'],1-m*m*2**(l-1)/W**2)
                else:
                    stats['multiple']+=1
                    assert d>=g and 3**d>m
                    lhs=(1+LOGP)*math.log(m); rhs=math.log(3*(H+1))+(1/LOGP-1)*math.log(H/m)
                    assert lhs<rhs
                    sm=sum(X[i]%2 for i in range(t+1,t+d))
                    assert all(Y[i]%2==X[i]%2 for i in range(t+1,t+d))
                    assert X[t+d]-Y[t+d]==m*3**sm*bb
                    C=0
                    for i in range(d): C=(3 if X[t+i]%2 and i>0 else 1)*C+2**i
                    assert 2**d*(2*X[t+d]+1)==3**(sm+1)*(2*X[t]+1)+C and C%m==0
                    assert m<=C<=2**(d-sm+1)*3**sm-3**sm-2**d
                    assert m*2**(d-1)<=W and m*3**sm<=W
                    assert (3-LOGP)*math.log(m)<math.log(4)+(2-LOGP)*math.log(W)
                    margins['multi log4W^(2-p)-log m^(3-p)']=min(margins['multi log4W^(2-p)-log m^(3-p)'],math.log(4)+(2-LOGP)*math.log(W)-(3-LOGP)*math.log(m))
                    # floor-sensitive: 2m(2L'+1)<=d 2^d (2U'+1) with L' min over X[t+1..t+d], then m^2<=l W(2U+1)/(2L+1)
                    Lp=min(X[t+1:t+d+1])
                    assert 2*m*(2*Lp+1)<=d*2**d*(2*X[t+d]+1)
                    assert m*m*(2*L+1)<=l*W*(2*U+1)
print(dict(stats)); print(dict(margins))
