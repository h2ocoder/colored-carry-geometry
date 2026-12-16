"""Exact checks for ordinary-time prime spacing and odd-group suffix packing."""
from collections import Counter
from math import gcd
import random

S = (2, 3, 5, 7, 11)
C = Counter()

def step(x):
    return (3*x+1)//2 if x%2 else x//2

def prime_power(x,p):
    q=1
    while x%p==0:
        x//=p
        q*=p
    return q

def trajectory(seed,limit,stop=True):
    x=seed
    out=[]
    for _ in range(limit):
        out.append(x)
        if stop and x==1: break
        x=step(x)
    return out

def check(xs):
    # groups: maximal adjacent links with odd input; each ends at an
    # even input, except possibly the last (truncated) group.
    groups=[]
    start=0
    for i,x in enumerate(xs):
        if x%2==0 or i==len(xs)-1:
            groups.append((start,i))
            start=i+1
    odds=[0]
    for x in xs: odds.append(odds[-1]+x%2)
    X=[x+1 for x in xs]
    pp=[[prime_power(z,p) for z in X] for p in S]
    C['paths']+=1
    C['states']+=len(xs)
    C['groups']+=len(groups)
    for a,b in ((1,5),(1,3),(1,2)):
        # p^v >= X^(a/b)
        for p,powers in zip(S,pp):
            marked=[]
            for l,r in groups:
                high=[i for i in range(l,r+1) if powers[i]**b>=X[i]**a]
                if not high: continue
                C['marked_groups']+=1
                j=high[-1]
                marked.append(j)
                for u,v in ((0,1),(1,8),(1,2)):
                    chosen=[i for i in high if 2**(v*(r-i))<=X[i]**u]
                    if not chosen: continue
                    last=chosen[-1]
                    assert 2**(v*(len(chosen)-1))<=X[last]**u
                    C['suffix_checks']+=1
                    if u==0: assert len(chosen)==1 and last==r
            for i,j in zip(marked,marked[1:]):
                L=j-i
                s=odds[j]-odds[i]
                assert s<L
                carry=(2**L)*X[j]-3**s*X[i]
                assert 0<carry<3**L
                assert carry%gcd(X[i],X[j])==0
                assert 2**L*X[j]>=X[i]
                assert (3**(b*L))*(2**(a*L))>=X[i]**a
                C['spacing_checks']+=1
    # A poor state always has a large fixed-prime component.
    for i,x in enumerate(X):
        q=x
        for powers in pp: q//=powers[i]
        # theta = 0, 1/2, 3/4; delta=(1-theta)/|S|
        for a,b in ((0,1),(1,2),(3,4)):
            if q**b<=x**a:
                assert any(powers[i]**(b*len(S))>=x**(b-a) for powers in pp)
                C['poor_checks']+=1

def main():
    for seed in range(1,3001):
        check(trajectory(seed,1000))
    rng=random.Random(20261216)
    for _ in range(100):
        seed=rng.randrange(2**191,2**192)
        check(trajectory(seed,800))
    for d in (4,8,16,32,64,128,256,512,1024):
        xs=trajectory(2**d-1,d+1,False)
        assert all(x%2 for x in xs[:-1]) and xs[-1]+1==3**d
        for x in xs:
            assert prime_power(x+1,2)*prime_power(x+1,3)==x+1
        check(xs)
        C['long_odd_witnesses']+=1
    # The trivial cycle is the only available actual positive cycle.
    check(trajectory(1,80,False))
    print(dict(C))
    print('all assertions passed')
if __name__=='__main__': main()
