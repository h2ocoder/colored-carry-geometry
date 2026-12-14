#!/usr/bin/env python3
"""Exact checks of complementary trajectory bounds; no third-party dependencies."""
from fractions import Fraction
from itertools import product
import json

SPECIAL={(0,-1),(-1,0),(1,2),(2,1)}
NONZERO_SPECIAL={(1,2),(2,1)}

def step(n,q=1):
    return (3*n+q)//2 if n%2 else n//2

def complementary(x,y):
    return x%2 != y%2

def integer_pairs(radius=128):
    one=two=pairs=0; maximum=0; witness=None
    for x,y in product(range(-radius,radius+1),repeat=2):
        if not complementary(x,y):continue
        pairs+=1
        if (x,y) in SPECIAL:
            assert (step(x),step(y)) in SPECIAL
            continue
        a,b=x,y;k=0
        while complementary(a,b):
            assert (a,b) not in SPECIAL
            a1,b1=step(a),step(b)
            if a and b:
                p=abs(a*b);p1=abs(a1*b1)
                assert p1<=p and (p1==p)==((a if a%2 else b)==1)
                one+=1
                if complementary(a1,b1):
                    p2=abs(step(a1)*step(b1))
                    assert 6*p2<=5*p
                    two+=1
            a,b=a1,b1;k+=1
            assert k<=256
        if x and y:
            j=k//2
            assert 6**j<=abs(x*y)*5**j
        if k>maximum:maximum=k;witness=[x,y]
    return dict(radius=radius,opposite_parity_pairs=pairs,one_step_checks=one,two_step_checks=two,longest_nonspecial_prefix=maximum,witness=witness)

def rational_steps():
    count=0
    for q,r in product(range(1,10,2),repeat=2):
        for x,y in product(range(-20,21),repeat=2):
            if not complementary(x,y) or abs(x)<=q or abs(y)<=r:continue
            assert abs(step(x,q)*step(y,r))<abs(x*y)
            count+=1
    return count

def carry(w):
    H=0
    for i,b in enumerate(w):
        if b:H=3*H+2**i
    return H,2**len(w)-3**sum(w)

def periodic_points(K=12):
    count=integral=positive=0; largest_min_y=Fraction(0)
    for k in range(1,K+1):
        for w in product((0,1),repeat=k):
            v=tuple(1-b for b in w)
            H,D=carry(w);G,E=carry(v)
            x,y=Fraction(H,D),Fraction(G,E)
            a,b=x.numerator,y.numerator;q,r=x.denominator,y.denominator
            X=[];Y=[]
            for c in w:
                assert a%2==c and b%2==1-c
                X.append(Fraction(a,q));Y.append(Fraction(b,r))
                a,b=step(a,q),step(b,r)
            assert (a,b)==(x.numerator,y.numerator)
            count+=1
            if q==r==1:
                integral+=1;assert (a,b) in SPECIAL
            if min(X)>1:
                positive+=1
                assert 2*sum(w)>k and min(Y)>0 and min(Y)<1
                largest_min_y=max(largest_min_y,min(Y))
                # Exact denominator restriction: 4^k <= (3+1/min(X))^s (3+r)^(k-s).
                assert 4**k <= (3+1/min(X))**sum(w)*(3+r)**(k-sum(w))
    return dict(max_length=K,marked_periodic_words=count,both_integral=integral,positive_cycle_min_gt_one=positive,largest_complement_min=str(largest_min_y))

if __name__=='__main__':
    print(json.dumps(dict(integer_pairs=integer_pairs(),rational_step_checks=rational_steps(),periodic_words=periodic_points()),indent=2))
