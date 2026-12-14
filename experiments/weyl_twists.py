#!/usr/bin/env python3
"""Exact finite checks for Weyl-twisted returns and the explicit sector pairing."""
from collections import Counter
from itertools import permutations, product
import argparse
import json

COLORS = ((0,0),(1,0),(0,1),(-1,-1))
PERMS = tuple(permutations(range(3)))
ID = (0,1,2)
ROT = (2,0,1)  # multiplication by omega: (a,b) -> (-b,a-b)
REF = (0,2,1)  # conjugation: (a,b) -> (a-b,-b)

def step(a,b):
    if not (a%2 or b%2): return a//2,b//2
    u,v={(1,0):(1,0),(0,1):(0,1),(1,1):(-1,-1)}[a%2,b%2]
    return (3*a+u)//2,(3*b+v)//2

def eig(a,b): return 2*a-b,2*b-a,-a-b

def act(p,z):
    L=eig(*z); x,y,w=(L[i] for i in p)
    return (x-w)//3,(y-w)//3

def delta(a,b): return a*b*(a-b)

def sgn(x): return (x>0)-(x<0)

def word_step(z):
    a,b=z
    return {(0,0):0,(1,0):1,(0,1):2,(1,1):3}[a%2,b%2]

def check_word(z,word,p):
    x=z
    for c in word:
        assert word_step(x)==c
        x=step(*x)
    assert x==act(p,z)

def twists(A,B,u,v):
    """All integral solutions of (B*g-A*I)z=C, by Cramer's rule."""
    for p in PERMS:
        x,y=act(p,(1,0)); z,w=act(p,(0,1))
        a,b,c,d=B*x-A,B*z,B*y,B*w-A
        det=a*d-b*c
        assert det
        m,n=d*u-b*v,a*v-c*u
        if m%det==n%det==0:yield p,(m//det,n//det)

def word_census(K):
    rows=[]; states=[(0,0,0,())]
    for k in range(1,K+1):
        B=2**k; inc=2**(k-1); new=[]; out=Counter()
        for s,u,v,w in states:
            for c,(a,b) in enumerate(COLORS):
                odd=c!=0
                ss=s+odd
                uu=3*u+inc*a if odd else u
                vv=3*v+inc*b if odd else v
                word=w+(c,)
                new.append((ss,uu,vv,word))
                if not ss:continue
                out['nonzero_words']+=1
                mono=len(set(word)-{0})==1
                assert (delta(uu,vv)==0)==mono
                A=3**ss; D=B-A; M=B*B+A*B+A*A
                assert (B*uu+A*vv)%M!=0
                assert (A*uu+B*vv)%M!=0
                out['rotation_congruences']+=2
                for p,z in twists(A,B,uu,vv):
                    check_word(z,word,p)
                    assert act(p,z)==z
                    if p==ID:
                        out['ordinary_returns']+=1;out['mono_returns']+=mono
                        binary=tuple(int(c!=0) for c in word)
                        r=next(d for d in divisors(k) if binary==binary[:d]*(k//d))
                        zz=z
                        for _ in range(r):zz=step(*zz)
                        assert zz==z
                        out['period_lock_checks']+=1
                    elif p[0]!=0 and p[1]!=1 and p[2]!=2:
                        raise AssertionError('nonzero rotation twist')
                    else:
                        assert mono
                        out['reflection_returns']+=1
        assert out['reflection_returns']==out['mono_returns']
        rows.append({'k':k,**{name:out[name] for name in ['nonzero_words','rotation_congruences','ordinary_returns','mono_returns','reflection_returns','period_lock_checks']}})
        states=new
    return rows

def geometry(R):
    count=0
    for a,b in product(range(-R,R+1),repeat=2):
        z=(a,b); zz=step(a,b); L=eig(*z); LL=eig(*zz)
        for i,j in ((0,1),(1,2),(0,2)):
            assert sgn(L[i]-L[j])==sgn(LL[i]-LL[j])
        for p in PERMS:
            q=act(p,z)
            sign=(-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))
            assert delta(*q)==sign*delta(*z)
            assert step(*q)==act(p,zz)
        count+=1
    return count

def divisors(n): return [d for d in range(1,n+1) if n%d==0]

def count_word(w):
    k=len(w); pos=[i for i,b in enumerate(w) if b=='1']; s=len(pos)
    H=sum(3**(s-i-1)*2**j for i,j in enumerate(pos)); D=2**k-3**s
    h=[3**(s-i-1)*2**j for i,j in enumerate(pos)]
    def half(weights):
        z=[(0,0)]
        for a in weights:z=[(x+a,y) for x,y in z]+[(x,y+a) for x,y in z]+[(x-a,y-a) for x,y in z]
        return z
    m=abs(D); L=Counter((a%m,b%m) for a,b in half(h[:s//2]))
    R=sum(L[-a%m,-b%m] for a,b in half(h[s//2:]))
    return R,int(H%D==0)

def repetitions():
    out=[]
    for v,maxd in [('1',8),('10',8),('110',6),('11100',4),('11101010',3)]:
        assert all(v!=v[:d]*(len(v)//d) for d in divisors(len(v)) if d<len(v))
        records={}; families={}
        for d in range(1,maxd+1):
            R,q=count_word(v*d)
            if d==1:q1=q
            assert q==q1
            new=R-3*q-sum(6*j*families[j] for j in divisors(d) if j<d)
            assert new>=0 and new%(6*d)==0
            families[d]=new//(6*d)
            records[d]={'marked':R,'scalar_indicator':q,'new_off_axis_sixfold_families':families[d]}
        out.append({'primitive_binary_word':v,'repetitions':records})
    return out

def repeated_necklace_scan(K=9):
    checked=0
    for r in range(2,K+1):
        for bits in product('01',repeat=r):
            v=''.join(bits);s=v.count('1')
            if not 0<s<r or v!=min(v[i:]+v[:i] for i in range(r)):continue
            if any(v==v[:d]*(r//d) for d in divisors(r) if d<r):continue
            R,q=count_word(v)
            for d in (2,3):
                if s*d>16:continue
                assert count_word(v*d)==(R,q)
                checked+=1
    return checked

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--depth',type=int,default=9);p.add_argument('--radius',type=int,default=70);args=p.parse_args()
    rows=word_census(args.depth)
    print(json.dumps({'lattice_points':geometry(args.radius),'words_by_length':rows,'total_nonzero_words':sum(r['nonzero_words'] for r in rows),'total_rotation_congruences':sum(r['rotation_congruences'] for r in rows),'repeated_binary_words':repetitions(),'additional_repeated_necklace_checks':repeated_necklace_scan()},indent=2))
