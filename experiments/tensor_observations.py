"""Finite arithmetic checks for Arithmetic-tensor-observations.md."""
from collections import defaultdict
from math import gcd
from random import Random

def step(x):
    return (3*x+1)//2 if x%2 else x//2
def path(x,n):
    xs=[]; seen=set()
    while len(xs)<n and x not in seen:
        seen.add(x); xs.append(x); x=step(x)
    return xs+[x]
def lift(bits):
    A,C=1,0
    for i,a in enumerate(bits):
        if a:A,C=3*A,3*C+2**i
    m=2**len(bits)
    return (-C*pow(A,-1,m))%m or m
def ceilpow(H,b):
    k=0
    while b**k<H:k+=1
    return k
def run():
    rng=Random(8419)
    paths=[path(x,300) for x in range(1,4001)]
    paths.extend(path(lift([rng.randrange(2) for _ in range(90)]),90) for _ in range(300))
    cases=eligible=fibers=diagonal=gaps=0
    maxdiag=0
    for xs in paths:
        n=len(xs)-1
        a=[x%2 for x in xs]
        for H in (16,64,256,1024,4096):
            l=ceilpow(H,2); s=ceilpow(H,3); d=2*s+5
            I=[i for i in range(d,n-l+1) if xs[i]<=H and sum(a[i-d:i])>=s]
            if not I:continue
            u={i:tuple(a[i:i+l]) for i in I};v={i:tuple(a[i-d:i]) for i in I}
            assert len(set(u.values()))==len(set(v.values()))==len(I)
            for m in (5,7,25,35,77):
                cases+=1;eligible+=len(I); W=defaultdict(list)
                for i in I:
                    w=tuple(x%m for x in xs[i:i+l+1]);W[w].append(i)
                    hits=[j for j in range(i,i+l) if (2*xs[j]+1)%m==0]
                    for j,k in zip(hits,hits[1:]):
                        F=min(2*x+1 for x in xs[j+1:k+1])
                        assert 2*m*F<=(k-j)*2**(k-j)*(2*xs[k]+1)
                        gaps+=1
                chosen=[];B=0
                for w,ii in W.items():
                    b=sum((2*r+1)%m==0 for r in w[:-1]);B=max(B,b)
                    assert len(ii)<=2**b
                    assert all(tuple((2*xs[j]+1)%m==0 for j in range(i,i+l))==tuple((2*r+1)%m==0 for r in w[:-1]) for i in ii)
                    chosen.append(ii[0]);fibers+=1
                M=len(chosen);assert len(I)<=2**B*M
                ru={u[i]:j for j,i in enumerate(chosen)};rv={v[i]:j for j,i in enumerate(chosen)};rw={w:j for j,w in enumerate(W)}
                out=[]
                for w,ii in W.items():
                    for i in ii:
                        if u[i] in ru and v[i] in rv:out.append((ru[u[i]],rv[v[i]],rw[w]))
                assert sorted(out)==[(j,j,j) for j in range(M)]
                diagonal+=M;maxdiag=max(maxdiag,M)
    print(f"{len(paths)} distinct-input paths; {cases} observation instances; {eligible} selected rows; {fibers} trace fibers; {diagonal} diagonal entries; largest diagonal {maxdiag}; {gaps} blind-gap bounds. All passed.")
if __name__=='__main__':run()
