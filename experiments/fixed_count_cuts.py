"""Exact fixed-count Fourier digit tests, residue histograms and gcd laws."""
from collections import Counter
from fractions import Fraction
from itertools import product
import json
from math import comb, gcd
from window_divisors import carry, closure

if not __debug__:
    raise RuntimeError("Enable assertions")


def digit_paths(limit):
    checked = paths = 0
    largest = 0
    for m in range(5, limit+1):
        if gcd(m, 6) != 1:
            continue
        length = ((m-1).bit_length()+1)//2
        assert 4**(length-1) < m <= 4**length
        inv = pow(4, -1, m)
        for b in product(range(3), repeat=length):
            found = set()
            paths += 1
            for h0 in range(-(m//2), m//2+1):
                h = h0
                digits = []
                visits = int(13*abs(h) >= m)
                for t in b:
                    g = (3**t*h*inv + m//2) % m - m//2
                    d, rem = divmod(4*g - 3**t*h, m)
                    assert rem == 0 and abs(d) <= 6
                    assert d == 0 or 13*max(abs(h), abs(g)) >= m
                    largest = max(largest, abs(d))
                    visits += int(13*abs(g) >= m)
                    digits.append(d)
                    h = g
                assert tuple(digits) not in found
                found.add(tuple(digits))
                assert bool(any(digits)) == bool(h0)
                assert sum(x != 0 for x in digits) <= 2*visits
                checked += 1
    return dict(moduli_through=limit, count_paths=paths, centered_starts=checked,
                maximum_absolute_digit=largest)


def distributions(m, lengths):
    table = [[1]+[0]*(m-1)]
    rows = []
    for n in range(1, max(lengths)+1):
        dest = [(3*h+pow(2, n-1, m)) % m for h in range(m)]
        nxt = [row[:] for row in table] + [[0]*m]
        for s, row in enumerate(table):
            target = nxt[s+1]
            for a, v in zip(dest, row):
                target[a] += v
        table = nxt
        if n <= 11:
            brute = [[0]*m for _ in table]
            for w in product((0, 1), repeat=n):
                brute[sum(w)][carry(w) % m] += 1
            assert table == brute
        if n in lengths:
            for s in sorted({n//2, critical(n)}):
                row = table[s]
                total = comb(n, s)
                assert sum(row) == total
                error = max(abs(m*v-total) for v in row)
                rows.append(dict(M=m, n=n, s=s, unreachable=row.count(0),
                                 max_relative_error=str(Fraction(error, total)),
                                 ceil_error_times_10power12=(10**12*error+total-1)//total))
    return rows


def critical(n):
    s = 0
    while 3**(s+1) < 2**n:
        s += 1
    return s


def totient(q):
    a, p = q, 2
    while p*p <= q:
        if q % p == 0:
            a -= a//p
            while q % p == 0:
                q //= p
        p += 1
    if q > 1:
        a -= a//q
    return a


def denominators(limit):
    rows = []
    words = 0
    for n in range(2, limit+1):
        hist = [Counter() for _ in range(n+1)]
        for w in product((0, 1), repeat=n):
            if not any(w):
                continue
            s, d, g = closure(w)
            hist[s][d//g] += 1
            words += 1
        for s in range(1, n+1):
            d = abs(2**n-3**s)
            c = hist[s]
            total = comb(n, s)
            assert sum(c.values()) == total
            # TV equals one minus the overlap, including unobserved divisors.
            common = sum(min(d*v, totient(q)*total) for q, v in c.items())
            tv = 1 - Fraction(common, d*total)
            assert 0 <= tv <= 1
            assert tv >= abs(Fraction(c[1], total) - Fraction(1, d))
            if s == critical(n) or (n == limit and s == n//2):
                rows.append(dict(n=n, s=s, D=d, total=total, integral=c[1],
                                 uniform_integral_mass=str(Fraction(1, d)),
                                 total_variation=str(tv), histogram=dict(sorted(c.items()))))
    return dict(nonzero_words=words, examples=rows)


if __name__ == "__main__":
    lengths = (12, 24, 60, 108, 192)
    rows = [r for m in (5, 25, 35, 385, 1001) for r in distributions(m, lengths)]
    print(json.dumps(dict(digits=digit_paths(127), marginals=rows,
                          cycles=denominators(19)), indent=2))
