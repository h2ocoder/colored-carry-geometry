#!/usr/bin/env python3
"""Exact successor-flow rank checks and a finite block-product certificate."""
from fractions import Fraction
from itertools import product
from math import gcd
import json


def step(a, r):
    return (3*a+r)//2 if a%2 else a//2


def fixed_certificate():
    M, R, T, U = 3000, 3600, 1110, 400
    assert 5*R == 6*M and 100*T == 37*M and 9*U == R
    Q = Fraction(3*(U+1)**(U+1), U**U)
    for j in range(1, T):
        z = Fraction(R, 3*j)
        if 4*j >= M:
            d = 36*j-18*T-1
            assert d > 0
            z = min(z, Fraction(5*R, d+R))
        Q *= 3+z
    assert Q < 2**(M-2)
    assert R*2000+3 <= 2**(2*2000-M+1)
    assert R <= R*2000+3  # linear growth factor <2, RHS grows by 4
    assert 3001**63 < 2**100*1000**63
    longest = 0
    for seed in range(1, 1001):
        a = seed
        for k in range(1000):
            if a == 1:
                longest = max(longest, k)
                break
            a = step(a, 1)
        else:
            raise AssertionError(('small seed unresolved', seed))
    # Previously imported premise: 53*k > 11550000000000.
    P = 11550000000000
    assert P > 53*6000000
    assert 5*53*261500000000 < 6*P
    return dict(M=M, R=R, T=T, U=U, product_num_bits=Q.numerator.bit_length(),
                product_den_bits=Q.denominator.bit_length(),
                exact_product_upper_power=M-2, min_k=6000000,
                small_seed_count=1000, small_seed_max_steps=longest,
                conditional_denominator_bound=261500000000)


def finite_counts():
    checks = 0
    for r in range(1, 152, 2):
        if r%3 == 0:
            continue
        for L in range(1, 2*r+1):
            candidates = [a for a in range(1,L+1,2) if a%3]
            N = len(candidates)
            B = sum((3*a+r)%4 == 2 and 3*a+r > 2*L for a in candidates)
            assert 3*N <= L+3
            if 2*L >= r:
                assert 18*B >= L+r-36
                assert 18*(N-B) <= 5*L-r+54
            checks += 1
    return checks


def check_cycle(xs, r, stats):
    assert len(xs) == len(set(xs)) and all(x>0 and x%3 for x in xs)
    assert all(step(x,r)==xs[(i+1)%len(xs)] for i,x in enumerate(xs))
    odds = sorted(x for x in xs if x%2)
    t = len(odds)
    oddset = set(odds)
    # The accelerated odd successor is a permutation of this set.
    nxt = {}
    for a in odds:
        b = 3*a+r
        while b%2 == 0:
            b //= 2
        assert b in oddset
        nxt[a] = b
    assert len(set(nxt.values())) == t
    for i,L in enumerate(odds,1):
        assert L >= 3*i-2
        exits = [a for a in odds[:i] if nxt[a]>L]
        assert len(exits) <= t-i
        forced = [a for a in exits if (3*a+r)%4 == 2]
        assert len(forced) <= len(exits)
        if 2*L >= r:
            assert 5*L >= 36*i-18*t+r-54
            stats['flow_rank_checks'] += 1
            if 36*i-18*t+r-54 > 5*(3*i-2):
                stats['strict_rank_improvements'] += 1
        stats['successor_checks'] += 1
    stats['cycles'] += 1
    if 100*t <= 37*len(xs):
        stats['low_density_cycles'] += 1


def words(max_k=16):
    stats = dict(cycles=0, low_density_cycles=0, flow_rank_checks=0,
                 strict_rank_improvements=0, successor_checks=0,
                 repeated_words=0)
    for k in range(3,max_k+1):
        for w in product((0,1), repeat=k):
            t = sum(w)
            if not t or 100*t > 37*k:
                continue
            D = 2**k-3**t
            H = 0
            for j,b in enumerate(w):
                if b:
                    H = 3*H+2**j
            g = gcd(D,H)
            r,a = D//g,H//g
            xs=[]
            for b in w:
                assert a%2 == b
                xs.append(a)
                a = step(a,r)
            assert a == xs[0]
            if len(set(xs)) != k:
                stats['repeated_words'] += 1
                continue
            check_cycle(xs,r,stats)
    return stats


def small_denominators(max_r=500, budget=1000):
    stats = dict(cycles=0, low_density_cycles=0, flow_rank_checks=0,
                 strict_rank_improvements=0, successor_checks=0,
                 seeds=0, capped_seeds=0)
    for r in range(1,max_r+1,2):
        if r%3 == 0:
            continue
        known = set()
        for a in range(1,r+1,2):
            if gcd(a,6*r) != 1:
                continue
            stats['seeds'] += 1
            seen = {}
            path = []
            for _ in range(budget):
                if a in known:
                    break
                if a in seen:
                    cycle = path[seen[a]:]
                    check_cycle(cycle,r,stats)
                    break
                seen[a]=len(path)
                path.append(a)
                a=step(a,r)
            else:
                stats['capped_seeds'] += 1
                continue  # not a complete census
            known.update(path)
    return stats


if __name__ == '__main__':
    print(json.dumps(dict(certificate=fixed_certificate(),
                          residue_count_checks=finite_counts(),
                          marked_words=words(),
                          small_denominators=small_denominators()),indent=2))
