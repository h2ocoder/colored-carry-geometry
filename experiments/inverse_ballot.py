#!/usr/bin/env python3
"""Exact checks for minimum-anchored tilted ballot bounds (stdlib only)."""
from itertools import product
from math import comb
import json

def odds_floor(d):
    r=0
    while 3**(r+1)<2**d:r+=1
    return r

def count(q, accept):
    a=[1]
    for i in range(1,q+1):
        a=[((a[k] if k<len(a) else 0)+(a[k-1] if k else 0))
           if accept(i,k) else 0 for k in range(i+1)]
    return sum(a)

def T(x):return (3*x+1)//2 if x&1 else x//2

def width(d,r):
    Q=3**r
    if 2**d<=Q:return 0
    if r==0:return 1
    ell=0;upper=0
    for j in range(1,r+1):
        while 2**ell<=3**j:ell+=1
        upper+=3**(j-1)*2**(d-ell)
    return 1+(upper-(Q-2**r))//Q

def bound(d,r):
    W=width(d,r)
    if not W:return 0,0,W
    q=(W-1).bit_length()
    if q>=d:return W,q,W
    C=count(q,lambda i,k: k<=r and 3**(r-k)<2**(d-i))
    return min(C,W),q,W

def inverse_counts(m,d,r):
    states=[(m,0)]
    for _ in range(d):
        nxt=[]
        for y,k in states:
            if 2*y>m and 2*y%3:nxt.append((2*y,k))
            if k<r and y%3==2:
                x=(2*y-1)//3
                if x>m and x%3:nxt.append((x,k+1))
        states=nxt
    return sum(k==r for x,k in states)

def main():
    brute=0;rotate=0
    for q in range(1,15):
        for c in (0,1,2):
            expected=0
            for w in product((0,1),repeat=q):
                k=0
                for i,b in enumerate(w,1):
                    k+=b
                    if 3**(k+c)<=2**i:break
                else:expected+=1
                brute+=1
                if c==0 and 3**sum(w)>2**q:
                    assert any(all(3**sum(v[:i])>2**i for i in range(1,q+1))
                               for j in range(q) for v in [w[j:]+w[:j]])
                    rotate+=1
            assert expected==count(q,lambda i,k:3**(k+c)>2**i)
    table=[]
    for q in (8,16,32,64,128,243,512,1024):
        k=odds_floor(q)+1
        a=count(q,lambda i,k:3**k>2**i)
        b=sum(comb(q,j) for j in range(k,q+1))
        assert q*a>=comb(q,k) and a<=b
        table.append(dict(q=q,barrier=a,endpoint=b,ratio=a/b))
    checks=0;nonempty=0
    for d in range(1,16):
        for r in range(max(0,odds_floor(d)-2),odds_floor(d)+1):
            B,q,W=bound(d,r)
            for m in range(2,151):
                if m%3==0:continue
                actual=inverse_counts(m,d,r)
                assert actual<=B,(m,d,r,actual,B)
                checks+=1;nonempty+=actual>0
    finite=[]
    for d in (7,9,27,46,65,512,1024,4096,16384):
        r=odds_floor(d);B,q,W=bound(d,r)
        finite.append(dict(d=d,r=r,width=W,q=q,ballot_bound=B))
    minima=0;survive=0;strict_realizations=0;unit_realizations=0
    for j in range(1,17):
        L=2**j; allowed=count(j,lambda i,k:3**(k+1)>2**i)
        actual=0;strict=0
        for m in range(L,2*L):
            z=m;k=0;ok=True
            for i in range(1,j+1):
                k+=z%2;z=T(z)
                if 3**k<=2**i:ok=False;break
                assert z>m
            if ok:
                strict+=1
                # At least two unit starts with this word in three lifts.
                assert sum((m+h*L)%3!=0 for h in range(3))==2
                unit_realizations+=2
            x=m
            for _ in range(j):
                x=T(x)
                if x<=m:break
            else:actual+=1
            minima+=1
        assert actual<=allowed
        assert strict==count(j,lambda i,k:3**k>2**i) and strict<=actual
        strict_realizations+=strict
        survive+=actual
    print(json.dumps(dict(exhaustive_word_checks=brute,positive_endpoint_rotation_checks=rotate,
                          local_inverse_counts=checks,nonempty_inverse_counts=nonempty,
                          dyadic_minimum_candidates_checked=minima,dyadic_candidates_surviving=survive,
                          strict_realizations=strict_realizations,unit_lifts=unit_realizations,
                          prefix_language=table,inverse_bounds=finite),indent=2))
if __name__=="__main__":main()
