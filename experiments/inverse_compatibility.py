#!/usr/bin/env python3
"""Exact minimum-anchored two-sided Collatz completion certificates."""
from math import gcd
from itertools import product
from random import Random
import json

def affine(w):
    A=B=1; C=0
    for a in w:
        C=(3 if a else 1)*C+a*B
        A*=3 if a else 1
        B*=2
    return A,B,C

def ceil(a,b): return -((-a)//b)

def count(lo,hi,r,mod):
    return max(0,(hi-r)//mod-ceil(lo-r,mod)+1) if lo<=hi else 0

def crt(r,F,t,P):
    return (r+F*((t-r)*pow(F,-1,P)%P))%(F*P) if P>1 else r

def decode(k,s,c):
    w=[]
    for i in range(k):
        if c<0 or not 0<=s<=k-i: return None
        a=c%2
        if a:
            if not s: return None
            c-=3**(s-1); s-=1
        c//=2; w.append(a)
    return tuple(w) if s==c==0 else None

def certificate(n,s,P,S,q=1,decode_cap=100):
    """q is the positive numerator-map correction; anchor is global minimum.
       Return counts at nested stages; independent is both separate clocks
       having a representative in the same interval, not necessarily equal.
    """
    g=n-len(P)-len(S); u=s-sum(P)-sum(S)
    assert g>=1 and 0<=u<=g and gcd(q,6)==1
    A=3**s; B=2**n; D=B-A
    assert D>0 and s>0
    lo,hi=1,(q*s*B-1)//(3*D)
    for j in range(1,len(P)+1):
        a,b,c=affine(P[:j])
        if b>a: hi=min(hi,(q*c-1)//(b-a))
    for j in range(1,len(S)+1):
        a,b,c=affine(S[-j:])
        if b<=a: hi=0; break
        lo=max(lo,ceil(q*c+1,b-a))
    AP,BP,CP=affine(P); AS,BS,CS=affine(S); AG=3**u; BG=2**g
    r=(-q*CP*pow(AP,-1,BP))%BP if BP>1 else 0
    # At suffix start require a three-unit: BS*m-q*CS = AS*j mod 3*AS.
    mod3=3*AS
    ts=[((q*CS+AS*j)*pow(BS,-1,mod3))%mod3 for j in (1,2)]
    rs=[crt(r,BP,t,mod3) for t in ts]; F=BP*mod3
    independent=count(lo,hi,r,BP)>0 and any(count(lo,hi,t,mod3) for t in ts)
    joint=sum(count(lo,hi,z,F) for z in rs)
    initial=(lo,hi)
    # q*C_gap=(D*m-E)/(AS*BP), so gap carry envelope bounds the anchor.
    E=q*(BG*BP*CS+AG*AS*CP); K=q*AS*BP
    low_c=3**u-2**u; high_c=2**(g-u)*low_c
    lo=max(lo,ceil(E+K*low_c,D)); hi=min(hi,(E+K*high_c)//D)
    envelope=sum(count(lo,hi,z,F) for z in rs)
    # For q>1 the progression may include anchors not coprime to q and
    # nonintegral C_gap; filter explicitly. q=1 always has integral carry.
    solutions=None
    if envelope<=decode_cap:
        solutions=[]
        for z in rs:
            for m in range(z+F*ceil(lo-z,F),hi+1,F):
                if gcd(m,q)!=1: continue
                c,rem=divmod(D*m-E,K)
                if rem: continue
                gap=decode(g,u,c)
                if gap is None: continue
                w=P+gap+S
                x=m; seen={m}
                for i,a in enumerate(w):
                    assert x%2==a
                    x=(3*x+q)//2 if a else x//2
                    if i<n-1:
                        if x<=m or x in seen: break
                        seen.add(x)
                else:
                    assert x==m
                    solutions.append((m,''.join(map(str,w))))
    return dict(independent=bool(independent),joint=joint,envelope=envelope,solutions=solutions,
                before=initial,after=(lo,hi),modulus=F,residues=rs)

def orbit(w):
    A,B,C=affine(w); d=B-A; h=gcd(C,d); q=d//h; x=C//h
    xs=[]; y=x
    for a in w:
        assert y%2==a
        xs.append(y)
        y=(3*y+q)//2 if a else y//2
    assert y==x
    i=xs.index(min(xs))
    return w[i:]+w[:i],xs[i],q,len(set(xs))==len(w)

def exhaustive():
    checked=0; rational_checks=0; integral=0; patterns={}
    # Verify all positive rational primitive words up to length 13 (marked).
    for n in range(2,14):
        for w in product((0,1),repeat=n):
            s=sum(w)
            if not s or 3**s>=2**n: continue
            w,m,q,primitive=orbit(w)
            if not primitive: continue
            if q==1: integral+=1
            f=min(3,(n-1)//2); b=min(3,n-f-1)
            P,S=w[:f],w[-b:] if b else ()
            r=certificate(n,s,P,S,q,decode_cap=0)
            assert r['independent'] and r['joint'] and r['envelope']
            assert r['after'][0]<=m<=r['after'][1]
            assert m%r['modulus'] in r['residues']
            rational_checks+=1
            key=(n,s,P,S)
            if key not in patterns: patterns[key]=set()
            if q==1: patterns[key].add((m,''.join(map(str,w))))
    # Directly enumerate every completion of every anchored pattern, rather
    # than merely checking known solutions against a filter.
    for (n,s,P,S),expected in patterns.items():
        r=certificate(n,s,P,S,1,decode_cap=10000)
        assert r['solutions'] is not None
        assert set(r['solutions'])==expected, (n,s,P,S,r,expected)
        checked+=1
    return dict(patterns=checked,primitive_marked_rational=rational_checks,integral_marked=integral)

def samples():
    rng=Random(123499)
    out={}; examples={}
    for n,s in [(27,17),(65,41),(149,94),(317,200),(485,306),(1539,971),(2593,1636)]:
        D=2**n-3**s
        if D<=0: continue
        cnt=[0]*5; unique=0; tests=0; capped=0
        for _ in range(80):
            bits=[1]*s+[0]*(n-s); rng.shuffle(bits)
            w,m,q,primitive=orbit(tuple(bits))
            if not primitive: continue
            assert q!=1
            for f,b in [(3,3),(4,4),(5,5),(6,6),(8,8),(12,12),(16,16)]:
                if f+b>=n: continue
                P,S=w[:f],w[-b:]
                r=certificate(n,s,P,S,1,decode_cap=100)
                tests+=1
                cnt[0]+=1
                cnt[1]+=r['independent']; cnt[2]+=r['joint']>0; cnt[3]+=r['envelope']>0
                if r['envelope']==1: unique+=1
                if r['solutions'] is None: capped+=1
                else:
                    cnt[4]+=bool(r['solutions'])
                    assert not r['solutions']
                for kind,condition in [('join',r['independent'] and not r['joint']),('envelope',r['joint'] and not r['envelope']),('decode',r['envelope'] and r['solutions']==[])]:
                    key=f"{n},{s}:{kind}"
                    if condition and key not in examples:
                        examples[key]=dict(n=n,s=s,P=''.join(map(str,P)),S=''.join(map(str,S)),**r)
        out[f'{n},{s}']=dict(tests=tests,counts=cnt,unique=unique,capped=capped)
    return out,examples

if __name__=='__main__':
    e=exhaustive(); s,x=samples()
    print(json.dumps(dict(exhaustive=e,samples=s,examples=x),indent=2))
