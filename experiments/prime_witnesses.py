"""Finite checks for the candidate list and overlap in Prime-witness-count.md.

Exact integer products represent sums of logarithms. We fix t=log(16)
and select all odd slots for the local identities, independent of the
asymptotic proof's eligibility thresholds.
"""
from collections import Counter, defaultdict
from itertools import combinations
import json
from math import gcd, isqrt, prod

CAP = 16
SLOTS = 10
STARTS = 1 << 16


def step(x):
    return (3*x+1)//2 if x % 2 else x//2


def large_powers(n):
    """Return (prime, full power) pairs, dropping factors 2 and 3."""
    assert n > 0
    for p in (2, 3):
        while n % p == 0:
            n //= p
    p = 5
    while p*p <= n:
        power = 1
        while n % p == 0:
            n //= p
            power *= p
        if power > 1:
            yield p, power
        p += 2
    if n > 1:
        yield n, n


def levels(p, full):
    # exp(lambda_{p,a}) is numerator/denominator. Include only positive weights.
    previous = 1
    while previous < min(full, CAP):
        yield p*previous, min(CAP, p*previous), previous
        previous *= p


def candidate_list(word):
    candidates = {}
    num, den = 1, 1
    for u, odd in enumerate(word):
        if not odd:
            continue
        carry = 0
        for v in range(u+1, SLOTS):
            if word[v-1]:
                carry = 3*carry + 2**(v-u-1)
            assert 0 < carry <= 3**(v-u)-2**(v-u)
            if not word[v]:
                continue
            for p, full in large_powers(carry):
                for power, a, b in levels(p, full):
                    candidates[u, v, p, power] = (a, b)
                    num *= a
                    den *= b
    assert num <= den*3**((SLOTS**3-SLOTS)//6)
    return candidates


def check_window(values, candidates, pivot):
    x = values[pivot]
    z = prod(full for _, full in large_powers(x) if full <= CAP**2)
    A = x//z
    marks = defaultdict(list)
    for j, y in enumerate(values):
        if not y % 2:
            continue
        for p, full in large_powers(y):
            numerator, denominator = 1, 1
            for power, a, b in levels(p, full):
                marks[p, power].append(j)
                numerator *= a
                denominator *= b
            assert numerator == min(CAP, full)*denominator
    entries = {}
    for (p, power), places in marks.items():
        for u, v in combinations(places, 2):
            key = u, v, p, power
            assert key in candidates and gcd(values[u], values[v]) % power == 0
            if A % p:
                entries[key] = len(places)
    return A, z, entries


def check_overlap(left, right, candidates):
    z, a = left
    other, b = right
    diff = abs(z-other)
    assert diff > 0
    shared = a.keys() & b.keys()
    if not shared:
        return 0, 1, 0
    highest = defaultdict(int)
    pair_counts = Counter()
    for u, v, p, power in shared:
        assert diff % power == 0
        highest[p] = max(highest[p], power)
        pair_counts[p, power] += 1
        count = pair_counts[p, power]
        key = u, v, p, power
        assert 2*count <= a[key]*b[key]
    modulus = prod(highest.values())
    assert diff % modulus == 0
    # Sum of shared weights is at most log(modulus) even for partial levels.
    num, den = 1, 1
    seen = set()
    for key in shared:
        level = key[2:]
        if level not in seen:
            n, d = candidates[key]
            num *= n
            den *= d
            seen.add(level)
    assert num <= den*modulus
    return len(shared), modulus, len(highest)


def prime_example():
    def matches(n):
        for i, odd in enumerate((1, 1, 1, 0, 0, 1, 1, 0, 1, 1)):
            if n % 2 != odd:
                return False
            if i in (1, 5, 8) and n % 5:
                return False
            if i in (6, 9) and n % 7:
                return False
            n = step(n)
        return True

    modulus = (1 << SLOTS)*5*7
    assert [x for x in range(1, modulus+1) if matches(x)] == [5303]
    limit = 1_000_000
    sieve = bytearray([1])*(limit+1)
    sieve[0:2] = bytes(2)
    for p in range(2, isqrt(limit)+1):
        if sieve[p]:
            sieve[p*p::p] = bytes((limit-p*p)//p+1)
    pairs = []
    index = parity_count = 0
    for x in range(2, limit+1):
        if sieve[x]:
            index += 1
            parity_count += int(x % (1 << SLOTS) == 5303 % (1 << SLOTS))
            if matches(x):
                assert x % modulus == 5303
                pairs.append([x, index])
    assert pairs[:2] == [[5303, 703], [41143, 4305]]
    return dict(limit=limit, modulus=modulus, residue=5303,
                primes_with_word=parity_count, matching_prime_and_index=pairs)


def main():
    classes = defaultdict(list)
    for n in range(1, STARTS+1):
        row = [n]
        while len(row) < SLOTS:
            row.append(step(row[-1]))
        word = tuple(x % 2 for x in row)
        classes[word].append(row)
    assert len(classes) == 2**SLOTS
    out = Counter()
    best = None
    for word, rows in classes.items():
        if not any(word):
            continue
        candidates = candidate_list(word)
        out['candidate_coordinates'] += len(candidates)
        slots = [j for j, odd in enumerate(word) if odd]
        pivot = slots[len(slots)//2]
        buckets = defaultdict(list)
        for row in rows:
            A, z, entries = check_window(row, candidates, pivot)
            out['windows_with_odd_slot'] += 1
            out['kept_pair_coordinates'] += len(entries)
            buckets[A].append((row[0], (z, entries)))
        for A, bucket in buckets.items():
            for (x, left), (y, right) in combinations(bucket, 2):
                out['pairs_checked'] += 1
                count, modulus, distinct = check_overlap(left, right, candidates)
                if not count:
                    continue
                out['pairs_sharing_witness'] += 1
                out['pairs_sharing_multiple_primes'] += int(distinct >= 2)
                if best is None or modulus > best['modulus']:
                    best = dict(starts=[x, y], pivot=pivot, A=A, z=[left[0], right[0]],
                                modulus=modulus, shared_coordinates=count,
                                shared_primes=distinct)
    assert out['pairs_sharing_witness'] > 0
    print(json.dumps(dict(starts=STARTS, slots=SLOTS, exp_t=CAP,
                          parity_classes=len(classes), counts=dict(out), example=best,
                          prime_example=prime_example()), indent=2))


if __name__ == '__main__':
    main()
