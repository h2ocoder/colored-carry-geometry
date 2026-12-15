"""Return probabilities for a residue trace with independent parity weights.

All calculations before the final scaling to parts per million are exact.
The time index runs from 0 through n-1 for the n blind tests.
"""
from math import gcd
import json

if not __debug__:
    raise RuntimeError("Enable assertions")


def record(m, n, odd, scale):
    assert gcd(m, 6) == 1 and 0 < odd < scale and n > 1
    b = (m-1)//2
    # E and O are permutations. Use their inverses to gather incoming mass.
    e = [2*x % m for x in range(m)]
    o = [(2*x-1)*pow(3, -1, m) % m for x in range(m)]
    even = scale-odd
    u = [1]
    v = [int(x == b) for x in range(m)]
    avoid = [1]*m
    max_error = num = 0
    denom = max_den = 1
    d = 0
    while 3**(d+1) <= m:
        d += 1
    for t in range(1, n+1):
        avoid[b] = 0
        if t == n:
            break
        v = [even*v[a]+odd*v[c] for a, c in zip(e, o)]
        avoid = [even*avoid[a]+odd*avoid[c] for a, c in zip(e, o)]
        u.append(v[b])
        denom *= scale
        assert sum(v) == denom
        if t <= d:
            assert v[b] == 0
        if t == d:
            assert max(v) <= (d+1)*max(odd, even)**d
        num = num*scale + m*v[b]-denom
        if abs(num)*max_den > max_error*m*denom:
            max_error, max_den = abs(num), m*denom
    # Independent renewal calculation of the first visit.
    # P(first hit at t)=f[t]/(m*scale**t), u[t]/scale**t is a return.
    f = []
    first = pair = 0
    for t in range(n):
        f.append(scale**t - sum(f[j]*u[t-j] for j in range(t)))
        assert f[-1] >= 0
        first = first*scale+f[-1]
        pair = pair*scale + (n-t)*u[t] if t else 0
    D = m*denom
    assert sum(avoid) == D-first
    var_num = (n*m-n*n)*denom + 2*m*pair
    assert var_num >= 0
    assert abs(var_num - n*(m-1)*denom)*max_den <= 2*n*m*denom*max_error
    return dict(M=m, steps=n, odd_weight=[odd, scale],
                p_no_blind_ppm=(D-first)*10**6//D,
                variance_over_mean_ppm=var_num*10**6//(n*D),
                max_abs_return_sum_error_ppm=max_error*10**6//max_den,
                certified_zero_return_through=min(d, n-1))


def prime_sample(bound):
    """Finite sample and the separate fixed-modulus limit over starting primes."""
    flag = bytearray([1])*(bound+1)
    flag[:2] = bytes(2)
    for p in range(2, bound+1):
        if p*p > bound:
            break
        if flag[p]:
            flag[p*p::p] = bytes((bound-p*p)//p+1)
    primes = [x for x in range(bound+1) if flag[x]]
    hist = []
    for seed in primes:
        x = seed
        row = []
        for _ in range(108):
            row.append(2*x+1)
            x = (3*x+1)//2 if x & 1 else x//2
        hist.append(row)
    tests = []
    for m in (5, 35, 385, 5005):
        b = (m-1)//2
        e = [2*i % m for i in range(m)]
        o = [(2*i-1)*pow(3, -1, m) % m for i in range(m)]
        v = [int(gcd(i, m) == 1) for i in range(m)]
        phi = sum(v)
        for t in range(108):
            v[b] = 0
            if t in (7, 107):
                n = t+1
                survived = sum(all(z % m for z in row[:n]) for row in hist)
                tests.append(dict(M=m, steps=n, sample_all_resolved=survived,
                                  sample_ppm=10**6*survived//len(primes),
                                  fixed_modulus_limit_ppm=10**6*sum(v)//(phi << (n-2))))
            # At time zero primes are odd except 2. All later bits are
            # fair in the fixed-depth limit over primes in progressions.
            if t == 0:
                v = [v[i] for i in o]
            else:
                v = [v[i]+v[j] for i, j in zip(e, o)]
    return dict(bound=bound, prime_count=len(primes), tests=tests)


if __name__ == "__main__":
    critical = [record(m, m, a, b) for a, b in ((1, 2), (5, 8))
                for m in (5, 35, 125, 385, 1001)]
    fixed = [record(m, 108, 5, 8) for m in (5, 35, 385, 5005)]
    print(json.dumps(dict(critical=critical, fixed=fixed,
                          starting_primes=prime_sample(200_000)), indent=2))
