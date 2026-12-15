"""Exact Matula checks and finite Fourier samples. Python 3, standard library only."""
import cmath
import itertools
import json
from collections import Counter
from fractions import Fraction
from math import gcd, log, sqrt

BOUND = 1_000_000
HORIZON = 6
THETA = sqrt(2) - 1
Z = cmath.exp(2j * cmath.pi * THETA)


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def sieve(limit):
    # Each prime contributes once at each of its power divisors.
    g = bytearray(limit+1)
    primes = [0]
    for p in range(2, limit+1):
        if g[p]:
            continue
        index = len(primes)
        primes.append(p)
        edges = 1+g[index]
        power = p
        while power <= limit:
            for m in range(power, limit+1, power):
                g[m] += edges
            power *= p
        assert g[p] == edges
    return g, primes


def partition_certificate(g, primes):
    scale = 10**12
    bound = scale
    for i in range(1, 100_000):
        if i == 3:
            continue
        exponent = g[i]+1
        u = 171**(4*exponent)
        v = (100**exponent * primes[i])**4
        assert v > u
        bound = (bound*v+v-u-1)//(v-u)
    assert bound == 179367971616203 and bound < 180*scale
    # Upper bounds for a, log(100000) from below and log(5) from below.
    ratio = Fraction(171, 1150)**4
    eps = ratio * (1 + Fraction(115, 3*16))
    tail = Fraction(1000, 999)*400*eps
    assert ratio < Fraction(1, 1000) and tail < Fraction(2, 3)
    return dict(prefix_ceiling_times_10_to_12=bound, tail_log_bound=str(tail))


def peak_checks(g):
    envelope = set()
    for n in range(1, BOUND+1):
        value = n**3
        power = 5**g[n]
        assert value >= power
        if gcd(n, 6) != 1:
            continue
        u = n
        while u % 5 == 0:
            u //= 5
        assert (value < 5*power) == (u in (1, 7, 11, 13, 23, 121))
        if value < 5*power:
            envelope.add(n)
    arrows = []
    for n in sorted(envelope):
        y = step(n)
        while not y & 1:
            y //= 2
        if y in envelope:
            arrows.append([n, y])
    assert arrows == [[1, 1], [5, 1], [7, 11], [13, 5], [23, 35]]
    return dict(envelope_through_bound=len(envelope), odd_arrows_inside_bound=arrows)


def marked_words():
    # Check each choice of mark on accelerated words of lengths 1..4, costs 1..3.
    count = 0
    for r in range(1, 5):
        for word in itertools.product((1, 2, 3), repeat=r):
            for j in range(r+1):
                # For a suffix, first solve its affine expression modulo 2^(cost+1).
                future = word[j:]
                add, power = 0, 1
                for e in future:
                    add = 3*add+power
                    power <<= e
                two = 2*power
                dyadic = (power-add)*pow(3**len(future), -1, two) % two
                # Force the initial odd state to be 1 mod 3.
                residue, three = 1, 3
                for e in word[:j]:
                    three *= 3
                    residue = (3*residue+1)*pow(2**e, -1, three) % three
                base = 5
                for k in range(1, two*three+1):
                    u = next((u for u in (1, 11, 13, 23) if
                              u*base % two == dyadic and u*base % three == residue), None)
                    if u:
                        break
                    base = base * 5 % (two*three)
                assert u is not None
                y = u*5**k
                x = y
                for e in reversed(word[:j]):
                    x, rem = divmod((x << e)-1, 3)
                    assert rem == 0
                assert x % 3 == 1 and x > 0 and x & 1
                for i, e in enumerate(word):
                    assert i != j or x == y
                    x, rem = divmod(3*x+1, 1 << e)
                    assert rem == 0 and x & 1
                assert j != r or x == y
                count += 1
    return count


def complex_pair(z):
    return [round(z.real, 9), round(z.imag, 9)]


def mode(histogram):
    size = sum(histogram.values())
    avg = sum(n*Z**k for k, n in sorted(histogram.items()))/size
    return dict(count=size, coefficient=complex_pair(avg), magnitude=round(abs(avg), 9))


def measurements(g, primes):
    prime = bytearray(BOUND+1)
    for i, p in enumerate(primes[1:], 1):
        if p > BOUND:
            break
        prime[p] = 1
        assert g[p] == g[i]+1
    assert sum(prime) == 78498
    all_hist = [Counter() for _ in range(HORIZON)]
    mixed_hist = [Counter() for _ in range(HORIZON)]
    prime_hist = [Counter() for _ in range(HORIZON)]
    edge_hist = [Counter() for _ in range(HORIZON+1)]
    for n in range(1, BOUND+1):
        x = n
        if prime[n]:
            edge_hist[0][g[x]] += 1
        for h in range(HORIZON):
            x = step(x)
            delta = g[x]-g[n]
            all_hist[h][delta] += 1
            if n % (2 << h):
                mixed_hist[h][delta] += 1
            else:
                assert delta == -h-1
            if prime[n]:
                prime_hist[h][delta] += 1
                edge_hist[h+1][g[x]] += 1
    rows = []
    for h in range(1, HORIZON+1):
        all_mode, mixed = mode(all_hist[h-1]), mode(mixed_hist[h-1])
        assert all_mode['count'] - mixed['count'] == BOUND // 2**h
        rows.append(dict(lag=h, all_starts=all_mode, at_least_one_odd=mixed,
                         integer_limit=complex_pair((Z.conjugate()/2)**h),
                         prime_starts=mode(prime_hist[h-1])))
    return dict(theta=THETA, complex_format=['real', 'imaginary'], correlations=rows,
                prime_start_edge_counts=[dict(sorted(c.items())) for c in edge_hist])


def main():
    limit = BOUND
    for _ in range(HORIZON):
        limit = (3*limit+1)//2
    g, primes = sieve(limit)
    assert list(g[1:12]) == [0, 1, 2, 2, 3, 3, 3, 3, 4, 4, 4]
    result = dict(bound=BOUND, horizon=HORIZON, certificate=partition_certificate(g, primes),
                  envelope=peak_checks(g), marked_words=marked_words(),
                  samples=measurements(g, primes))
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
