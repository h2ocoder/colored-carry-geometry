"""Exact costs of observing the shortened Collatz map through odd moduli."""
from collections import Counter
from math import gcd
import json

if not __debug__:
    raise RuntimeError("Enable assertions")


def step(x, q=1):
    return (3*x+q)//2 if x & 1 else x//2


def path(x, n, q=1):
    xs = [x]
    for _ in range(n):
        xs.append(step(xs[-1], q))
    return xs


def mask(trace, m, q):
    return sum(1 << i for i, r in enumerate(trace[:-1]) if (2*r+q) % m == 0)


def census(q, m, n):
    # One seed in each class modulo m*2^n. Group independently by full
    # trace, retaining the actual parity words, not just their number.
    groups = {}
    for x in range(1, (m << n)+1):
        xs = path(x, n, q)
        trace = tuple(t % m for t in xs)
        w = sum((t & 1) << i for i, t in enumerate(xs[:-1]))
        groups.setdefault(trace, []).append(w)
    counts = Counter()
    avg = 0
    mass = 0
    weighted = 0
    for trace, words in groups.items():
        holes = mask(trace, m, q)
        b = holes.bit_count()
        counts[b] += 1
        assert len(words) == len(set(words)) == 2**b
        assert all(((w ^ words[0]) & ~holes) == 0 for w in words)
        avg += b*len(words)
        # Independent Bernoulli weight 16/25 on the word, uniform initial residue.
        s = (words[0] & ~holes).bit_count()
        mu = sum(16**w.bit_count() * 9**(n-w.bit_count()) for w in words)
        assert mu == 25**b * 16**s * 9**(n-b-s)
        mass += mu
        weighted += b*mu
    assert mass == m*25**n
    if gcd(3, m) == 1:
        assert avg == (n << n) and weighted == n*25**n
    return dict(Q=q, M=m, steps=n, seeds=m << n, traces=len(groups),
                blind_counts=dict(sorted(counts.items())),
                mean_blind_fair=[avg, m << n], mean_blind_tilt=[weighted, mass])


def observation(x, n):
    xs = path(x, n)
    assert len(set(xs)) == n+1
    moduli = (3, 5, 7, 11, 13, 35, 385)
    masks = {}
    rows = []
    for m in moduli:
        trace = [t % m for t in xs]
        b = mask(trace, m, 1)
        masks[m] = b
        # Decode from residues only. At an ambiguity choose zero.
        decoded = []
        for i, (a, c) in enumerate(zip(trace, trace[1:])):
            possible = [e for e in (0, 1) if (3**e*a+e-2*c) % m == 0]
            assert xs[i] & 1 in possible
            assert len(possible) == 1+((b >> i) & 1)
            decoded.append(possible[0])
        if not b:
            assert decoded == [a & 1 for a in xs[:-1]]
        rows.append(dict(modulus=m, blind=b.bit_count(), words=2**b.bit_count()))
    assert masks[35] == masks[5] & masks[7]
    assert masks[385] == masks[35] & masks[11]
    # The initial residue by itself leaves both parities possible.
    assert x % 385 == (x+385) % 385 and x % 2 != (x+385) % 2
    # For every lag compare parity distance to the observed distance.
    tests = 0
    for d in range(1, n):
        for m in moduli:
            splits = mismatches = invisible = 0
            for i in range(n-d):
                visible = (xs[i]-xs[i+d]) % m != 0
                after = (xs[i+1]-xs[i+d+1]) % m != 0
                mismatch = xs[i] % 2 != xs[i+d] % 2
                if mismatch and not visible and not after:
                    assert (masks[m] >> i) & 1
                    invisible += 1
                splits += visible
                mismatches += mismatch
            splits += int((xs[n-d]-xs[n]) % m != 0)
            assert mismatches <= 2*splits+invisible
            tests += 1
    return dict(seed=x, steps=n, end=xs[-1], observations=rows, lag_tests=tests,
                blind_35=[i for i in range(n) if (masks[35] >> i) & 1],
                blind_385=[i for i in range(n) if (masks[385] >> i) & 1])


def repeated():
    for a in range(1, 400, 2):
        xs = path((5**a-1)//2, 2)
        z = [2*t+1 for t in xs]
        assert len(set(z)) == (2 if a == 1 else 3)
        assert 4*z[2] == 3*z[0]+5
        assert gcd(z[0], z[2]) == 5
    return dict(odd_exponents=200, distinct_triples=199, last=399, common_factor=5)


if __name__ == "__main__":
    print(json.dumps(dict(census=[census(q, m, 10) for q in (1, 5)
                                  for m in (3, 5, 7, 9, 11, 25, 35, 105)],
                          examples=[observation(27, 70), observation(192751, 108),
                                    observation(837799, 329)], repeated=repeated()), indent=2))
