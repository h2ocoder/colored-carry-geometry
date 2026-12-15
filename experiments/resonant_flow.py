"""Finite tests for Resonant-flow.md. Python 3, assertions enabled."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd
from functools import lru_cache

@lru_cache(None)
def coeff(w):
    s = c = 0
    for j, a in enumerate(w):
        if a:
            c = 3*c + 2**j
            s += 1
    d = 2**len(w) - 3**s
    h = 2**(len(w)-s) * 3**s
    assert 0 <= c < h
    return d,c,h

def orbit(w,r,m):
    out = [r]
    for a in w:
        r = (3**a*r+a)*((m+1)//2)%m
        out.append(r)
    return out

def starts(w,m):
    d,c,_ = coeff(w)
    g = gcd(m,d)
    if c%g:
        return ()
    q = m//g
    return range(c//g*pow(d//g,-1,q)%q,m,q)

count = Counter()
cases = Counter()

def tests(w,m,r):
    n = len(w)
    path = orbit(w,r,m)
    assert path[-1] == r
    occ = defaultdict(dict)
    for i,(x,a) in enumerate(zip(path,w)):
        occ[x][a] = i
    branches = [x for x in occ if len(occ[x]) == 2]
    b = len(branches)
    E = sum(map(len,occ.values()))
    assert len(occ)+b == E
    _,_,h = coeff(w)
    count['walks'] += 1
    if h*h<=m**3:
        assert b<=2
        count['large_modulus'] += 1
        count['large_branching'] += int(b>0)
    if 4*h**3<=m**4:
        assert b<=1
        count['stricter_test'] += 1
    if not b:
        return
    hstar = 1
    for options in occ.values():
        for a in options:
            hstar *= (2+a)
    assert hstar > m and 2**(n-E)*m < h
    count['support_bound'] += 1
    if b<3:
        return
    # Check each selected three-vertex multigraph, using the last
    # occurrence of each bit at those three vertices.
    for triple in combinations(branches,3):
        idx = sorted(i for x in triple for i in occ[x].values())
        arrows = defaultdict(list)
        for i,j in zip(idx,idx[1:]+[idx[0]+n]):
            arrows[path[i],path[j%n]].append((w+w)[i:j])
        loops = sum(x==y for x,y in arrows)
        if loops==0:
            key = 'parallel' if len(arrows)==3 else 'opposite'
        else:
            key = 'loops_'+str(loops)
        cases[key] += 1
        assert h*h>m**3
        if loops==3:
            for (u,v),words in arrows.items():
                if u==v: continue
                A, B, P = arrows[u,u][0], arrows[v,v][0], words[0]
                da,ca,ha=coeff(A)
                db,cb,hb=coeff(B)
                dp,cp,hp=coeff(P)
                t=(3**sum(P)*ca+cp*da)*db-2**len(P)*cb*da
                assert t == (-coeff(A+P+B)[1]+2**len(B)*coeff(A+P)[1]
                             +3**sum(A)*coeff(P+B)[1]-3**sum(A)*2**len(B)*cp)
                assert t%2==1 and t%m==0 and abs(t)<2*ha*hb*hp
                count['transfer_tests'] += 1

def main():
    for n in range(1,12):
        for w in product((0,1),repeat=n):
            d,c,h=coeff(w)
            for m in range(5,72,2):
                if m%3==0: continue
                for r in starts(w,m):
                    tests(w,m,r)
            if d>1 and c:
                assert bool(starts(w,d)) == (c%d==0)
                count['resonant_words'] += 1
                if c%d==0:
                    x=c//d
                    initial=x
                    for a in w:
                        assert x%2==a
                        x=(3**a*x+a)//2
                    assert x==initial
                    count['integral_words'] += 1
    assert len(cases)==5 and count['large_branching'] and count['transfer_tests']
    assert orbit((1,0,1,0),4,7)==[4,3,5,1,4]
    print(dict(sorted(count.items())))
    print(dict(sorted(cases.items())))

if __name__ == '__main__':
    if not __debug__: raise SystemExit('Enable assertions')
    main()
