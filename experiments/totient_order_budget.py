"""Exact checks for totient tails, low-order layers, and affine return clocks."""
from collections import Counter
from fractions import Fraction
from math import gcd, lcm, prod
import random
from sympy import factorint, n_order, primerange

counts=Counter()
def T(x): return (3*x+1)//2 if x&1 else x//2
def vp(x,p):
    v=0
    while x%p==0:
        x//=p; v+=1
    return v
def peaks(seed, limit):
    x=seed; t=0; out=[]
    for _ in range(limit):
        if x==1: break
        y=T(x)
        t+=1
        if x%2 and y%2==0: out.append((t,y+1))
        x=y
    return out
def check_path(path, cyclic=False):
    if len(path)<2: return
    # cyclic test contains repeated start as terminal
    n=path[-1][0]-path[0][0]
    core=path[:-1]
    factors=[dict(factorint(x)) for _,x in path]
    marks={}
    for (t,x), f in zip(core,factors):
        for p,a in f.items():
            if p<=3: continue
            marks.setdefault(int(p),[]).append(t)
    for p,ts in marks.items():
        gaps=[b-a for a,b in zip(ts,ts[1:])]
        if cyclic: gaps.append(n+ts[0]-ts[-1])
        for d in gaps:
            assert p<3**d
            counts['spacing']+=1
        assert sum(gaps)<=n
        j=(p-1).bit_length()-1
        assert j>=1 and 2**j<p<=2**(j+1)
        assert j*(len(ts)-int(not cyclic))<=2*n
        counts['prime_counts']+=1
    B=max(x.bit_length() for _,x in path)
    for J in (2,3,4,5,6,8):
        tail=sum((Fraction(2*len(ts),p-1) for p,ts in marks.items() if p>2**J),Fraction(0))
        extra=0 if cyclic else sum((Fraction(4,j) for j in range(J,B+1)),Fraction(0))
        assert tail<=Fraction(8*n,J-1)+extra
        counts['tail_bounds']+=1
    for (t,x),f in zip(core,factors):
        q=prod(int(p)**int(a) for p,a in f.items() if p>3)
        if q==1: continue
        phi=prod((int(p)-1)*int(p)**(int(a)-1) for p,a in f.items() if p>3)
        order=int(n_order(2,q))
        assert phi%order==0 and pow(2,order,q)==1
        # log2(q+1)<=order, exactly expressed
        assert q.bit_length()<=order
        for L in (2,4,8,12,20):
            M=lcm(*(2**j-1 for j in range(1,L+1)))
            small=gcd(q,M)
            factored=1
            for p,a in f.items():
                if p<=3: continue
                for e in range(1,a+1):
                    if int(n_order(2,int(p)**e))<=L: factored*=int(p)
            assert small==factored
            assert small<=2**(L*(L+1)//2)
            counts['order_layers']+=1
        counts['totients']+=1
    for r in (2,4,8,12):
        for start in range(0,len(core),r):
            qs=[prod(int(p)**int(a) for p,a in f.items() if p>3)
                for f in factors[start:min(start+r,len(core))]]
            us=[q//gcd(q,lcm(*(x for j,x in enumerate(qs) if j!=i)))
                for i,q in enumerate(qs)]
            for i,u in enumerate(us):
                assert all(gcd(u,v)==1 for v in us[:i])
            for L in (4,8,12):
                M=lcm(*(2**j-1 for j in range(1,L+1)))
                low=prod(gcd(u,M) for u in us)
                assert M%low==0
                assert low<=2**(L*(L+1)//2)
                counts['exclusive_order_blocks']+=1
    counts['paths']+=1; counts['peaks']+=len(core)

def relation_checks():
    for R in (1,2,3,4,5,6,8,10):
        diffs=[abs(2**max(a,0)*3**max(b,0)-2**max(-a,0)*3**max(-b,0))
               for a in range(-R,R+1) for b in range(-R,R+1) if (a,b)!=(0,0)]
        M=lcm(*diffs)
        assert M<=2**(3*R*((2*R+1)**2-1))
        for p in primerange(5,400):
            for e in (1,2,3):
                q=int(p)**e
                grid={pow(2,a,q)*pow(3,b,q)%q for a in range(R+1) for b in range(R+1)}
                assert (M%q!=0)==(len(grid)==(R+1)**2)
                if M%q!=0: assert (R+1)**2 <= (p-1)*p**(e-1)
                counts['relation_grid_checks']+=1

def affine_returns():
    rng=random.Random(20261216)
    for _ in range(250):
        n=rng.randrange(2,13)
        w=[rng.randrange(2) for _ in range(n)]
        if all(w): w[0]=0
        P=3**sum(w); Q=2**n; C=0
        for i,b in enumerate(w): C=3**b*C+(1-b)*2**i
        assert C>0
        for p in (5,7,11,13,17,19):
            for a in (1,2,3):
                M=p**a; g=vp(C,p)
                if g>=a: r0=1
                elif (P-Q)%p==0: r0=p**(a-g)
                else:
                    m=p**(a-g)
                    r0=int(n_order(P*pow(Q,-1,m)%m,m))
                y=0; inv=pow(Q,-1,M)
                for r in range(1,min(120,r0*2)+1):
                    y=(P*y+C)*inv%M
                    assert (y==0)==(r%r0==0)
                    counts['affine_return_checks']+=1
                assert r0>=1
                counts['affine_clocks']+=1

def main():
    for seed in range(3,1000):
        check_path(peaks(seed,400))
    rng=random.Random(12345)
    for _ in range(70): check_path(peaks(rng.randrange(2**22,2**24),300))
    # varying seeds, repeated expanding peak clocks h=1,d=2
    for K in (4,6,8,10,12):
        u=54
        path=[(3*i,9**i*8**(K-i)*u-9) for i in range(K+1)]
        for ((_,X),(_,Y)) in zip(path,path[1:]):
            x=X-1
            for _ in range(3): x=T(x)
            assert x+1==Y
        check_path(path)
        counts['expanding_witnesses']+=1
    check_path([(0,3),(2,3)],True)
    # dyadic binomial prime count, exact finite audit
    for j in range(1,16):
        ps=list(primerange(2**j+1,2**(j+1)+1))
        assert j*len(ps)<=2**(j+1)
        counts['prime_bins']+=1
    affine_returns()
    relation_checks()
    print(dict(counts))
    print('all assertions passed')
if __name__=='__main__': main()
