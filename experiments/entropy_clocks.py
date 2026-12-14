#!/usr/bin/env python3
"""Finite checks of binary-fiber counts and two-sided valuation-clock cycle sieve.
Standard library only. Clock rejection uses the binary word, its colored labels,
and scalar carries; it does not compute the colored candidate. All arithmetic exact.
"""
from collections import Counter
from itertools import combinations, product
from functools import lru_cache
import json

COLORS = ((0,0),(1,0),(0,1),(-1,-1))

def step(a,b):
    c={(0,0):0,(1,0):1,(0,1):2,(1,1):3}[a%2,b%2]
    u,v=COLORS[c]
    return ((3*a+u)//2,(3*b+v)//2,c) if c else (a//2,b//2,c)

def valuations(n,p):
    assert n!=0
    i=0
    while n%p==0:n//=p;i+=1
    return i

def fiber_counts(K=7):
    out=[]
    for k in range(1,K+1):
        m=1<<k; counts=Counter(); full=set()
        for a,b in product(range(m),repeat=2):
            cseq=[]
            for _ in range(k):a,b,c=step(a,b);cseq.append(c)
            code=tuple(cseq);full.add(code)
            counts[tuple(bool(c) for c in code)]+=1
        assert len(full)==4**k and len(counts)==2**k
        assert all(n==3**sum(w) for w,n in counts.items())
        out.append({'depth':k,'input_residues':4**k,'binary_fibers':2**k})
    return out

def binary_carry(w):
    h=0
    for i,c in enumerate(w):
        if c:h=3*h+(1<<i)
    return h

def clocks(w,i,j):
    k=len(w);l=r=0
    while not(w[(i+l)%k] and w[(i+l)%k]!=j):
        l+=1;assert l<k
    for t in range(1,k+1):
        c=w[(i-t)%k]
        if c and c!=j:break
        r+=c==j
    return l,r

def clock_bound(w,i):
    L=sorted(2**l*3**r for j in (1,2,3) for l,r in [clocks(w,i,j)])
    # max |a|,|b|,|a-b| is at least max(largest lower bound, sum of two smallest).
    return max(L[2],L[0]+L[1])

@lru_cache(None)
def feasible_at_height(height, clock_tuple):
    """Three nonzero gaps have exact specified 2,3 valuations, one is sum of others."""
    sets=[]
    for l,r in clock_tuple:
        d=2**l*3**r
        sets.append({d*u for u in range(1,height//d+1) if u%2 and u%3})
    for i in range(3):
        a,b=[sets[j] for j in range(3) if j!=i]
        if any(x+y in sets[i] for x in a for y in b):return True
    return False

def clock_census(k,s):
    D=2**k-3**s; m=abs(D); stats=Counter(); example=None
    for pos in combinations(range(k),s):
        w=[0]*k
        for i in pos:w[i]=1
        H=[binary_carry(w[i:]+w[:i]) for i in range(k)]
        order=sorted(range(k),key=H.__getitem__)
        weights=[3**(s-1-i)*2**j for i,j in enumerate(pos)]
        for cs in product((1,2,3),repeat=s):
            if len(set(cs))<2:continue
            stats['multicolor_words']+=1
            for j,c in zip(pos,cs):w[j]=c
            ok1=m*clock_bound(w,order[0])<=H[order[0]]
            ok=ok1 and all(m*clock_bound(w,i)<=H[i] for i in order[1:])
            stats['passes_one_phase']+=ok1;stats['passes_all_phases']+=ok
            local=ok and all(feasible_at_height(H[i]//m,tuple(sorted(clocks(w,i,j) for j in (1,2,3)))) for i in order)
            stats['passes_exact_local_gaps']+=local
            u=sum(h*COLORS[c][0] for h,c in zip(weights,cs))
            v=sum(h*COLORS[c][1] for h,c in zip(weights,cs))
            if u%D or v%D:continue
            assert ok and local
            a,b=u//D,v//D;z=(a,b)
            stats['integral_points']+=1
            for i,c in enumerate(w):
                for j,x in ((1,b),(2,a),(3,a-b)):
                    l,r=clocks(w,i,j)
                    assert valuations(x,2)==l and valuations(x,3)==r
                    stats['valuation_checks']+=2
                if example is None and i==0:
                    example={'word':''.join(map(str,w)),'point':[a,b],
                             'clocks':{j:clocks(w,i,j) for j in (1,2,3)}}
                a,b,label=step(a,b);assert label==c
            assert (a,b)==z
    return {'k':k,'s':s,'D':D,**{x:stats[x] for x in ('multicolor_words','passes_one_phase','passes_all_phases','passes_exact_local_gaps','integral_points','valuation_checks')},'example':example}

if __name__=='__main__':
    print(json.dumps({'fibers':fiber_counts(),'clock_cells':[clock_census(k,s) for k,s in ((3,2),(5,3),(8,5),(11,7))]},indent=2))
