#!/usr/bin/env python3
"""Exact CRT endpoint counts and depth-3 uniform companion product certificate."""
from fractions import Fraction as F
from itertools import product
from math import gcd
from bisect import bisect_left
import json


def interval_union(depth, cutoff, X):
    q = 3**(depth+1)
    classes = {}
    for word in product(range(1, cutoff+1), repeat=depth):
        lo, hi, A, B, P = F(0), X, 1, 0, 1
        for v in word:  # inverse order, from endpoint towards start
            A *= 2**v
            B = 2**v*B + P
            P *= 3
            lo = max(lo, F(B,A))
            hi = min(hi, (B+P*X)/A)
            if lo >= hi:
                break
        else:
            for u in (1,2):
                z = (B+P*u)*pow(A,-1,q)%q
                classes.setdefault(z,[]).append((lo,hi))
    for z, spans in classes.items():
        merged = []
        for lo, hi in sorted(spans):
            if merged and lo <= merged[-1][1]:
                merged[-1] = (merged[-1][0], max(hi,merged[-1][1]))
            else:
                merged.append((lo,hi))
        classes[z] = merged
    return q, classes


def envelope(depth, cutoff, X):
    q,C = interval_union(depth,cutoff,X)
    density = sum((b-a for spans in C.values() for a,b in spans),F(0))/(2*q)
    tail = depth*(3*X+1)/ (3*2**(cutoff+1))
    error = sum(map(len,C.values())) + 2*depth
    return density+tail, error


def group(d):
    H, todo = {1%d}, [1%d]
    for a in todo:
        for m in (2,3):
            b = a*m%d
            if b not in H:
                H.add(b); todo.append(b)
    return H


def cosets(d):
    H, seen = group(d), set()
    for a in range(d):
        if gcd(a,d)==1 and a not in seen:
            C = {a*b%d for b in H}
            seen.update(C); yield C


def odd_step(a,r):
    b,v = 3*a+r,0
    while b%2==0:
        b//=2; v+=1
    return b,v


def exact_count(r,d,C,q,classes):
    mod = 2*q*d
    answer = 0
    for z,spans in classes.items():
        a = r*z%q
        if a%2==0:
            a+=q
        for c in C:
            b = a + 2*q*((c-a)*pow(2*q,-1,d)%d if d>1 else 0)
            for lo,hi in spans:
                answer += (r*hi-b)//mod - (r*lo-b)//mod
    return answer


def direct_checks(cutoff=8):
    out=dict(regions=0,depth_checks=0,strict_tail_cases=0,truncated_endpoints=0,full_endpoints=0,cycle_region_checks=0)
    for r in (1,5,7,23,25,47,115,161,253):
        for d in (1,5,7,23,47,115,161,253):
            if r%d: continue
            for C in cosets(d):
                for X in (F(1,8),F(1,4),F(1,2),F(3,4),F(1),F(5,4),F(3,2),F(2),F(3)):
                    L = int(r*X)
                    S = {a for a in range(1,L+1,2) if a%3 and a%d in C}
                    small_cycles=[]; done=set()
                    for seed in S:
                        path=[]; seen={}; a=seed
                        while a in S and a not in seen and a not in done:
                            seen[a]=len(path);path.append(a);a=odd_step(a,r)[0]
                        if a in seen:small_cycles.append(set(path[seen[a]:]))
                        done.update(path)
                    P,Q = S,S
                    out['regions']+=1
                    for depth in range(1,4):
                        P={b for a in P for b,v in [odd_step(a,r)] if b in S}
                        Q={b for a in Q for b,v in [odd_step(a,r)] if b in S and v<=cutoff}
                        q,classes=interval_union(depth,cutoff,X)
                        predicted={a for a in S if any(lo<F(a,r)<=hi for lo,hi in classes.get(a*pow(r,-1,q)%q,[]))}
                        assert predicted==Q
                        assert exact_count(r,d,C,q,classes)==len(Q)
                        Cn,En=envelope(depth,cutoff,X)
                        assert len(P)<=F(len(C)*r,d)*Cn+len(C)*En
                        for cycle in small_cycles:
                            assert cycle<=P
                            out['cycle_region_checks']+=1
                        out['depth_checks']+=1;out['strict_tail_cases']+=len(P)>len(Q)
                        out['truncated_endpoints']+=len(Q);out['full_endpoints']+=len(P)
    return out


def Ginv(y):
    if y<=F(1,3):return 3*y
    if y<=F(3,2):return (24*y-1)/7
    return (96*y-9)/27


def Finv(y):
    if y<=0:return F(0)
    if y<=F(1,48):return 12*y
    if y<=F(5,72):return (36*y+1)/7
    if y<=F(2,9):return (36*y+3)/11
    if y<=F(7,6):return (72*y+1)/17
    return (288*y-11)/65


def certificate():
    M,T,R,V,slack=20000,7386,25000,8,10
    U=(R+8)//9
    assert 4*R==5*M and 10000*T==3693*M and 9*U>=R
    grid=[F(i,100) for i in range(1,301)]
    data={n:[envelope(n,V,x) for x in grid] for n in (2,3)}
    values={n:[a for a,e in data[n]] for n in data}
    errors={n:max(e for a,e in data[n]) for n in data}
    h0=max(4,*((e+n)//(n+1) for n,e in errors.items()))
    assert all(v==sorted(v) for v in values.values())
    qn,qd=3*(U+1)**(U+1),U**U
    pn,pd=qn,qd
    improvements=depth3_improvements=0
    for j in range(1,T):
        x0=max(Ginv(F(j,R)),Finv(F(2*j-T,R)))
        x=x0
        for n in (2,3):
            y=F((n+1)*j-n*T,R)
            idx=bisect_left(values[n],y)
            if idx:
                if n==3 and grid[idx-1]>x:depth3_improvements+=1
                x=max(x,grid[idx-1])
        improvements+=x>x0
        qn*=3*x.numerator+x.denominator;qd*=x.numerator
        pn*=3*x0.numerator+x0.denominator;pd*=x0.numerator
    assert qn < qd << (M-slack)
    assert pn > pd << M  # preceding one-step envelopes fail here
    P=11550000000000
    rows=[]
    for d in (1,5,7,23,47,73,1081):
        g=len(group(d));h=h0*g;K=(R*d+g-1)//g
        n0=max(2200,2*h)
        while slack*n0-M+1<0 or (K*n0+3)**h>1<<(slack*n0-M+1):n0*=2
        kmin=M*(n0-1)+1
        assert 53*kmin<P
        rows.append(dict(d=d,g=g,h=h,n0=n0,kmin=kmin,excluded_through=5*d*P//(4*g*53)))
    return dict(M=M,T=T,R=R,U=U,V=V,grid_size=len(grid),errors=errors,h0=h0,slack=slack,
                exact_Q_upper_power=M-slack,improved_blocks=improvements,depth3_improved_blocks=depth3_improvements,
                one_step_certificate_fails=True,conditional=rows)


def scalar_frequency():
    assert 3001**6307<2**10000*1000**6307
    max_steps=0
    for a in range(1,1001):
        n=a
        for i in range(1000):
            if n==1:break
            n=(3*n+1)//2 if n%2 else n//2
        else:raise AssertionError(a)
        max_steps=max(max_steps,i)
    return dict(seeds=1000,max_steps=max_steps)

if __name__=='__main__':
    print(json.dumps(dict(certificate=certificate(),direct_cutoff_8=direct_checks(8),direct_cutoff_2=direct_checks(2),scalar=scalar_frequency()),indent=2))
