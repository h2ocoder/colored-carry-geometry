"""Exact, dependency-free checks for the prime power and parity results.

Run from the repository root with python3 experiments/prime_power_bits.py.
"""
from collections import Counter
from itertools import product
from math import prod, isqrt
import json

RULES = ((3, 1), (3, -1), (5, 1), (7, 1))


def v2(n):
    assert n
    return (n & -n).bit_length() - 1


def shortened(x, a, b):
    return (a*x+b)//2 if x & 1 else x//2


def odd_step(x, a=3, b=1):
    y = a*x + b
    e = v2(y)
    return y >> e, e


def trace(x, a, b, count):
    bits = []
    for _ in range(count):
        bits.append(str(x & 1))
        x = shortened(x, a, b)
    return ''.join(bits)


def match(A, B, t):
    assert A != B and A % 2 and B % 2 and t > 0
    return v2(A-B) if t % 2 else v2(A*A-B*B) + v2(t) - 1


def primes_through(n):
    sieve = bytearray([1]) * (n+1)
    sieve[0:2] = b'\0\0'
    for p in range(2, isqrt(n)+1):
        if sieve[p]:
            sieve[p*p::p] = bytes(1 + (n-p*p)//p)
    return [p for p, ok in enumerate(sieve) if ok]


def check_pair(A, B, t, m):
    x, y = m*A**t, m*B**t
    k = match(A, B, t)
    assert v2(x-y) == k
    for a, b in RULES:
        left, right = trace(x, a, b, k+1), trace(y, a, b, k+1)
        assert left[:k] == right[:k] and left[k] != right[k]
    return k


def check_tree(p, q, depth):
    # Even carry counts j=2i. Each extra bit of i selects a branch.
    A = p*p
    size = 1 << depth
    N = 2*size
    d = v2(A*A-q*q)
    xs = [A**(N-2*i) * q**(2*i) for i in range(size)]
    low = {x % (1 << d) for x in xs}
    assert len(low) == 1 and len({x % (1 << (d+depth)) for x in xs}) == size
    for a, b in RULES:
        paths = [trace(x, a, b, d+depth) for x in xs]
        assert len({w[:d] for w in paths}) == 1
        assert len({w[d:] for w in paths}) == size
    return {'p': p, 'q': q, 'fixed_steps': d, 'continuations_per_rule': size}


def check_past(p, q, a, b, r, depth):
    # Preserve r incoming counts. The backward counts are those of the
    # first sample, chosen recursively since each multiplier is prime.
    L = (a-1)*a**(r-1)
    A, B = p*p, q
    d = match(A, B, L)
    count = 1 << depth
    N = L*count
    # Pick incoming counts from a fixed modular representative, then
    # explicitly reconstruct all odd predecessors.
    xs = [A**(N-L*i)*B**(L*i) for i in range(count)]
    past = []
    for _ in range(r):
        f = next(f for f in range(1, 2*a+1)
                 if (2**f*xs[0]-b) % a == 0 and (2**f*xs[0]-b) % (a*a) != 0)
        y = (2**f*xs[0]-b)//a
        past.append(f)
        xs[0] = y
    for f in reversed(past):
        xs[0], observed = odd_step(xs[0], a, b)
        assert f == observed
    assert xs[0] == A**N
    for x in xs:
        for f in past:
            y, remainder = divmod((x << f)-b, a)
            assert not remainder and y > 0 and y % 2 and odd_step(y, a, b) == (x, f)
            x = y
    paths = {trace(x, a, b, d+depth) for x in xs}
    assert len({w[:d] for w in paths}) == 1 and len(paths) == count
    return {'rule': [a, b], 'incoming_newest_first': past,
            'fixed_steps': d, 'continuations': count}


def main():
    primes = primes_through(120000)
    selected = [p for p in primes if 2 < p < 10000]
    assert len(selected) == 1228 and len(primes) >= max(selected)
    one, two = Counter(), Counter()
    tests = 0
    exponents = [1, 2, 3, 4, 6, 8, 12, 16, 32, 64, 128]
    for p in selected:
        q = primes[p-1]
        one[match(p*p, q, 1)] += 1
        two[match(p*p, q, 2)] += 1
        for t in exponents:
            check_pair(p*p, q, t, 3**9 * 23**7)
            tests += 1
    # Multiple distinct high powers, including cancellations of low bits.
    mixed = 0
    for pp in [(3, 5, 13), (7, 17, 37), (19, 23, 97), (13, 29, 41)]:
        for exps in product([1, 2, 3, 8, 16], repeat=3):
            A = prod(p**(2*r) for p, r in zip(pp, exps))
            B = prod(primes[p-1]**r for p, r in zip(pp, exps))
            for t in (1, 2, 4, 16):
                d = check_pair(A, B, t, 1)
                depths = [match(p*p, primes[p-1], r*t) for p, r in zip(pp, exps)]
                assert d >= min(depths)
                assert (d == min(depths)) == bool(depths.count(min(depths)) % 2)
                mixed += 1
    # Number of consecutive e=2 steps at high perfect powers.
    for u in list(range(3, 100, 2)) + [13**3 * 19**5 * 29**7]:
        for h in range(1, 11):
            n = u**(2**h)
            j = (v2(n-1)-1)//2
            assert j >= (h+1)//2
            x = n
            for _ in range(j):
                x, e = odd_step(x)
                assert e == 2
            assert x == 1 + 3**j * ((n-1) >> (2*j))
            assert odd_step(x)[1] != 2
    return {'odd_primes_under_10000': len(selected),
            'maps': RULES, 'single_prime_comparisons': tests*len(RULES),
            'mixed_power_comparisons': mixed*len(RULES),
            'matches_t1': dict(sorted(one.items())), 'matches_t2': dict(sorted(two.items())),
            'p13': [[t, match(169, 41, t)] for t in exponents],
            'binary_trees': [check_tree(p, primes[p-1], 7) for p in (3, 7, 13, 29, 43, 97)],
            'same_past': [check_past(13, 41, a, b, 2, 4) for a, b in RULES]}


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(main(), indent=2))
