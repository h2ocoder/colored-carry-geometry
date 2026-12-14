"""Exact scalar and Eisenstein residue experiments. No random sampling."""
from collections import Counter
from itertools import combinations, product
from math import comb
import json

if not __debug__:
    raise RuntimeError('Assertions required')

COLORS = ((1, 0), (0, 1), (-1, -1))


def T(n):
    return (3*n+1)//2 if n % 2 else n//2


def F(x, y):
    u, v = x % 2, y % 2
    if u == v == 0:
        return x//2, y//2
    if u == v:
        u, v = -1, -1
    return (3*x+u)//2, (3*y+v)//2


def advance(row, h, shifts):
    # A row of signed counts, indexed by the projected endpoint.
    M = len(row)
    out = [0]*M
    for i, value in enumerate(row):
        out[i*h % M] += value
        for c in shifts:
            out[(3*i+c)*h % M] += value
    return out


def delta(M):
    return [1, -1]+[0]*(M-2)


def variation(row):
    assert sum(row) == 0
    return sum(abs(x) for x in row)//2


def contrasts(m):
    M, d = 3**m, 2*3**(m-1)
    h = pow(2, -1, M)
    r, s, bad = delta(M), delta(M), delta(M)
    for _ in range(d):
        r = advance(r, h, (1,))
        s = advance(s, h, (1, 1, -2))
        bad = advance(bad, h, (1, 0, -1))
    assert r == s == delta(M)
    # (A^d-I)^(m-1) on a zero-mass vector, tested on
    # f_m = 3*[x=0 mod 3^m] - [x=0 mod 3^(m-1)].
    a = delta(M)
    for _ in range(m-1):
        v = a
        for _ in range(d):
            v = advance(v, h, (1, 0, -1))
        a = [x-y for x,y in zip(v,a)]
    top = 3*a[0]-sum(a[::M//3])
    assert top == 3*d**(m-1)
    v = a
    for _ in range(d):
        v = advance(v, h, (1, 0, -1))
    assert v == a
    return dict(m=m, steps=d, scalar_TV_numerator=variation(r),
                sum_TV_numerator=variation(s), first_coordinate_TV_numerator=variation(bad),
                highest_difference=top)


def fixed_order(m):
    # Distinct colored paths can project to the same correction.
    # For m=3 use a bounded test for s>1. Full ordered lists at m<=2.
    M, d = 3**m, 2*3**(m-1)
    h = pow(2, -1, M)
    lists = paths = 0
    for s in range(1, (d if m <= 2 else 4)+1):
        for colors in product((1,-2), repeat=s):
            counts = Counter()
            for js in combinations(range(d),s):
                b = sum(3**(s-1-i)*2**j*c for i,(j,c) in enumerate(zip(js,colors)))
                counts[b*h**d % M] += 1
            assert sum(counts.values()) == comb(d,s)
            assert all(counts[y] == counts[(y+3**s)%M] for y in range(M))
            if s == 1:
                assert all(counts[y] == (y%3 != 0) for y in range(M))
            lists += 1
            paths += comb(d,s)
    return dict(m=m, ordered_lists=lists, placements=paths)


def masks():
    # Exhaust all primitive linear forms at resolution 9. One pair of
    # projected starts suffices to disprove exact contraction for a bad mask.
    works = fails = 0
    for u,v in product(range(9), repeat=2):
        if u%3 == v%3 == 0:
            continue
        a = delta(9)
        for _ in range(6):
            a = advance(a, 5, (u,v,-u-v))
        if u%3 == v%3:
            assert a == delta(9)
            works += 1
        else:
            assert a != delta(9)
            fails += 1
    return dict(pass_on_pair=works, fail_on_pair=fails)


def crt():
    # Compute rows via actual deterministic starts. Each dyadic word
    # occurs once in a complete odd-modulus progression of dyadic length.
    def scalar_row(r):
        a = [0]*9
        for i in range(64):
            n = r+9*i
            for _ in range(6):
                n = T(n)
            a[n%9] += 1
        return a

    def colored_row(a,b):
        row = Counter()
        for j,k in product(range(64), repeat=2):
            z = (a+9*j,b+9*k)
            for _ in range(6):
                z = F(*z)
            row[z[0]%9,z[1]%9] += 1
        return row

    scalar = [scalar_row(r) for r in range(9)]
    common = [n-(i==0) for i,n in enumerate(scalar[0])]
    assert all(row == [n+(i==r) for i,n in enumerate(common)]
               for r,row in enumerate(scalar))
    assert sum(common)==63 and all((a>0)==(i%3!=0) for i,a in enumerate(common))

    def projected(row,u,v):
        res = [0]*9
        for (x,y),n in row.items():
            res[(u*x+v*y)%9] += n
        return res

    base = colored_row(0,0)
    largest = 0
    for x,y in product(range(9),repeat=2):
        row = colored_row(x,y)
        assert sum(row.values())==4096
        for u,v in ((1,1),(2,-1),(-1,2)):
            a,b = projected(row,u,v), projected(base,u,v)
            assert all(a[j]-b[j] == int(j==(u*x+v*y)%9)-int(j==0) for j in range(9))
        largest = max(largest, sum((row-base).values()))
    assert largest > 1
    return dict(scalar_starts=9*64, colored_starts=81*4096, common_counts_mod_9=common,
                first_coordinate_counterexample=variation([
                    u-v for u,v in zip(projected(base,1,0),projected(colored_row(1,0),1,0))]),
                max_colored_TV_numerator_from_origin=largest)


def mixed():
    # Realize all dyadic lifts modulo M*2^k. No modular randomness.
    M,k = 60,12
    for r in range(M):
        reached = set()
        for j in range(1,2**k+1):
            n = r+M*j
            for _ in range(k):
                n = T(n)
            reached.add(n%M)
        assert {n for n in range(M) if n%3} <= reached
    scalar = M*2**k
    M,k = 12,6
    units = {(a,b) for a,b in product(range(M),repeat=2) if (a+b)%3}
    for x,y in product(range(M),repeat=2):
        reached = set()
        for j,l in product(range(2**k),repeat=2):
            z = (x+M*j,y+M*l)
            for _ in range(k):
                z = F(*z)
            reached.add((z[0]%M,z[1]%M))
        assert units <= reached
    return dict(scalar_mod60_time12=scalar, colored_mod12_time6=(M*2**k)**2)


def finite_support(m, colored):
    # Boolean powers on small cases, start from a singleton.
    M = 3**m
    dim = 2 if colored else 1
    h = pow(2,-1,M)
    shifts = COLORS if colored else ((1,),)
    all_states = list(product(range(M),repeat=dim))
    units = {z for z in all_states if sum(z)%3}
    edges = {z:{tuple(h*t%M for t in z)} | {
        tuple(h*(3*t+c)%M for t,c in zip(z,u)) for u in shifts} for z in all_states}
    actual = 0
    for z in all_states:
        reached = {z}
        for k in range(1,51):
            reached = set().union(*(edges[y] for y in reached))
            expected = units | {tuple(t*h**k%M for t in z)}
            assert reached <= expected
            if reached == expected:
                actual = max(actual,k)
                break
        else:
            raise AssertionError('support horizon too short')
    return dict(m=m, colored=colored, starts=len(all_states), units=len(units),
                max_first_cover=actual)


if __name__=='__main__':
    print(json.dumps(dict(crt=crt(), masks_mod9=masks(), mixed=mixed(), fixed_order=[fixed_order(m) for m in (1,2,3)],
        contrasts=[contrasts(m) for m in range(1,6)],
        support=[finite_support(m,c) for m in (1,2,3) for c in (False,True)]),indent=2))
