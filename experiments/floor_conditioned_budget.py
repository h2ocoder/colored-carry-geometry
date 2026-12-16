"""Exact floor-conditioned odd-clock capacity. Python 3.10+, stdlib."""
from math import comb
from fractions import Fraction as F
from itertools import product
from random import Random


def step(x):
    return (3*x+1)//2 if x&1 else x//2


def thresholds(L,N):
    A=3*L+1
    pa=[A**a for a in range(N+2)]
    pl=[L**a for a in range(N+2)]
    need=[0]; a=0
    for d in range(1,N+2):
        while pa[a]<=pl[a]*2**d:a+=1
        need.append(a)
    return need


def count(K,k,need):
    j=need[k]-1
    off=k-K+1
    dp=[0,1]
    for t in range(2,k+2):
        low=need[max(0,t-off)]
        nxt=[0]*(t+1)
        for a,v in enumerate(dp):
            if a>=low:nxt[a]+=v
            if a+1>=low:nxt[a+1]+=v
        dp=nxt
    return j,sum(dp[j+1:])


def checks():
    words=inputs=eligible=0
    for K in range(1,9):
        L=3*2**K; need=thresholds(L,11)
        for k in range(K,11):
            j,b=count(K,k,need); brute=0
            for w in product((0,1),repeat=k):
                a=1; ok=True
                for t,v in enumerate(w,2):
                    a+=v
                    if (3*L+1)**a*2**(k-K+1)<=L**a*2**t:ok=False
                brute+=ok and sum(w)>=j;words+=1
            assert b==brute
            X=3*2**(k+1); c=0
            for x in range(L+1,X+1,2):
                if x%3==0:continue
                inputs+=1; y=x; hist=[]; above=True
                for t in range(k+1):
                    hist.append(y&1);y=step(y)
                    above &= y>L
                if above and sum(hist[1:])>=j:
                    c+=1;eligible+=1
            assert c<=2*b
    # Finite distinct odd paths, with no assumption of a future floor.
    rng=Random(823)
    paths=inequalities=0
    for K in range(1,9):
        L=3*2**K;need=thresholds(L,18)
        for _ in range(100):
            x=rng.randrange(L+1,2**18)|1
            if x%3==0:continue
            S=[];seen=set()
            while x>L and x not in seen and len(S)<100:
                S.append(x);seen.add(x)
                x=3*x+1;x//=x&-x
            if not S:continue
            paths+=1
            for k in range(K,18):
                j,b=count(K,k,need)
                X=3*2**(k+1)
                assert sum(X//2<x<=X for x in S)<=2*b+k+1
                inequalities+=1
    return words,inputs,eligible,paths,inequalities


def bound():
    K=123;N=512;L=3*2**K;need=thresholds(L,N)
    part=plain=old=F(0)
    for k in range(K,N+1):
        j,b=count(K,k,need)
        c=sum(comb(k,i) for i in range(j,k+1))
        d=sum(comb(k,i) for i in range(6309*k//10000,k+1))
        assert b<=c<=d
        part+=F(2*b,9*2**k);plain+=F(2*c,9*2**k);old+=F(2*d,9*2**k)
    assert 3+F(1,L)<F(30001,10000)
    assert 30001**6309<2**10000*10000**6309
    a=F(967,1000)
    assert F(4,3)**100<F(5,3)**63*a**100
    tail=F(10,27)*a**(N+1)/(1-a)
    boundary=F(K+2,9*2**(K-1))
    assert part+tail+boundary<F(16392,10**6)
    assert (part+tail)/F(8653,10**42)<190*10**34
    def up(x):return 1+(x*10**12)//1
    return dict(floor=L,conditioned_part_up_1e12=up(part),plain_part_up_1e12=up(plain),old_part_up_1e12=up(old),tail_up_1e12=up(tail),total_up_1e12=up(part+tail+boundary))


if __name__=='__main__':
    print('checks',checks())
    print('bounds',bound())
