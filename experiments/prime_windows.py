"""Carry primes shared between positions in short windows, exact integer tests."""
from collections import Counter
from functools import lru_cache
from math import gcd, prod
from prime_cuts import path, step
import json

if not __debug__:
    raise RuntimeError("Enable assertions")


@lru_cache(maxsize=None)
def factors(n):
    assert n > 0 and n % 2
    out = set()
    d = 3
    while d*d <= n:
        if n % d == 0:
            out.add(d)
            while n % d == 0:
                n //= d
        d += 2
    if n > 1:
        out.add(n)
    return frozenset(out)


def dictionaries(L):
    # The word of L-1 input parities fixes every connecting gap carry.
    largest = (0,)
    collisions = 0
    for w in range(1 << (L-1)):
        choices = [set() for _ in range(L)]
        powers = [1]*L
        for i in range(L):
            c = 0
            for j in range(i+1, L):
                c = (3 if (w >> (j-1)) & 1 else 1)*c + 2**(j-i-1)
                assert 2**(j-i)-1 <= c <= 3**(j-i)-2**(j-i)
                collisions += 1
                for a in (i, j):
                    powers[a] *= c
                    choices[a].update(factors(c))
        for i, s in enumerate(choices):
            assert powers[i] <= 3**(L*(L-1)//2)
            assert powers[i] % prod(s) == 0
            record = len(s), w, i, sorted(s)
            largest = max(largest, record)
    return dict(length=L, words=1 << (L-1), pairs=collisions,
                maximum=largest[0], word_lsb_first=largest[1], position=largest[2],
                possible_shared_primes=largest[3])


def direct(q, seeds):
    pairs = blocks = positions = total = eligible = 0
    S = {3, 5, 7, 11, 13, 17, 19, 23, 29, 31}
    for x in seeds:
        xs = path(x, 12, q)
        z = [2*a+q for a in xs]
        cost = 1
        for j, y in enumerate(z):
            cost *= prod(factors(y) & S)
            budget = prod(S)
            for a in range(j+1):
                for b in range(a):
                    budget *= q*(3**(a-b)-2**(a-b))
            assert cost <= budget
            blocks += 1
        # Combine all shared prime factors, even when the same modulus
        # occurs in many different pairs. Verify the gap identity directly.
        possible = [set() for _ in z]
        shared = [set() for _ in z]
        for i, y in enumerate(z):
            a, c = 1, 0
            for j in range(i+1, len(z)):
                d = j-i
                r = 3 if xs[j-1] & 1 else 1
                c, a = r*c + 2**(d-1), r*a
                assert (z[j] << d) == a*y+q*c
                g = gcd(y, z[j])
                assert q*c % g == 0 and 1 <= g <= q*(3**d-2**d)
                for u in (i, j):
                    possible[u].update(factors(q*c))
                    shared[u].update(factors(g))
                pairs += 1
        for j, y in enumerate(z):
            positions += 1
            assert shared[j] <= possible[j]
            if not factors(y)-shared[j]:
                assert factors(y) <= possible[j]
                total += 1
        if len(set(xs)) == len(z):
            eligible += 1
    return dict(Q=q, seeds=len(seeds), distinct_histories=eligible, pairs=pairs,
                product_checks=blocks, positions=positions, no_exclusive_prime=total)


def windows(seed, L):
    # Use every distinct state, stopping before the first repeat.
    xs, seen = [], set()
    x = seed
    while x not in seen:
        xs.append(x)
        seen.add(x)
        x = step(x)
    support = [factors(2*y+1) for y in xs]
    bad = large_bad = 0
    witnesses = None
    for i in range(len(xs)-L+1):
        row = support[i:i+L]
        multiplicity = Counter(p for s in row for p in s)
        best = [max((p for p in s if multiplicity[p] == 1), default=1) for s in row]
        if min(best) <= L**2:
            large_bad += 1
        if min(best) == 1:
            bad += 1
        elif witnesses is None:
            witnesses = dict(start=i, primes=best)
    return dict(seed=seed, L=L, windows=len(xs)-L+1, fails=bad,
                fails_with_threshold_L_squared=large_bad, first_success=witnesses)


def triples():
    # Classify first positions with no exclusive prime in length three.
    failures = []
    for x in range(1, 65_537):
        a, b, c = (2*u+1 for u in path(x, 2))
        assert gcd(a, b) == gcd(b, c) == 1
        if not factors(a)-factors(c):
            failures.append(x)
    expected = []
    for p in (3, 5):
        a = 1
        while p**a <= 131_073:
            if p == 3 or a % 2:
                expected.append((p**a-1)//2)
            a += 1
    assert sorted(expected) == failures
    return dict(seeds=65_536, failing_starts=failures)


if __name__ == "__main__":
    print(json.dumps(dict(triples=triples(),
                          all_words=[dictionaries(L) for L in (3, 6, 9, 12, 14)],
                          direct=[direct(q, range(1, 2049)) for q in (1, 3, 5)],
                          windows=[windows(x, L) for x in (27, 192751, 837799)
                                   for L in (3, 6, 9, 12)]), indent=2))
