"""Exhaust the three-slot base patterns for 7x+1 at 3 and 5, then lift."""
from itertools import product
import json


def val(n,p):
    assert n
    r=0
    while n%p==0:
        n//=p
        r+=1
    return r


def local(x,w,p):
    # 2^4 has depth one at both primes. Prescribe depths 2,3,4 by slot.
    k=len(x)
    target=[i+2 if t%p==0 else 0 for i,t in enumerate(x)]
    L=max(target)+2
    m=p**L
    for choice in (0,1):
        X=[p**r if r else t%p for t,r in zip(x,target)]
        edges=[None]*k
        if any(target):
            first=next(i for i,r in enumerate(target) if r)
            for i,r in enumerate(target):
                if r:
                    j=(i-1)%k
                    edges[j]=int(i==first)*choice
                    X[j]=((pow(2,w[j]+4*edges[j],m)*X[i]-1)*pow(7,-1,m))%m
        else:
            X[0]+=choice*p
        assert all((s-t)%p==0 for s,t in zip(X,x))
        table={pow(2,4*t,m):t for t in range(p**(L-1))}
        for j in range(k):
            if edges[j] is None:
                ratio=(7*X[j]+1)*pow(2**w[j]*X[(j+1)%k],-1,m)%m
                edges[j]=table[ratio]
        if (pow(2,sum(w)+4*sum(edges),p*p)-7**k)%(p*p):
            return target,L,edges,choice
    raise AssertionError


def check(x,w):
    loc={p:local(x,w,p) for p in (3,5)}
    u=3**(loc[3][1]-1)
    v=5**(loc[5][1]-1)
    e=[j+4*(r+u*((t-r)*pow(u,-1,v)%v))
       for j,r,t in zip(w,loc[3][2],loc[5][2])]
    if sum(e)<9:
        e[0]+=4*u*v
    assert 2**9>7**3 and sum(e)>=9
    for p,(target,L,_,choice) in loc.items():
        m=p**L
        D=(pow(2,sum(e),m)-7**3)%m
        assert val(D,p)<=1
        for i in range(3):
            C=(49+7*pow(2,e[i],m)+pow(2,e[i]+e[(i+1)%3],m))%m
            assert val(C,p)-val(D,p)==target[i]
    return e,any(z[3] for z in loc.values())


def main():
    patterns=changed=0
    example=None
    for w in product(range(1,5),repeat=3):
        for start in range(15):
            x=[start]
            for j in w:
                x.append((7*x[-1]+1)*pow(2,-j,15)%15)
            if x.pop()!=start:
                continue
            e,adjusted=check(x,w)
            patterns+=1
            changed+=adjusted
            if example is None and 0 in x:
                example=dict(word=w,residues=x,lift=e)
    return dict(base_solutions=patterns,changed_choice=changed,example=example)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(main(),indent=2))
