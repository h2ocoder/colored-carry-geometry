"""Exact start-height/start-residue/endpoint-residue distributions."""
from fractions import Fraction
import json
from math import comb

from fixed_count_cuts import critical
from prefix_barrier_cuts import floor_counts, counts
from prime_cuts import path

if not __debug__:
    raise RuntimeError("Enable assertions")


def census(n, s, m=5, q=1, bins=8):
    lower = floor_counts(n, s)
    z = 2**n
    slope = 3**s
    inverse = -q*pow(slope, -1, z) % z
    scale = pow(m, -1, z)
    words = [0]*(m*m*bins)
    checked = 0

    def generate(i, t, c):
        nonlocal checked
        if i == n:
            assert t == s
            x = inverse*c % z
            y, rem = divmod(slope*x+q*c, z)
            assert x > 0 and rem == 0
            assert (y % 3 == 0) == (q % 3 == 0)
            if s > critical_count:
                assert x % 2
            u = scale*x % z
            delta, rem = divmod(m*u-x, z)
            assert rem == 0 and 0 <= delta < m and (x+delta*z) % m == 0
            if n <= 16 or x % 2047 == 1:
                values = path(x, n, q)
                assert values[-1] == y and sum(v % 2 for v in values[:-1]) == s
                if s > critical_count:
                    assert min(values) == x
                checked += 1
            words[(bins*x//z*m+x % m)*m + y % m] += 1
            return
        if t >= lower[i+1] and t+n-i-1 >= s:
            generate(i+1, t, c)
        if t < s and t+1 >= lower[i+1]:
            generate(i+1, t+1, 3*c+2**i)

    critical_count = critical(n)
    generate(0, 0, 0)
    total = sum(words)
    assert total*n >= comb(n, s) and total == sum(counts(n, s, m))
    width = len(words)
    return dict(n=n, s=s, Q=q, M=m, bins=bins, total=total, direct_checks=checked,
                missing=words.count(0), smallest=min(words), largest=max(words),
                total_variation=str(Fraction(sum(abs(width*v-total) for v in words),
                                             2*width*total)))


if __name__ == "__main__":
    rows = [census(n, critical(n)+add) for n in (8, 12, 16, 20, 24, 28) for add in (0, 1)]
    rows += [census(20, critical(20)+1, m=7, q=q) for q in (3, 5)]
    print(json.dumps(rows, indent=2))
