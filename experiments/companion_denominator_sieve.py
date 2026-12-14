#!/usr/bin/env python3
"""Exact finite companion-denominator exclusion; see research/Companion-denominator-sieve.md.

A capped orbit that has not been excluded is reported UNRESOLVED, not rejected.
No conjecture about termination of general 3n+r orbits is used.
"""
import argparse
from collections import Counter
from math import gcd
import json


def step(n, r):
    return (3*n+r)//2 if n%2 else n//2


def verify_small_scalar_cycles():
    assert 97**5 < 2**8 * 32**5
    longest = 0
    for n in range(1, 32):
        a = n
        for i in range(1000):
            if a == 1:
                longest = max(longest, i)
                break
            a = step(a, 1)
        else:
            raise AssertionError(f'uncertified small scalar seed {n}')
    return longest


def sieve(limit, budget):
    counts = Counter(dict(seeds=0, below_minimum=0, other_cycle=0,
                          frequency=0, nonintegral_complement=0,
                          integral_complement=0, unresolved=0))
    failures, survivors = [], []
    max_steps = max_bits = denominators = 0
    for r in range(1, limit+1, 2):
        if r%3 == 0:
            continue
        denominators += 1
        for a in range(1, r, 2):
            # The left side divided by a^3 decreases with a.
            if (3*a+r)**3 <= 256*a**3:
                break
            if gcd(a, 3*r) != 1:
                continue
            counts['seeds'] += 1
            n = a
            seen = {a}
            word = []
            for i in range(1, budget+1):
                b = n%2
                word.append(b)
                n = step(n, r)
                max_steps = max(max_steps, i)
                max_bits = max(max_bits, n.bit_length())
                if n < a:
                    counts['below_minimum'] += 1
                    break
                if n in seen:
                    if n != a:
                        counts['other_cycle'] += 1
                        break
                    k, t = len(word), sum(word)
                    if 8*t >= 3*k or 3**(k-t) >= 2**k:
                        counts['frequency'] += 1
                        break
                    H = 0
                    for j, bit in enumerate(word):
                        if not bit:
                            H = 3*H + 2**j
                    D = 2**k - 3**(k-t)
                    rec = dict(r=r, a=a, k=k, t=t, H=H, D=D)
                    if H%D:
                        counts['nonintegral_complement'] += 1
                        survivors.append(rec)
                        break
                    counts['integral_complement'] += 1
                    failures.append(dict(rec, reason='integral_complement'))
                    break
                seen.add(n)
            else:
                counts['unresolved'] += 1
                failures.append(dict(r=r, a=a, reason='step_budget'))
    assert sum(v for key,v in counts.items() if key!='seeds') == counts['seeds']
    return dict(denominator_limit=limit, per_seed_step_budget=budget,
                admissible_denominators=denominators, **counts,
                max_observed_steps=max_steps, max_observed_numerator_bits=max_bits,
                frequency_surviving_nonintegral_complements=survivors,
                failures=failures,
                certified_exclusion=not failures)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--limit', type=int, default=10000)
    parser.add_argument('--budget', type=int, default=3000)
    args = parser.parse_args()
    if args.limit < 1 or args.budget < 1:
        parser.error('positive limit and budget required')
    result = sieve(args.limit, args.budget)
    result['small_scalar_max_steps'] = verify_small_scalar_cycles()
    print(json.dumps(result, indent=2))
    if not result['certified_exclusion']:
        raise SystemExit(1)
