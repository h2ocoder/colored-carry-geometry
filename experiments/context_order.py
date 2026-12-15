"""Exact check on the binary de Bruijn graph of order three. Python 3.9+."""
from itertools import combinations
from math import gcd
from rotation_gap import order, carry


def circuits():
    # Start at the least vertex to enumerate once up to rotation.
    for root in range(8):
        def walk(path):
            for c in (0,1):
                v = (2*path[-1]+c)%8
                if v==root:
                    yield path
                elif v>root and v not in path:
                    yield from walk(path+(v,))
        yield from walk((root,))


def word(path):
    return ''.join(str(v//4) for v in path)


def clock(path):
    return 2**len(path)-3**sum(x//4 for x in path)


def path_products(path, start):
    i = path.index(start)
    z = path[i:]+path[:i]
    B = A = 1
    out = {}
    for v in z:
        out[v]=(A,B)
        B *= 2
        A *= 3**(v//4)
    return out


def compatible_modulus(u,v):
    common = set(u)&set(v)
    anchor = min(common)
    f = path_products(u,anchor)
    g = path_products(v,anchor)
    d = gcd(clock(u),clock(v))
    for x in common:
        A,B = f[x]
        a,b = g[x]
        d = gcd(d,A*b-a*B)
    return d


def check():
    cs=list(circuits())
    assert len(cs)==len(set(cs))==19
    nontrivial=[]
    pairs=shared=0
    for u,v in combinations(cs,2):
        if set(u).isdisjoint(v):
            continue
        pairs+=1
        shared+=gcd(clock(u),clock(v))>1
        h=compatible_modulus(u,v)
        if h>1:
            nontrivial.append((word(u),word(v),h))
    assert nontrivial==[('001','00111',5)]
    print('circuits',len(cs),'intersecting pairs',pairs,'shared clock divisors',shared)
    print('compatible',nontrivial)
    for W in ['001','00111']:
        w=tuple(map(int,W))
        assert 2**len(w)-3**sum(w)==5
        print(W,'carry',carry(w))
    # With a common denominator dividing 5, write the integer numerator at
    # a block boundary in fifths as 4*l. The two fixed points give 1<l<19.
    assert all((27*l+95)%32 for l in range(2,19))
    w=tuple(map(int,'00100111'))
    D=2**len(w)-3**sum(w)
    C=carry(w)
    delta=C-carry(w[3:]+w[:3])
    print('example D, Q, order of gap',D,order(D,C),order(D,delta))
    assert order(D,C)==5*order(D,delta)>5


if __name__=='__main__':
    if not __debug__: raise SystemExit('Enable assertions')
    check()
