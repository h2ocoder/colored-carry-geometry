"""Exact checks for Trace-period-lattice.md; Python 3.9+, assertions on."""
from collections import Counter
from itertools import product
from math import gcd, lcm
from random import Random
import json


def strip6(x):
    x = abs(x)
    if not x:
        return 0
    for p in (2, 3):
        while x % p == 0:
            x //= p
    return x


def factors(x):
    out = {}
    p = 2
    while p*p <= x:
        while x % p == 0:
            out[p] = out.get(p, 0)+1
            x //= p
        p += 1
    if x > 1:
        out[x] = 1
    return out


def step(x, q=1):
    return (3*x+q)//2 if x%2 else x//2


def gap_carry(w):
    C = 0
    for j, a in enumerate(w):
        C = (1+2*a)*C+(1<<j)
    return C


def cycle(w):
    H = 0
    for j, a in enumerate(w):
        if a:
            H = 3*H+(1<<j)
    D = (1<<len(w))-3**sum(w)
    g = gcd(H, D)
    q, x = D//g, H//g
    xs = []
    for a in w:
        assert x > 0 and x%2 == a and gcd(x,q) == 1
        xs.append(x)
        x = step(x,q)
    assert x == xs[0] and len(set(xs)) == len(w)
    return xs,q,D


def check_cycle(w,stats):
    n = len(w)
    xs,q,D = cycle(w)
    stats['primitive_rational_cycles'] += 1
    stats['integral_cycles'] += q == 1
    w2,xx = w+w,xs+xs
    L = min(xs)
    i0 = xs.index(L)
    G = {n:0}
    divs = [d for d in range(1,n+1) if n%d == 0]
    for d in range(1,n):
        diffs = [xx[i+d]-xs[i] for i in range(n)]
        conflicts = [i for i in range(n) if w[i] != w2[i+d]]
        r = len(conflicts)
        assert r > 0 and r%2 == 0
        g = strip6(gcd(*diffs))
        G[d] = g
        assert gcd(g,q) == 1
        assert g == strip6(gcd(diffs[0],*(2*xs[i]+q for i in conflicts)))
        stats['cycle_lags'] += 1
        stats['nontrivial_cycle_lags'] += g>1
        for i in conflicts:
            C = gap_carry(w2[i:i+d])
            assert (1<<d)*(2*xx[i+d]+q) == 3**sum(w2[i:i+d])*(2*xs[i]+q)+q*C
            assert (2*xs[i]+q)%g == (2*xx[i+d]+q)%g == C%g == 0
            stats['cycle_lag_carries'] += 1
        for i,j in zip(conflicts, conflicts[1:]+[conflicts[0]+n]):
            t = j-i
            C = gap_carry(w2[i:j])
            assert C%g == 0 and g <= C <= 3**t-2**t
            stats['cyclic_gap_checks'] += 1
        assert g <= 3**(n//r)-2**(n//r)
        S = [sum(w2[i:i+d]) for i in range(n)]
        s = min(S)
        assert n*s <= d*sum(w)
        i = next(i for i in range(n) if S[i]==s+1 and w[i]==1 and w2[i+d]==0)
        C = gap_carry(w2[i:i+d])
        assert C <= (1<<(d-s+1))*3**s-3**s-(1<<d)
        assert g*2**s < (1<<(d+1))*3**s
        y = xx[i0+d]
        h = (max(L,y)+q-1).bit_length()
        assert n <= (2**(r+1)-1)*(h+1)
        assert y*3**sum(w) <= L*3**(r//2)*2**n
        stats['growth_and_min_count_checks'] += 1
    for d in range(1,n+1):
        assert G[d] == G[gcd(d,n)]
        for e in range(1,n+1):
            assert gcd(G[d],G[e]) == G[gcd(d,e)]
            stats['lattice_checks'] += 1
    B = lcm(*(G[n//p] for p in factors(n)))
    assert all(B%G[d] == 0 for d in divs[:-1])
    F = 1
    for p,e in (factors(D)|factors(B)).items():
        for k in range(1,max(factors(D).get(p,0),factors(B).get(p,0))+1):
            m = p**k
            period = next(d for d in divs if all((xx[i+d]-xs[i])%m == 0 for i in range(n)))
            assert (B%m == 0) == (period<n)
            assert (q%p!=0) or period==n
            for d in divs:
                assert (G[d]%m == 0) == (d%period == 0)
            stats['prime_power_periods'] += 1
        eD = factors(D).get(p,0)
        if eD and B%(p**eD):
            F *= p**eD
    assert F%(D//gcd(D,B)) == 0
    stats['closing_components_checks'] += 1
    if gcd(D,B)>1:
        stats['closing_modulus_counterexamples'] += 1
        if 'counterexample' not in stats:
            stats['counterexample'] = dict(word=''.join(map(str,w)),q=q,D=D,B=B,G={str(k):v for k,v in G.items() if k in divs})


def path(x,cap):
    xs,seen=[],set()
    while x not in seen and len(xs)<cap:
        xs.append(x);seen.add(x);x=step(x)
    return xs


def lift(w):
    A,C=1,0
    for j,a in enumerate(w):
        if a:
            A,C=3*A,3*C+(1<<j)
    m=1<<len(w)
    return (-C*pow(A,-1,m))%m or m


def check_path(xs,stats):
    for d in range(1,min(21,len(xs))):
        for i in range(0,len(xs)-d-1,3):
            diff=xs[i+d]-xs[i]
            # Enough to force a conflict without paying any future height.
            ell=abs(diff).bit_length()
            if i+d+ell>=len(xs):
                continue
            diffs=[xs[i+d+j]-xs[i+j] for j in range(ell+1)]
            conflicts=[j for j in range(ell) if (xs[i+j]-xs[i+d+j])%2]
            assert conflicts
            t=conflicts[0]
            assert abs(diff)%(1<<t)==0 and (abs(diff)>>t)%2==1
            g=strip6(gcd(*diffs))
            assert g==strip6(gcd(diff,*(2*xs[i+j]+1 for j in conflicts)))
            for j in conflicts:
                C=gap_carry([x%2 for x in xs[i+j:i+j+d]])
                assert C%g==0 and g<=C<=3**d-2**d
                stats['open_lag_carries'] += 1
            stats['open_windows'] += 1
            if g>1:
                stats['open_nontrivial_content'] += 1
                if g>stats.get('largest_open_content',0):
                    stats['largest_open_content']=g
                    stats['open_witness']=[xs[i],xs[i+d],d,ell,t,g]


def run():
    stats=Counter()
    for n in range(2,15):
        for w in product((0,1),repeat=n):
            s=sum(w)
            if not s or 3**s>=2**n or any(w>=w[d:]+w[:d] for d in range(1,n)):
                continue
            check_cycle(w,stats)
    # Explicit higher-period counterexample to coprimality of D and B.
    for text in ('1000100110001101','100100101100101111'):
        check_cycle(tuple(map(int,text)),stats)
    rng=Random(61215)
    for x in range(1,1601):
        check_path(path(x,300),stats)
    for _ in range(120):
        check_path(path(lift([rng.randrange(2) for _ in range(100)]),180),stats)
    assert stats['integral_cycles']==1 and stats['nontrivial_cycle_lags']>0
    assert stats['open_nontrivial_content']>0 and stats['closing_modulus_counterexamples']>0
    print(json.dumps(dict(stats),indent=2,sort_keys=True))

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    run()
