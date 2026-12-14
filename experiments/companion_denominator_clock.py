#!/usr/bin/env python3
"""Exact tests of the denominator clock in the trivial positive basin.
A seed exceeding the budget is unresolved, never counted as verified.
No third-party dependencies. Run from any directory.
"""
from fractions import Fraction
from math import gcd
import argparse
import json


def step(n):
    return (3*n+1)//2 if n%2 else n//2


def parity(x):
    assert x.denominator%2
    return x.numerator%2


def rational_step(x):
    return (3*x+1)/2 if parity(x) else x/2


def split_three(q):
    e = 0
    while q%3 == 0:
        q //= 3
        e += 1
    return e, q


def general_clock():
    checks = 0
    for q in range(1, 202, 2):
        e, r = split_three(q)
        for a in range(-100, 101):
            if gcd(a, q) != 1:
                continue
            y = Fraction(a, q)
            expected = max(0, e-parity(y)), r
            assert split_three(rational_step(y).denominator) == expected
            checks += 1
    return checks


def test(limit, budget):
    verified = transitions = negative = positive = max_even = 0
    max_seed = None
    unresolved = []
    examples = {}
    for n in range(1, limit+1):
        states = [n]
        while states[-1] not in (1,2) and len(states)-1 < budget:
            states.append(step(states[-1]))
        if states[-1] not in (1,2):
            unresolved.append(n)
            continue
        y = Fraction(3-states[-1])
        even = 0
        for x in reversed(states[:-1]):
            old_y = y
            if x%2:
                y = 2*y
            else:
                y = (2*y-1)/3
                even += 1
            assert y.denominator == 3**even
            assert parity(y) != x%2
            assert rational_step(y) == old_y
            if even:
                assert gcd(y.numerator,3) == 1
            transitions += 1
        assert y.denominator == 3**sum(x%2==0 for x in states[:-1])
        if n > 2:
            assert even > 0 and states[-2:] == [4,2]
        if n >= 2:
            assert n <= 2**(even+1)
        if n not in (1,2,4):
            assert states[-3:] == [8,4,2]
            assert y <= Fraction(-1,9)
            assert (y == Fraction(-1,9)) == (n == 8)
        else:
            assert y > 0
        if y<0: negative += 1
        if y>0: positive += 1
        if even>max_even:
            max_even, max_seed = even, n
        if n in (1,2,3,4,5,7,8,16,27,97,871):
            examples[str(n)] = dict(complement=str(y), even_before_entry=even, entry_steps=len(states)-1)
        verified += 1
    for m in range(1, 501):
        y = Fraction(2**m, 3**(m-1))-1
        assert y.denominator == 3**(m-1)
        assert parity(y) != (2**m)%2
        if m>1:
            assert rational_step(y)==Fraction(2**(m-1),3**(m-2))-1
        else:
            assert rational_step(y)==2
    assert negative + positive == verified # zero complement only for -1
    return dict(limit=limit,budget=budget,verified_seeds=verified,checked_transitions=transitions,
                positive_complements=positive,negative_complements=negative,
                max_even_before_entry=max_even,max_even_seed=max_seed,
                power_of_two_formula_checks=500,general_clock_checks=general_clock(),
                examples=examples,unresolved=unresolved)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--limit',type=int,default=10000)
    parser.add_argument('--budget',type=int,default=2000)
    args=parser.parse_args()
    if args.limit<1 or args.budget<1: parser.error('positive limit and budget required')
    result=test(args.limit,args.budget)
    print(json.dumps(result,indent=2))
    if result['unresolved']: raise SystemExit(1)
