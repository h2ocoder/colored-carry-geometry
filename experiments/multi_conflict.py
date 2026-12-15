"""Integer tests for Multi-conflict.md. Run with Python 3.9+ and assertions."""
from collections import defaultdict, Counter

def step(x):
    return (3*x+1)//2 if x%2 else x//2

def path(x,n):
    result=[x]
    for _ in range(n):
        result.append(step(result[-1]))
    return result

def gap(xs,m,i,j):
    assert (2*xs[i]+1)%m == (2*xs[j]+1)%m == 0
    t=j-i
    assert t>=1
    s=sum(x%2 for x in xs[i+1:j])
    a=s+xs[i]%2
    C=0
    for k in range(t):
        C=(1+2*(xs[i+k]%2))*C+(1<<k)
    assert 0<C and C%m==0
    # Exact expansion, with the first parity omitted from the additive part.
    assert (1<<t)*(2*xs[j]+1)==3**a*(2*xs[i]+1)+C
    assert C<=2**(t-s+1)*3**s-3**s-2**t
    assert 2*C*min(2*x+1 for x in xs[i+1:j+1])<=t*(1<<t)*(2*xs[j]+1)
    return t,s,a,C//m

def chain(xs,m,hits,stats):
    z=[(2*xs[i]+1)//m for i in hits]
    assert all(y>0 and y%2==1 for y in z)
    gaps=[gap(xs,m,i,j) for i,j in zip(hits,hits[1:])]
    T=0
    A=0
    prod=1
    for g,(t,s,a,r) in enumerate(gaps,1):
        T+=t
        A+=a
        prod*=r
        terms=[3**A*z[0]]
        D=0
        rem=A
        for ti,_,ai,ri in gaps[:g]:
            rem-=ai
            terms.append((1<<D)*3**rem*ri)
            D+=ti
        assert terms[0]%2==1 and all(w>0 for w in terms)
        assert sum(terms)==(1<<T)*z[g]
        # S-content product is at most y_0 times product of carry quotients.
        content=1
        for term in terms:
            for p in (2,3):
                while term%p==0:
                    term//=p
            content*=term
        assert content<=z[0]*prod
        assert 3**sum(v[1] for v in gaps[:g])*z[0]<=(1<<T)*z[g]
        stats["chains"]+=1
        stats["max_g"]=max(stats["max_g"],g)
    return gaps

def run():
    stats=Counter()
    for m in (3,5,7,11,13,25,35,77):
        for x in range(1,3501):
            xs=path(x,48)
            hits=[i for i,v in enumerate(xs) if (2*v+1)%m==0]
            if len(hits)>1:
                chain(xs,m,hits,stats)
                stats["single_paths_with_hits"]+=1
    # Group distinct small seeds by identical residues. Test each pair on
    # six-step traces and, separately, longer traces containing two conflicts.
    for m in (3,5,7,11,25,35):
        for steps in (6,11,15):
            table=defaultdict(list)
            for x in range(1,4097):
                xs=path(x,steps)
                table[tuple(v%m for v in xs)].append(xs)
            for group in table.values():
                for row,xs in enumerate(group):
                    for ys in group[:row]:
                        if xs[-1]==ys[-1]:
                            stats["merged"]+=1
                            continue
                        H=max(max(xs[:-1]),max(ys[:-1]))
                        d=((H-1)//m).bit_length()
                        assert m*(1<<d)>=H and d>0
                        bad=[i for i in range(steps) if xs[i]%2!=ys[i]%2]
                        for j in range(steps-d+1):
                            assert any(j<=i<j+d for i in bad)
                            stats["forced_windows"]+=1
                        if not bad:continue
                        assert bad[0]<d
                        assert all((2*xs[i]+1)%m==(2*ys[i]+1)%m==0 for i in bad)
                        prefix=(xs[0]-ys[0])//m
                        assert prefix%(1<<bad[0])==0 and (prefix>>bad[0])%2==1
                        stats["nonmerged_with_conflicts"]+=1
                        if len(bad)<2:continue
                        gaps=chain(xs,m,bad,stats)
                        for i,j,(t,s,a,r) in zip(bad,bad[1:],gaps):
                            assert t<=d
                            diff=xs[i+1]-ys[i+1]
                            u=diff//(m*(1<<(t-1)))
                            assert u%2==1 and diff==m*(1<<(t-1))*u
                            assert xs[j]-ys[j]==m*3**s*u
                            stats["paired_gaps"]+=1
                        for h in range(1,len(bad)-1):
                            i=bad[h]
                            t0,s0,_,_=gaps[h-1]
                            t,s,a,r=gaps[h]
                            sign=1 if xs[i]%2 else -1
                            u0=sign*(xs[i]-ys[i])//(m*3**s0)
                            U=3**(s0+s+1)*u0
                            assert U%2 and (U-r)%(1<<t)==0
                            stats["middle_congruences"]+=1
    assert min(stats[k] for k in ("chains","single_paths_with_hits","paired_gaps",
               "middle_congruences","forced_windows","nonmerged_with_conflicts"))>0
    for key,value in sorted(stats.items()):print(key,value)

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Enable assertions")
    run()
