"""Finite tests for Sharp-trace-exponent.md. Standard library, Python 3.9+."""
from collections import defaultdict, Counter
from itertools import combinations
from math import gcd
from trace_injectivity import path

def strip(n,p):
    assert n
    n=abs(n)
    v=1
    while n%p==0:
        n//=p
        v*=p
    return v

def audit(H,m,x,y,indices):
    t,j=indices[:2]
    d=j-t
    b=(indices[2] if len(indices)>2 else len(x)-1)-j
    if not x[t]%2:
        x,y=y,x
    s0=sum(v%2 for v in x[:t])
    s=sum(v%2 for v in x[t+1:j])
    A=3**s
    a,c=[(2*v[t]+1)//m for v in (x,y)]
    assert a*c%2 and (a-c)%3**s0==0
    assert max(a,c)*m*2**t<=5*H*3**s0
    C=0
    for i,z in enumerate(x[t:j]):
        C=(3 if z%2 else 1)*C+2**i
    assert 0<C<=3**d-2**d and C<2**(d-s+1)*A and C%m==0
    R=C//m
    U,V=A*a,A*c
    F,G=3*U+R,V+R
    assert m*F==2**d*(2*x[j]+1) and m*G==2**d*(2*y[j]+1)
    assert strip(F,2)==strip(G,2)==2**d and R%2
    D=3*F-G if x[j]%2 else 3*G-F
    assert D and D%2**(d+b+1)==0
    den=strip(U,3)*strip(U-V,3)*strip(R,3)*strip(F,2)*strip(D,2)*strip(R,2)
    assert U*V*R*m**3*4**(t+d)*2**b <= 25*H**2*3**(s0+d)*den
    L,M=F//gcd(F,G),G//gcd(F,G)
    P,Q=3*a-c,L*c-3*M*a
    assert P*A*L==(L-M)*F and Q*A==(M-L)*R
    assert strip(P,2)==strip(Q,2)*2**d and strip(Q,2)==strip(L-M,2)
    den=strip(P,2)*strip(Q,2)*strip(P,3)*strip(a-c,3)
    assert abs(P*Q)*m*m*2**(t+s)<=40*abs(L-M)*H*den
    return len(indices),x[j]%2,b

def run():
    if not __debug__: raise RuntimeError('Enable assertions')
    counts=Counter()
    for e in range(4,13):
        H=2**e
        states=[path(i,e) for i in range(1,H+1)]
        for m in range(5,min(401,H)):
            if gcd(m,6)!=1:continue
            fibers=defaultdict(list)
            for X in states:
                fibers[tuple(z%m for z in X)].append(X)
            for group in fibers.values():
                for x,y in combinations(group,2):
                    if x[-1]==y[-1]:continue
                    indices=[i for i in range(e) if (x[i]-y[i])%2]
                    if len(indices)>=2:
                        k,orient,b=audit(H,m,x,y,indices)
                        counts[k]+=1
                        counts['odd' if orient else 'even']+=1
                        if b==1:counts['b=1']+=1
    X,Y=path(559,10),path(427,10)
    assert all(x!=y and (x-y)%11==0 for x,y in zip(X,Y))
    print('Common trace',tuple(x%11 for x in X),'outputs',X[-1],Y[-1])
    assert counts[2] and counts[3] and counts['odd'] and counts['even'] and counts['b=1']
    print('Multiple disagreements',counts['odd']+counts['even'],dict(counts))
if __name__=='__main__':run()
