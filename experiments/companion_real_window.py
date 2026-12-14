#!/usr/bin/env python3
"""Exact checks of the real companion window, restricted to the trivial basin."""
from fractions import Fraction
import argparse
import json


def T(x):
    return (3*x+1)//2 if x%2 else x//2


def complement_back(x, y):
    return 2*y if x%2 else (2*y-1)/3


def core(x):
    while x%2 == 0:
        x //= 2
    return x


def expected_window(n):
    return (core(n)==1 and n>=8) or core(n) in (3, 5)


def verify_seeds(limit, budget):
    cache = {1: Fraction(2), 2: Fraction(1)}
    unresolved = []
    windows = 0
    transitions = 0
    for n in range(1, limit+1):
        x = n
        path = []
        seen = set()
        while x not in cache and x not in seen and len(path)<budget:
            seen.add(x)
            path.append(x)
            x = T(x)
        if x not in cache:
            unresolved.append(n)
            continue
        y = cache[x]
        for x in reversed(path):
            y = complement_back(x,y)
            cache[x] = y
            transitions += 1
        y = cache[n]
        assert (-1 < y < 0) == expected_window(n), (n,y)
        assert y != -1
        windows += int(-1 < y < 0)
    return dict(limit=limit, budget=budget, resolved=limit-len(unresolved),
                unresolved=unresolved, in_negative_unit_window=windows,
                cached_transitions=transitions)


def verify_families(max_j):
    rows = []
    for j in range(1,max_j+1):
        m = 3**(j-1)
        x = 2**m
        y = Fraction(2**m,3**(m-1))-1
        assert (x+1) % (3**j) == 0
        n = x
        v = y
        for _ in range(j):
            assert n%3 == 2
            p = (2*n-1)//3
            assert p>0 and p%2==1 and T(p)==n
            n = p
            v *= 2
        assert n == 2**j*(x+1)//3**j-1
        assert v == 2**j*y
        z = n
        for _ in range(j):
            z = T(z)
        assert z==x
        if j>=3:
            assert v < -2**(j-1)
        rows.append(dict(j=j,m=m,seed_bits=n.bit_length(),
                         companion_floor=v.numerator//v.denominator))
    return rows


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--limit',type=int,default=50000)
    p.add_argument('--budget',type=int,default=2000)
    p.add_argument('--max-j',type=int,default=9)
    args=p.parse_args()
    out = dict(seeds=verify_seeds(args.limit,args.budget),
               explicit_families=verify_families(args.max_j))
    print(json.dumps(out,indent=2))
    if out['seeds']['unresolved']:
        raise SystemExit(1)
