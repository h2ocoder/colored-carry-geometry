"""Exhaustive one-step and two-step incidences for odd moduli through 511."""
if not __debug__: raise SystemExit('Enable assertions')
from math import gcd
from collections import defaultdict
def T(x):
    return (x if x % 2 == 0 else 3*x+1)//2
def samples(m, pattern):
    fs = defaultdict(set)
    for start in range(m*(2**len(pattern))):
        x=start
        for i in pattern:
            if x%2!=i: break
            x=T(x)
        else: fs[x%m].add(start%m)
    return fs
def edges(m,f,g):
    L=samples(m,f)
    R=samples(m,g)
    return {(a,b) for key in L for a in L[key] for b in R[key]}
tot1,tot2,full=0,0,0
for m in range(1,512,2):
    e=edges(m,[1],[0])
    assert e=={(x,(3*x+1)%m) for x in range(m)}
    tot1+=len(e)
    s=edges(m,[0,1],[1,0])
    if m%3==0:
        assert not s
    else:
        assert s=={(x,(x+pow(3,-1,m))%m) for x in range(m)}
        f=dict(s)
        x=0
        seen=set()
        while x not in seen:
            seen.add(x)
            x=f[x]
        assert x==0 and len(seen)==m
        tot2+=len(s)
        full+=1
print('single edges', tot1, 'swap edges',tot2, 'full swaps',full)
