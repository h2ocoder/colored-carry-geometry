"""Exact finite tests of the factor-conditioned CRT and extremal budget.
No floating logarithms and no reliance on Collatz convergence.
"""
import json, math, random
from itertools import combinations, product
from fractions import Fraction as F


def carry(w):
    h=0
    for i,b in enumerate(w):
        if b: h=3*h+(1<<i)
    return h


def mechanical(n,s):
    return tuple(((i+1)*s+n-1)//n-(i*s+n-1)//n for i in range(n))


def cycle(w):
    n=len(w);s=sum(w);D=(1<<n)-3**s
    if D<=0 or not s or any(n%d==0 and w==w[:d]*(n//d) for d in range(1,n) if n%d==0):return None
    h=carry(w);g=math.gcd(h,D);q=D//g;y=h//g;ys=[]
    for b in w:
        assert y%2==b
        ys.append(y)
        y=(3*y+q)//2 if b else y//2
    assert y==ys[0] and len(set(ys))==n
    return q,ys,D,g


def orbit(x,n,q=1):
    out=[x]
    for _ in range(n):
        x=(3*x+q)//2 if x%2 else x//2
        out.append(x)
    return out


def factor(w,i,l):
    n=len(w)
    return tuple(w[(i+j)%n] for j in range(l))


def budget(w,v,ys,q,U,M,l,e,cyclic,relation,diagonal=False):
    n=len(w)
    starts=range(n if cyclic else n-l+1)
    vf={factor(v,i,l) for i in starts}
    assert len(vf)<=l+1
    near=set()
    for f in vf:
        for k in range(e+1):
            for ix in combinations(range(l),k):
                g=list(f)
                for j in ix:g[j]^=1
                near.add(tuple(g))
    inv=pow(2**l,-1,M)
    cap=0
    for f in near:
        N=3**sum(f);C=q*carry(f)
        b=sum(relation(a,(N*a+C)*inv%M) for a in range(M))
        if diagonal:
            d=math.gcd(N-2**l,M)
            assert b==(d if C%d==0 else 0)
        cap+=b
    V=small=errors=0;seen=set()
    for i in starts:
        x=ys[i];z=ys[(i+l)%n] if cyclic else ys[i+l]
        if x>U or not relation(x%M,z%M):continue
        f=factor(w,i,l);g=factor(v,i,l)
        assert (3**sum(f)*x+q*carry(f))==2**l*z
        key=(f,x%M);assert key not in seen;seen.add(key)
        V+=1;err=sum(a!=b for a,b in zip(f,g));errors+=err
        small+=err<=e
    r=sum(a!=b for a,b in zip(w,v))
    assert small<=cap and errors<=l*r
    assert (e+1)*(V-cap)<=l*r
    return V,cap,small,errors


def main():
    rng=random.Random(128291)
    stats=dict(cyclic_words=0,cyclic_states=0,extremal_checks=0,strict_extremal_bounds=0,
               integer_conditional_budget_exclusions=0,crt_cases=0,crt_starts=0,
               crt_near_starts=0,crt_strict_capacity_reductions=0,open_cases=0,
               largest_period=0)
    words=[tuple(w) for n in range(2,12) for w in product((0,1),repeat=n)]
    for n in (16,32,64,128,256,512,1024):
        for _ in range(20):
            s=rng.randrange(max(1,n//3),max(2,63*n//100))
            w=list(mechanical(n,s))
            for __ in range(rng.randrange(1,8)):
                a=rng.choice([i for i,b in enumerate(w) if b]);b=rng.choice([i for i,b in enumerate(w) if not b]);w[a],w[b]=w[b],w[a]
            words.append(tuple(w))
    for w in words:
        c=cycle(w)
        if c is None:continue
        q,ys,D,G=c;n=len(w);s=sum(w);L=min(ys);Fref=carry(mechanical(n,s));Hmin=L*G
        assert Hmin<=Fref
        # Exact reciprocal telescope; verify the inequality used after AM-GM.
        if n<=11:
            R=sum((F(1,y) for y in ys),F(0));O=sum((F(1,y) for y,b in zip(ys,w) if b),F(0))
            assert 4*O<=3*R
            assert F(Hmin,Fref)<=2*L*O/s
        else:
            P=2**128
            # Outward integer rounding of normalized reciprocals L/y.
            Rlo=sum(P*L//y for y in ys)
            Olo=sum(P*L//y for y,b in zip(ys,w) if b)
            assert 4*(Olo+s)<=3*Rlo
            assert s*P*Hmin<=2*Fref*Olo
        for U in set((L,2*L,3*L,sorted(ys)[n//2],max(ys))):
            V=sum(y<=U for y in ys)
            assert 2*s*Hmin*U<=3*Fref*(V*U+(n-V)*L)
            stats['extremal_checks']+=1
            stats['strict_extremal_bounds']+=3*(V*U+(n-V)*L)<2*s*U
        # Finite factor budget assuming Q=1, but evaluated against rational word data.
        # V at rational cutoff H is computed exactly from y_i/q.
        v=mechanical(n,s);r=sum(a!=b for a,b in zip(w,v))
        # Align by centered prefix minimum as in the earlier paper.
        z=0;low=0;k=0
        for i,b in enumerate(w,1):
            z+=n*b-s
            if z<low:low=z;k=i%n
        ww=w[k:]+w[:k];r=sum(a!=b for a,b in zip(ww,v))
        excluded=False
        for H in set((max(2,(L+q-1)//q),max(2,(3*L+q-1)//q),max(2,n*n))):
            V=sum(y<=q*H for y in ys);l=max(1,(H-1).bit_length())
            for e in (0,1,l//16):
                P=(l+1)*sum(math.comb(l,j) for j in range(e+1))
                if (e+1)*(V-P)>l*r:excluded=True
        assert q!=1 or not excluded
        stats['integer_conditional_budget_exclusions']+=excluded
        stats['cyclic_words']+=1;stats['cyclic_states']+=n;stats['largest_period']=max(stats['largest_period'],n)
        if n<=11 and rng.randrange(20)==0:
            # Cyclic CRT count at a small range/length; choose U <= M 2^l.
            M=rng.choice((5,7,11));l=rng.randint(1,6);U=M*2**l
            rel=lambda a,b:a==b
            V,cap,small,_=budget(w,v,ys,q,U,M,l,0,True,rel,True)
            stats['crt_cases']+=1;stats['crt_starts']+=V;stats['crt_near_starts']+=small
            stats['crt_strict_capacity_reductions']+=cap<M*len({factor(v,i,l) for i in range(n)})
    for x in range(3,1500):
        xs=orbit(x,100);seen=set();i=0
        while i<len(xs) and xs[i] not in seen:seen.add(xs[i]);i+=1
        xs=xs[:i];n=len(xs)-1
        if n<4:continue
        w=tuple(t%2 for t in xs[:-1]);s=rng.randrange(n+1);v=mechanical(n,s)
        M=rng.choice((5,7,11,35));U=rng.choice((x,2*x,4*x,256,1024))
        l=max(1,((U+M-1)//M-1).bit_length())
        if l>min(10,n):continue
        mode=rng.randrange(3)
        if mode==0:rel=lambda a,b:a==b
        elif mode==1:rel=lambda a,b:(a+b)%M==0
        else:rel=lambda a,b:a in (0,1) and b%2==0
        for e in (0,min(1,l)):
            V,cap,small,_=budget(w,v,xs,1,U,M,l,e,False,rel,mode==0)
            stats['crt_cases']+=1;stats['crt_starts']+=V;stats['crt_near_starts']+=small
            if e==0:stats['crt_strict_capacity_reductions']+=cap<M*len({factor(v,i,l) for i in range(n-l+1)})
        stats['open_cases']+=1
    w=(1,0)*4;M=5;l=len(w)
    assert 3**sum(w)%M==2**l%M and carry(w)%M==0
    # Each start belongs to the same dyadic word cylinder, but all five
    # residue classes mod 5 give diagonal pairs. These are separate paths.
    witness=[]
    for t in range(1,6):
        x=1+2**l*t;xs=orbit(x,l)
        assert tuple(y%2 for y in xs[:-1])==w and xs[-1]%M==x%M
        assert len(set(xs))==len(xs)
        witness.append([x,xs[-1]])
    assert len({a%M for a,b in witness})==M
    stats['diagonal_counterexample']=dict(word='10101010',modulus=5,starts_and_ends=witness)
    print(json.dumps(stats,indent=2))

if __name__=='__main__':main()
