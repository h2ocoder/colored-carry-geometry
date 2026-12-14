#!/usr/bin/env python3
"""Exact checks of the distinct-odd-numerator companion period bound.

Enumerate marked primitive periodic words, not integer starting seeds.
No conjecture is used. A successful finite check is not a proof.
"""
import argparse
from fractions import Fraction
from math import comb, gcd, prod
import json


def primitive(w):
    k = len(w)
    return not any(k % d == 0 and w == w[:d] * (k // d)
                   for d in range(1, k // 2 + 1))


def carry(w):
    h = 0
    for i, b in enumerate(w):
        if b == '1':
            h = 3*h + (1 << i)
    return h


def check_inequalities(r, k, odds):
    t = len(odds)
    odds = sorted(odds)
    assert t > 0 and len(set(odds)) == t and 8*t < 3*k
    assert all(z >= 3*i-2 and gcd(z,6) == 1
               for i,z in enumerate(odds, 1))
    A = prod(odds)
    assert prod(3*z+r for z in odds) == (2**k)*A
    u = (r+8)//9
    B = (r+3)*3**(t-1)*comb(t-1+u, t-1)
    assert (2**k) <= B
    # B <= (r+3)*4**(t+u-1), by the binomial theorem.
    # Avoid creating huge powers when their bit lengths suffice.
    exp = 2*(t+u-1)
    if exp < B.bit_length():
        assert B <= (r+3)*(1 << exp)
    # From 8t<3k, (2**k) < (r+3)**4 * 2**(8u-8).
    exp2 = 8*u-8
    if exp2 < k:
        assert (1 << k) < (r+3)**4 * (1 << exp2)
    assert (1 << k) <= (r+3)**t


def check(max_length):
    checked = 0
    by_length = {}
    min_ratio = None
    min_ratio_witness = None
    smallest_denominator = None
    for k in range(3, max_length + 1):
        count = 0
        for v in range(1, 1 << k):
            t = v.bit_count()
            if 8*t >= 3*k:
                continue
            w = format(v, f'0{k}b')
            if not primitive(w):
                continue
            D = 2**k - 3**t
            H = carry(w)
            g = gcd(H, D)
            a, r = H//g, D//g
            assert gcd(r, 6) == 1
            n = a
            odds = []
            seen = set()
            for b in w:
                assert n > 0 and n % 2 == int(b) and n not in seen
                assert gcd(n, 3*r) == 1
                seen.add(n)
                if b == '1':
                    odds.append(n)
                    n = (3*n+r)//2
                else:
                    n //= 2
            assert n == a and len(odds) == t
            odds.sort()
            check_inequalities(r, k, odds)
            ratio = Fraction(r,k)
            if min_ratio is None or ratio < min_ratio:
                min_ratio = ratio
                min_ratio_witness = dict(r=r,k=k,t=t,word=w,min_numerator=odds[0])
            if smallest_denominator is None or r < smallest_denominator:
                smallest_denominator = r
            count += 1
        by_length[k] = count
        checked += count
    return dict(max_length=max_length, checked_marked_primitive_words=checked,
                by_length=by_length, smallest_denominator=smallest_denominator,
                minimum_r_over_k=str(min_ratio), witness=min_ratio_witness)

def check_sieve_summary(path):
    with open(path) as f:
        data = json.load(f)
    if 'frequency_survivors' in data:
        records = data['frequency_survivors']
    else:
        records = [[z[key] for key in ('r','a','k','t')]
                   for z in data['frequency_surviving_nonintegral_complements']]
    for r,a,k,t in records:
        n = a
        odds = []
        seen = set()
        for _ in range(k):
            assert n > 0 and n not in seen and gcd(n,3*r) == 1
            seen.add(n)
            if n%2:
                odds.append(n)
                n = (3*n+r)//2
            else:
                n //= 2
        assert n == a and len(odds) == t
        assert 3**(k-t) < 2**k
        check_inequalities(r,k,odds)
    return len(records)


def external_corollary_constants():
    # External input, NOT verified by this code: >137.5e9 original odd states
    # from Hercher Cor. 29 and Barina's 2^71 verified range.
    R = 245_000_000_000
    U = (R+8)//9
    L = (R+3).bit_length()
    K = 8*(U-1)+4*L
    assert 3**53 > 2**84 and R+3 < 2**38 and L == 38
    assert 53*K < 84*137_500_000_000
    return dict(R=R, U=U, L=L, K=K, upper_53K=53*K,
                lower_84s=84*137_500_000_000)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-length', type=int, default=19)
    parser.add_argument('--sieve-summary')
    args = parser.parse_args()
    result = check(args.max_length)
    if args.sieve_summary:
        result['prior_sieve_cycles_checked'] = check_sieve_summary(args.sieve_summary)
    result['external_corollary_constants'] = external_corollary_constants()
    print(json.dumps(result, indent=2))
