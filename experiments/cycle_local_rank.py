"""Exact finite tests for research/Cycle-local-rank.md, standard Python 3.

One bit per odd state records a quadratic nonresidue. A full binary
column rank certificate proves independence modulo rational squares.
"""
from collections import Counter
from itertools import combinations
from math import gcd, isqrt, prod
import json


def primes_to(n):
    flags = bytearray(b'\1') * (n + 1)
    for p in range(2, isqrt(n) + 1):
        if flags[p]:
            flags[p*p::p] = bytes((n - p*p)//p + 1)
    return [i for i in range(2, n + 1) if flags[i]]


PRIMES = primes_to(10000)


def smooth_part(d):
    b = 1
    for p in PRIMES:
        while d % p == 0:
            b *= p
            d //= p
    return b


def additive(e):
    c, a = 0, 0
    for h in e:
        c = 3*c + (1 << a)
        a += h
    return c


def switches(s, n):
    e = [n*(j+1)//s - n*j//s for j in range(s)]
    pos = [i for i in range(s-1) if e[i:i+2] == [1, 2]]
    assert len(pos) == 2*s - n and len(pos) >= 2
    w = [2**(n*i//s + 1)*3**(s-2-i) for i in pos]
    for j, (u, v) in enumerate(zip(pos, pos[1:])):
        assert 2 <= v-u <= 3
        assert w[j]*2**(n*v//s - n*u//s) == w[j+1]*3**(v-u)
    return e, pos, w


def orbit(e, c, d):
    g = gcd(c, d)
    x, q = c//g, d//g
    values = []
    for h in e:
        assert x % 2 and gcd(x, q) == 1
        assert q < x < 10000*q
        values.append(x)
        x, rem = divmod(3*x + q, 1 << h)
        assert rem == 0
    assert x == values[0] and len(set(values)) == len(e)
    assert q > 10000 and smooth_part(q) == 1
    for i, a in enumerate(values):
        assert additive(e[i:]+e[:i]) == g*a
    return values, q


def symbol_rank(values, q):
    basis = {}
    witness = []
    for p in PRIMES[2:]:
        if q % p == 0 or any(a % p == 0 for a in values):
            continue
        # a/q and a*q represent the same square class.
        row = sum(1 << j for j, a in enumerate(values)
                  if pow(a*q, (p-1)//2, p) == p-1)
        while row:
            i = row.bit_length()-1
            if i not in basis:
                basis[i] = row
                witness.append(p)
                break
            row ^= basis[i]
        if len(basis) == len(values):
            break
    return len(basis), witness


def private_nonsquares(values):
    total = prod(values)
    count = 0
    for x in values:
        rest = total//x
        u = x
        while (g := gcd(u, rest)) != 1:
            u //= g
        count += int(isqrt(u)**2 != u)
    return count


def run(s, n, exhaustive):
    assert gcd(s, n) == 1 and 2**(n-1) < 3**s < 2**n
    d = 2**n - 3**s
    b = smooth_part(d)
    base, pos, w = switches(s, n)
    c0 = additive(base)
    hist, ranks, private = Counter(), Counter(), Counter()
    example = None
    for mask in range(1 << len(w)):
        e = base.copy()
        c = c0
        for j, i in enumerate(pos):
            if (mask >> j) & 1:
                e[i:i+2] = [2, 1]
                c += w[j]
        assert c == additive(e)
        hist[c % b] += 1
        if c % b:
            continue
        values, q = orbit(e, c, d)
        rank, witness = symbol_rank(values, q)
        ranks[rank] += 1
        a = private_nonsquares(values)
        private[a] += 1
        if rank == s and example is None:
            example = dict(mask=mask, word=''.join(map(str, e)), numerator=values[0],
                           denominator=q, min_num=min(values), max_num=max(values),
                           private_nonsquares=a, symbol_primes=witness)
            if not exhaustive:
                break
    assert example is not None
    return dict(s=s, N=n, D=d, B=b, switches=len(w), exhaustive=exhaustive,
                masks_tested=sum(hist.values()), cancelled=hist[0],
                counts_per_residue=[min(hist[i] for i in range(b)), max(hist.values())],
                certified_symbol_ranks=dict(sorted(ranks.items())),
                private_counts=dict(sorted(private.items())), example=example)


def integer_obstruction():
    """Enclose all starting values and compute the full residue set at slot zero."""
    s, n = 181, 287
    base, pos, weights = switches(s, n)
    d = 2**n - 3**s
    lower_c = additive(base)
    upper_c = lower_c + sum(weights)
    assert upper_c == additive([3-x if j in pos or j-1 in pos else x
                                for j, x in enumerate(base)])
    lo, hi = (lower_c+d-1)//d, upper_c//d
    modulus = 1024
    inv = pow(d, -1, modulus)
    residues = {lower_c*inv % modulus}
    for w in weights:
        residues = residues | {(x + w*inv) % modulus for x in residues}
    assert lo <= hi < modulus and all(x % modulus not in residues for x in range(lo, hi+1))
    return dict(s=s, N=n, switches=len(weights), assignments=2**len(weights),
                integer_range=[lo, hi], modulus=modulus, residues=sorted(residues),
                active_offsets=[i for i, w in zip(pos, weights) if w % modulus])


def lattice_check():
    # Consecutive convergents 65/41 and 19/12 are on opposite sides.
    a, b, u, v = 65, 41, 19, 12
    assert a*v-b*u == 1 and 2**a > 3**b and 2**u < 3**v
    k0 = 12
    rows = []
    for k in range(2*k0, 3*k0+1):
        for l in range(k0//2, k0+1):
            if gcd(k, l) > 1:
                continue
            s, n = k*b-l*v, k*a-l*u
            assert gcd(s, n) == 1
            rows.append((k, l, 2**n - 3**s))
    shared = 0
    for (k, l, d), (h, j, f) in combinations(rows, 2):
        m = gcd(d, f)
        if m == 1:
            continue
        shared += 1
        det = abs(k*j-l*h)
        assert pow(2, det, m) == pow(3, det, m) == 1
        # Enumerate the subgroup and check the index bound itself.
        group = {1}
        stack = [1]
        while stack:
            x = stack.pop()
            for y in ((2*x) % m, (3*x) % m):
                if y not in group:
                    stack.append(y)
                    group.add(y)
        assert det % len(group) == 0
        assert len(group) >= sum(1 for i in range(m.bit_length()) for j in range(m.bit_length())
                                 if 2**i * 3**j < m)
    assert shared
    return dict(primitive_pairs=len(rows), comparisons=len(rows)*(len(rows)-1)//2,
                pairs_sharing_a_divisor=shared)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    print(json.dumps(dict(cutoff=10000, lattice=lattice_check(),
                          obstruction=integer_obstruction(),
                          cycles=[run(22, 35, True), run(43, 69, True),
                                  run(181, 287, False)]), indent=2))
