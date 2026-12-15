"""Finite checks for Coarse-CRT.md. Standard library only.

The random samples use exact arithmetic over a finite grid. The uniform
circle argument and asymptotic subrank bounds are separate paper proofs.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd
from random import Random


def edge(x,mods):
    return tuple(x%m for m in mods)


def labels(x,mods):
    a,b,c = mods
    P = a*b*c
    D = max(mods)
    return tuple(D*((x-1)*pow(P//m,-1,m)%m)//m for m in mods)


def cell(e,D):
    return tuple((4*v//D,v%2) for v in e)


def grouped(xs,mods):
    assert all(gcd(a,b)==1 for a,b in combinations(mods,2))
    D = max(mods)
    P = mods[0]*mods[1]*mods[2]
    assert all(1 <= x <= P//D for x in xs)
    E = [labels(x,mods) for x in xs]
    for u,v in combinations(range(3),2):
        assert len(set((e[u],e[v]) for e in E))==len(E)
    for j,m in enumerate(mods):
        assert len(set(labels(x,mods)[j] for x in range(1,m+1)))==m
    buckets = defaultdict(list)
    for e in E:
        assert sum(e)%D in {0,D-1}
        buckets[cell(e,D)].append(e)
    for subset in buckets.values():
        assert len({sum(e) for e in subset})==1
    assert len(buckets)<=512
    return E,buckets


def degree(E):
    return max(max(Counter(col).values()) for col in zip(*E))


def induced(E,F):
    if not F:
        return True
    support = [set(col) for col in zip(*F)]
    return (all(len(U)==len(F) for U in support) and
            set(F)=={e for e in E if all(v in U for v,U in zip(e,support))})


def sample(E,subset,rng):
    h = sum(subset[0])
    Q = max(8,2*degree(subset))
    # A small progression-free set, not optimized for size.
    P = [s for s in range((Q+2)//3) if all(z in "01" for z in base3(s))]
    assert all(a==b==c or a+b!=2*c for a,b,c in product(P,repeat=3))
    R = 65537
    lam,alpha,beta = [rng.randrange(R) for _ in range(3)]

    def arc(v,scale):
        for s in P:
            d = (Q*v-scale*s*R)%(Q*R)
            if 16*min(d,Q*R-d) < scale*R:
                return s
        return None

    live = []
    for u,v,w in subset:
        a,b,c = arc(lam*u+alpha,1),arc(lam*v+beta,1),arc(lam*(h-w)+alpha+beta,2)
        if None not in (a,b,c):
            assert a==b==c
            live.append((u,v,w))
    hist = [Counter(col) for col in zip(*live)]
    isolated = [e for e in live if all(hist[i][v]==1 for i,v in enumerate(e))]
    assert induced(E,isolated)
    return len(live),len(isolated)


def base3(x):
    out = ""
    while x:
        out += str(x%3)
        x //= 3
    return out


def counterexample():
    x=7
    path=[]
    while x not in path:
        path.append(x)
        x=(3*x+1)//2 if x%2 else x//2
    mods=(8,9,7)
    I,J=(7,11,20,4,2),(11,17,20,10,2)
    assert all(x in path for x in I+J)
    EI,EJ=([edge(x,mods) for x in xs] for xs in (I,J))
    hist = lambda E: [sorted(Counter(col).values()) for col in zip(*E)]
    assert hist(EI)==hist(EJ)==[[1,1,1,2],[1,1,3],[1,1,1,2]]
    assert induced(EI,[edge(x,mods) for x in (7,4,2)])
    assert induced(EJ,[edge(x,mods) for x in (11,17)])
    assert all(b==2 or c==3 for a,b,c in EJ)
    # h_2(3/8)+5/8 < log_2(3), and (3/8) log_2 3 < 5/8.
    assert 8**8*2**5 < 3**11*5**5 and 3**3<2**5
    return path


def main():
    print("Witness trajectory:",counterexample())
    rows=classes=tests=hits=isolated=0
    rng=Random(3721)
    for mods in ((4,3,5),(8,9,7),(16,27,17),(32,27,35),(64,81,77),
                 (128,81,125),(256,243,251)):
        H = min(a*b for a,b in combinations(mods,2))
        full=list(range(1,H+1))
        for xs in (full,rng.sample(full,max(1,H//3))):
            E,buckets=grouped(xs,mods)
            rows += len(E)
            classes += len(buckets)
            F=max(buckets.values(),key=len)
            for _ in range(1000 if H<=1000 else 100):
                live,k=sample(E,F,rng)
                tests+=1
                hits+=live
                isolated+=k
    assert isolated>0
    print("CRT rows, occupied cells:",rows,classes)
    print("Hash trials, surviving edges, isolated edges:",tests,hits,isolated)


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    main()

