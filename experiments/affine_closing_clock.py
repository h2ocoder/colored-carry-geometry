"""Exact affine order/spectrum and packed-clock tests."""
from collections import Counter
from itertools import product
from math import gcd, lcm, prod
from random import Random
from sympy import factorint, totient, primerange

counts=Counter()
def carry(w):
    B=0
    for i,b in enumerate(w): B=3**b*B+2**i*b
    return 2**len(w),3**sum(w),B
def compose(f,g,m):
    a,b=f; c,d=g
    return a*c%m,(a*d+b)%m
def power(f,r,m):
    ans=(1,0)
    while r:
        if r&1: ans=compose(ans,f,m)
        f=compose(f,f,m);r//=2
    return ans
def check(Q,P,C,k,enumerate_limit=4000):
    D=Q-P
    if D<=1:return
    m=D**k; A=P*pow(Q,-1,m)%m; B=C*pow(Q,-1,m)%m
    q=D//gcd(D,C); L=D**(k-1)
    assert power((A,B),L,m)==(1,L*(C*pow(Q,-1,D)%D)%m)
    assert power((A,B),L*q,m)==(1,0)
    counts['precision_lifts']+=1
    if m>enumerate_limit:return
    fac=factorint(D); expected=Counter({1:1})
    for p,d in fac.items():
        p=int(p);d=int(d);a=k*d
        c=0;t=C
        while t and t%p==0:c+=1;t//=p
        if C==0:c=a
        if c<d: local={p**(a-c):p**a}
        else: local={p**j:p**d*int(totient(p**j)) for j in range(a-d+1)}
        nxt=Counter()
        for x,u in expected.items():
            for y,v in local.items(): nxt[lcm(x,y)]+=u*v
        expected=nxt
    seen=set(); observed=Counter()
    for z in range(m):
        if z in seen:continue
        y=z;r=0
        while y not in seen:
            seen.add(y);y=(A*y+B)%m;r+=1
        assert y==z
        observed[r]+=r
        assert r==m//gcd(m,C-D*z)
    assert observed==expected
    assert lcm(*observed)==L*q
    counts['enumerated_residues']+=m
    counts['spectra']+=1

def main():
    examples={}
    for n in range(2,13):
        for w in product((0,1),repeat=n):
            if not any(w):continue
            if any(w==w[i:]+w[:i] for i in range(1,n)):continue
            if w!=min(w[i:]+w[:i] for i in range(n)):continue
            Q,P,C=carry(w);D=Q-P
            if D<=1:continue
            q=D//gcd(D,C)
            examples.setdefault((n,sum(w)),{})[q]=''.join(map(str,w))
            for k in (1,2,3):check(Q,P,C,k)
            counts['words']+=1
    rng=Random(20261216)
    for n in (20,40,80,160,320):
        for _ in range(40):
            w=tuple(rng.randrange(2) for _ in range(n))
            Q,P,C=carry(w)
            if Q-P<=1:continue
            for k in (1,2,3,5):check(Q,P,C,k,0)
            # independently realize this parity word via its dyadic lift
            # x = (Q*y-C)/P => C+P*x = 0 mod Q.
            x=(-C*pow(P,-1,Q))%Q
            if x==0:x+=Q
            y=x
            for b in w:
                assert y%2==b
                y=(3*y+1)//2 if b else y//2
            assert Q*y==P*x+C
            assert gcd(Q-P,C)==gcd(Q-P,y-x)
            counts['actual_arcs']+=1
    for s in primerange(5,200):
        s=int(s);P=3**s;n=P.bit_length()+1;Q=2**n;D=Q-P
        C=P-2**s;q=D//gcd(D,C)
        assert s<n<2*s and gcd(n,s)==1
        assert D>Q//2
        assert gcd(D,C)==gcd(2**(n-s)-1,C)
        assert q>2**(s-1)
        for k in (1,2,3): check(Q,P,C,k,0)
        counts['packed_witnesses']+=1
    for key,d in examples.items():
        if len(d)>1:
            print('same multiplier, distinct affine denominator:',key,d);break
    print(dict(counts));print('all assertions passed')
if __name__=='__main__':main()
