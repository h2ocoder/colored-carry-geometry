#!/usr/bin/env python3
"""Exact A2 invariant identities and torsion-weight counts; standard library only."""
from itertools import combinations, product
from collections import Counter, defaultdict
from math import gcd, isqrt, comb
from fractions import Fraction
import json, argparse

def step(a,b):
    if not (a%2 or b%2): return a//2,b//2
    x,y={(1,0):(1,0),(0,1):(0,1),(1,1):(-1,-1)}[a%2,b%2]
    return (3*a+x)//2,(3*b+y)//2

def eig(a,b): return (2*a-b,2*b-a,-a-b)
def inv(a,b): return a*a-a*b+b*b,(2*a-b)*(a-2*b)*(a+b)
def sign(x): return (x>0)-(x<0)

def test_invariants(R=70):
    tests=0; fiber=defaultdict(set)
    for a,b in product(range(-R,R+1),repeat=2):
        N,P=inv(a,b); lam=eig(a,b); x,y=step(a,b); NN,PP=inv(x,y)
        assert sum(lam)==0 and sum(l*l for l in lam)==6*N
        assert sum(l**3 for l in lam)==3*P
        assert 4*N**3-P**2==27*(a*b*(a-b))**2
        assert all(l**3-3*N*l-P==0 for l in lam)
        if N%2==0:
            assert (4*NN,8*PP)==(N,P)
        else:
            t,= [l for l in lam if l%2==0]
            assert 4*NN==9*N+3*t+1
            assert 8*PP==27*P+27*t*t-54*N+9*t+2
        fiber[N,P].add(tuple(sorted(lam)))
        assert len(fiber[N,P])==1
        for M in (5,7,11,13,23,25,49,65,77,143):
            assert (a%M==0 and b%M==0)==(N%(M*M)==0 and P%(M**3)==0)
        tests+=1
    return {'lattice_points':tests,'invariant_fibers':len(fiber),'divisibility_checks':10*tests}

def half(weights):
    S=[(0,0)]
    for h in weights:S=[(a+h,b) for a,b in S]+[(a,b+h) for a,b in S]+[(a-h,b-h) for a,b in S]
    return S

def count_mod(L,R,M):
    if M==1:return len(L)*len(R)
    c=Counter((a%M,b%M) for a,b in L)
    return sum(c.get((-a%M,-b%M),0) for a,b in R)

def rot(x,k,i):return ((x<<i)|(x>>(k-i)))&((1<<k)-1)
def factor(n):
    factors=[]
    for p in range(2,isqrt(n)+1):
        if n%p==0:
            pp=1
            while n%p==0:n//=p;pp*=p
            factors.append(pp)
        if n==1:break
    if n>1:factors.append(n)
    return factors

def cell(k,s):
    D=2**k-3**s; M=abs(D); fs=factor(M); mods=sorted(set([M]+fs)); total=Counter(); bins=Counter(); scalars=0; reps=0; marks=0
    mixed_expect=Fraction(0); colored_by_positive=Counter(); norm_hits=0; norm_only_false=0
    # Count marked words by cyclic representatives and multiply by orbit size.
    for pos in combinations(range(k),s):
        mask=sum(1<<i for i in pos)
        r={rot(mask,k,i) for i in range(k)}
        if mask!=min(r):continue
        mult=len(r); reps+=1;marks+=mult
        h=[3**(s-1-i)*2**j for i,j in enumerate(pos)]; H=sum(h)
        assert H%3!=0 and gcd(D,6)==1
        L,R=half(h[:s//2]),half(h[s//2:]); counts={m:count_mod(L,R,m) for m in mods}
        for m,v in counts.items():total[m]+=v*mult
        scalar=H%M==0
        scalars+=int(scalar)*mult
        assert (counts[M]-3*int(scalar))%6==0
        bins[counts[M]]+=mult
        if len(fs)==2:
            mixed_expect+=Fraction(counts[fs[0]]*counts[fs[1]]*mult,3**s)
        if s<=7:
            brute=0
            for a,b in L:
                for c,d in R:
                    u,v=a+c,b+d;N,P=inv(u,v)
                    ok=(u%M==0 and v%M==0)
                    assert ok==(N%(M*M)==0 and P%(M**3)==0)
                    if N%(M*M)==0:norm_hits+=mult;norm_only_false+=mult*int(not ok)
                    if not ok:continue
                    brute+=1
                    z=(u//D,v//D)
                    assert (z[0]+z[1])%3!=0
                    p=z
                    for _ in range(k):
                        assert sign(inv(*p)[1])==sign(inv(*z)[1]);p=step(*p)
                    assert p==z
                    colored_by_positive[sign(inv(*z)[1])]+=mult
            assert brute==counts[M]
    assert marks==comb(k,s)
    out={'k':k,'s':s,'D':D,'prime_power_factors':fs,'binary_rotation_classes':reps,'binary_words':marks,'colorings':marks*3**s,'marked_scalar_points':scalars,'counts_mod':dict(total),'words_by_joint_count':dict(sorted(bins.items()))}
    if s<=7:out.update(norm_hits=norm_hits,norm_only_false_positives=norm_only_false,polarity_counts=dict(colored_by_positive))
    if len(fs)==2:
        out.update(pooled_independence_prediction=float(Fraction(total[fs[0]]*total[fs[1]],marks*3**s)),conditional_on_word_independence_prediction=float(mixed_expect),joint=total[M])
    return out

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--skip-large',action='store_true');a=p.parse_args()
    cells=[(3,2),(5,3),(8,5),(11,7)]+([] if a.skip_large else [(19,12)])
    result={'invariants':test_invariants(),'cells':[cell(k,s) for k,s in cells]}
    print(json.dumps(result,indent=2))
