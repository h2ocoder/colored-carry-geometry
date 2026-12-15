"""Prime vs index. Finite measurements for the shortened Collatz map, from index 1."""
import json
from math import isqrt
from collections import Counter


def primes():
    cap = 16_000_000
    isprime = bytearray([1])*(cap+1)
    isprime[0:2] = bytes(2)
    for p in range(2, isqrt(cap)+1):
        if isprime[p]:
            isprime[p*p::p] = bytes((cap-p*p)//p+1)
    ps = [0] + [p for p in range(cap+1) if isprime[p]][:1_000_000]
    assert ps[1:] and ps[1:5] == [2, 3, 5, 7] and ps[-1] == 15485863
    return isprime, ps


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def path(x, cap):
    first = {}
    for i in range(cap+1):
        if x in first:
            break
        first[x] = i
        x = step(x)
    return first


def indicators(n, p, cap):
    a, b = path(n, cap), path(p, cap)
    return min(((max(i, b[x]), i, b[x], x) for x, i in a.items() if x in b),
               default=None)


def check_ratio(n, p, i, j):
    # All assertions are exact. A,B are the two words' homogeneous multipliers.
    x, y, a, b = n, p, 1, 1
    for _ in range(i):
        if x & 1:
            a *= 3
        x = step(x)
    for _ in range(j):
        if y & 1:
            b *= 3
        y = step(y)
    assert x == y
    # For any l-step word the normalized carry sum C/3^s < 2^l.
    assert 0 <= (x<<i)-a*n < (a<<i)
    assert 0 <= (y<<j)-b*p < (b<<j)
    assert abs((a*n<<j)-(b*p<<i)) < (max(a, b) << (i+j))


def main():
    isprime, ps = primes()
    covered = {a*pow(2, j, 4095) % 4095 for a in [361, 743] for j in range(12)}
    census = {}
    for limit in [1000, 10000, 100000, 1000000]:
        counts = Counter()
        totals = Counter()
        for i in range(1, limit+1):
            categories = ['all', 'odd' if i % 2 else 'even']
            if isprime[i]:
                categories.append('prime')
            for cat in categories:
                totals[cat] += 1
                counts[cat] += ps[i] % 4095 in covered
        census[limit] = {cat: [counts[cat], totals[cat]] for cat in sorted(totals)}
    examples = []
    for n in (2, 3, 4, 5, 6, 12, 37, 102, 157, 6344):
        p = ps[n]
        meet = indicators(n, p, 1000)
        assert meet
        h, i, j, state = meet
        assert not indicators(n, p, h-1)
        check_ratio(n, p, i, j)
        examples.append(dict(n=n, p=p, index_time=i, prime_time=j, first_common=state))
    assert ps[12] == 37 and ps[37] == 157 and ps[157] == 919
    assert ps[102] == 557 and ps[6344] == 63317
    assert indicators(157, 919, 1000) == (77, 19, 77, 20)
    assert indicators(102, 557, 1000) == (17, 5, 17, 29)
    # Use an integer horizon d = floor(log2 n). Multiples below have no rounding.
    rows = []
    audits = 0
    for lo, hi in [(1000, 2000), (10000, 20000), (100000, 200000), (500000, 1000000)]:
        counts = [0]*4
        prime_counts = [0]*4
        primes_seen = 0
        for n in range(lo, hi):
            d = n.bit_length()-1
            p = ps[n]
            primes_seen += isprime[n]
            meet = indicators(n, p, 4*d)
            if meet is None:
                continue
            h, i, j, state = meet
            if n % 97 == 0:
                check_ratio(n, p, i, j)
                audits += 1
            for k in range(1, 5):
                if h <= k*d:
                    counts[k-1] += 1
                    prime_counts[k-1] += isprime[n]
        rows.append(dict(lo=lo, hi_exclusive=hi, pairs=hi-lo, common_by_kd=counts,
                         prime_indices=primes_seen, common_by_kd_prime_indices=prime_counts))
    print(json.dumps(dict(coverage_by_index=census, examples=examples,
                          horizon_multipliers=[1, 2, 3, 4], meeting_grid=rows,
                          sampled_ratio_assertions=audits), indent=2))


if __name__ == '__main__':
    main()
