"""Exact algebra checks for the repeat-compressed determinant gap.
No numerical estimate of the ineffective S-unit constant is attempted.
"""
import math
import random
import json
import sys

def affine(w):
    n=d=1; c=0
    for j in w:
        nj=3**j; dj=2**(j+1)
        c=nj*c+(3**(j-1)-2**(j-1))*d
        n*=nj; d*=dj
    return n,d,c

def carry_terms(w):
    # Each term signed integer 2,3-unit. Exactly one odd term.
    n,d,c=affine(w)
    pre=1; rest=n; terms=[]
    for j in w:
        rest//=3**j
        terms += [pre*rest*3**(j-1),-pre*rest*2**(j-1)]
        pre*=2**(j+1)
    assert sum(terms)==c
    assert [x for x in terms if x%2]==[n//3]
    return terms

def sparse_terms(w):
    n,d,c=affine(w)
    p=1; q=n; terms=[n//3]
    for j in w[:-1]:
        p*=2**(j+1); q//=3**j
        terms.append(p*q//12)
    terms.append(-d//4)
    assert sum(terms)==c
    valuations=[(abs(x)&-abs(x)).bit_length()-1 for x in terms]
    assert len(set(valuations))==len(valuations)
    return terms

def expanded(blocks):
    n=d=1; c=0
    for w,t in blocks:
        ni,di,ci=affine(w)
        nt,dt=ni**t,di**t
        ct=ci*((nt-dt)//(ni-di))
        c=nt*c+ct*d; n*=nt; d*=dt
    return n,d,c

def product_terms(factors):
    ts=[1]
    for n,d in factors:
        ts=[a*b for a in ts for b in (n,-d)]
    return ts

def qcarry_terms(blocks, all_blocks, offset):
    fact=[affine(w)[:2] for w,t in all_blocks]
    P=math.prod(n for n,d in fact)
    Q=math.prod(n-d for n,d in fact)
    N,D,c=expanded(blocks)
    terms=[]; ep=N
    for i,(w,t) in enumerate(blocks):
        n,d=affine(w)[:2]
        nxt=(ep//(n**t))*(d**t)
        qs=product_terms(fact[:offset+i]+fact[offset+i+1:])
        for e in (ep,-nxt):
            for q in qs:
                terms.extend(e*q*ct for ct in carry_terms(w))
        ep=nxt
    assert ep==D and sum(terms)==Q*c
    assert [x for x in terms if x%2]==[P*N//3]
    return terms,P,Q

def first_positive(N,D,c,cp):
    # g cancels in the sign of Delta.
    lo,hi=0,1
    while 4**hi*D*cp<=3**hi*N*c: hi*=2
    while hi-lo>1:
        m=(hi+lo)//2
        if 4**m*D*cp>3**m*N*c:hi=m
        else:lo=m
    return hi

def words(S,r):
    if r==1:
        if S>=2: yield (S,)
        return
    for a in range(2,S-2*(r-1)+1):
        for w in words(S-a,r-1):
            yield (a,)+w

def check_compression(blocks,other):
    N,D,c=expanded(blocks); Np,Dp,cp=expanded(other)
    assert N==Np and D==Dp
    if c==cp:return None
    alls=blocks+other
    x,P,Q=qcarry_terms(blocks,alls,0)
    xp,Pp,Qp=qcarry_terms(other,alls,len(blocks))
    assert P==Pp and Q==Qp and 0<Q<P<=N*N
    v=first_positive(N,D,c,cp); A=3**v; B=4**v
    L=B*D*cp-A*N*c
    assert L>0 and 3**24*A**6>N
    ts=[B*D*a for a in xp]+[-A*N*a for a in x]
    assert sum(ts)==Q*L
    assert [a for a in ts if a%2]==[-A*N*N*P//3]
    g=math.gcd(c,cp)
    return dict(terms=len(ts),odd_steps_exponent=(sum(sum(w)*t for w,t in blocks)),v=v,small=L<=g*g,divisible=(g*g)%L==0)

def compression_checks():
    rng=random.Random(419037)
    count=small=divisible=termsmax=Smax=0
    for i in range(250):
        # Bounded number of heterogeneous base motifs, arbitrary labels and powers.
        r=rng.randint(2,4)
        blocks=[(tuple(rng.randint(2,31) for _ in range(rng.randint(1,3))),rng.randint(1,14)) for _ in range(r)]
        other=blocks[::-1]
        z=check_compression(blocks,other)
        if z is None:continue
        count+=1; small+=z['small'];divisible+=z['divisible']; termsmax=max(termsmax,z['terms']); Smax=max(Smax,z['odd_steps_exponent'])
    return dict(distinct_pairs=count,positive_determinants_at_most_g_squared=small,divisibility_candidates=divisible,max_expanded_term_count=termsmax,max_odd_count=Smax)

def single_cut(w,i,d):
    # w contains (a,b+d), move d labels to the first of the pair.
    a,b=w[i],w[i+1]
    assert b-d>=2 and d>=1
    wp=w[:i]+(a+d,b-d)+w[i+2:]
    compressed=w[:i]+(a,b-d)+w[i+2:]
    N,D,c=affine(w)
    Np,Dp,cp=affine(wp)
    nc,dc,cc=affine(compressed)
    H=3**d-2**d
    g=math.gcd(c,cp)
    assert N==Np and D==Dp and c!=cp
    assert g==math.gcd(H,cc) and g*g<N
    return N,D,c,cp,g

def exact_window_checks():
    rng=random.Random(121183)
    windows=blocks_checked=raw_runs=determinant_pivots=0
    for _ in range(80):
        b=rng.randint(2,4)
        motifs=[]; others=[]; vs=[]
        for i in range(b):
            bs=[(tuple(rng.randint(2,8) for _ in range(rng.randint(1,3))),rng.randint(1,4))
                for _ in range(rng.randint(1,3))]
            motifs.append(bs);others.append(bs[::-1]);vs.append(rng.randint(1,4))
        labels=[]
        for bs,v in zip(motifs,vs):
            for w,t in bs:labels.extend(w*t)
            labels.extend([1]*v)
        Ntot,Dtot,Ctot=affine(labels)
        y=(-Ctot*pow(Ntot,-1,Dtot))%Dtot or Dtot
        start=y
        for bs,os,v in zip(motifs,others,vs):
            N,D,c=expanded(bs);Np,Dp,cp=expanded(os)
            assert (N,D)==(Np,Dp)
            allbs=bs+os
            ct,P,Q=qcarry_terms(bs,allbs,0)
            cpt,_,_=qcarry_terms(os,allbs,len(bs))
            ts=[Dtot*a for a in cpt]+[-Ntot*a for a in ct]
            assert sum(ts)==Q*(Dtot*cp-Ntot*c)
            assert [a for a in ts if a%2]==[-Ntot*N*P//3]
            determinant_pivots+=1
            for w,t in bs:
                n,d,c0=affine(w);g=math.gcd(c0,n-d);m=c0//g;q=(n-d)//g
                orig=y; raw=6*y+1
                for j in w*t:
                    nj=3**j;dj=2**(j+1);cj=3**(j-1)-2**(j-1)
                    num=nj*y+cj
                    assert num%dj==0
                    y=num//dj
                    k=0
                    while raw%2:raw=(3*raw+1)//2;k+=1
                    assert k==j and raw==2*(6*y+1)
                    raw//=2;raw_runs+=1
                # Exact shift identity and logarithmic-height bookkeeping.
                assert (q*orig+m)%(d**t)==0
                assert q*orig+m<=n*(orig+1)
                S=sum(w);F=2*3**len(w)+1;G=1+2*F
                assert 2**S <= (6*orig+2)**(3**len(w))
                assert 2**(t*S) <= (6*orig+2)**F
                assert 6*y+2 <= (6*orig+2)**G
                blocks_checked+=1
            assert y%(4**v)==0
            for _ in range(v):
                raw=6*y+1
                assert y%4==0
                y=3*y//4
                assert (3*raw+1)//4==6*y+1
                raw_runs+=1
        assert Dtot*y==Ntot*start+Ctot
        windows+=1
    return dict(open_windows=windows,repeated_blocks_checked=blocks_checked,raw_runs=raw_runs,
                multistretch_determinant_pivots=determinant_pivots)

def run(max_s):
    sparse=single=pair=small=0; max_g=0
    for S in range(2,21):
        for r in range(1,S//2+1):
            for w in words(S,r):
                sparse_terms(w); sparse+=1
                for i in range(r-1):
                    for d in range(1,w[i+1]-1):
                        single_cut(w,i,d); single+=1
    for S in range(4,max_s+1):
        for a in range(2,S-1):
            for b in range(a+1,S-1):
                N,D,c,cp,g=single_cut((a,S-a),0,b-a)
                pair+=1; max_g=max(max_g,g)
                for x,y in ((c,cp),(cp,c)):
                    v=first_positive(N,D,x,y)
                    L=4**v*D*y-3**v*N*x
                    assert L>0
                    small+=L<=g*g
    return dict(sparse_carry_words=sparse,all_label_count_single_cut_checks=single,
                two_label_S_cutoff=max_s,two_label_unordered_pairs=pair,two_label_ordered_determinants=2*pair,
                two_label_gcd_max=str(max_g),determinants_at_most_g_squared=small,compression=compression_checks(),open_window_checks=exact_window_checks())

if __name__=='__main__':
    print(json.dumps(run(int(sys.argv[1]) if len(sys.argv)>1 else 100),indent=2))
