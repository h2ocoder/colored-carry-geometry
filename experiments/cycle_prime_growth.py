"""Finite exact checks for research/Cycle-prime-growth.md. Run with assertions."""

from itertools import combinations
from math import gcd, lcm, prod


def powers(n):
    """Map each distinct prime divisor to its full power in n."""
    out = {}
    d = 2
    while d * d <= n:
        if n % d == 0:
            power = 1
            while n % d == 0:
                power *= d
                n //= d
            out[d] = power
        d += 1
    if n > 1:
        out[n] = n
    return out


def odd_step(x, a, sign):
    y = a * x + sign
    e = (y & -y).bit_length() - 1
    assert e >= 1
    return y >> e, e


def check_interval(xs, a, sign):
    """Integer versions of the gap estimate and integrated low-level bound."""
    factors = [powers(x) for x in xs]
    primes = set().union(*factors)
    exps = [odd_step(x, a, sign)[1] for x in xs]
    pairs = 0
    for i in range(len(xs)):
        constant = elapsed = 0
        for j in range(i + 1, len(xs)):
            constant = a * constant + (1 << elapsed)
            elapsed += exps[j - 1]
            d = j - i
            assert (xs[j] << elapsed) == a**d * xs[i] + sign * constant
            assert constant % gcd(xs[i], xs[j]) == 0
            assert 0 < constant <= a**d << (elapsed - d)
            pairs += 1
    for q in (1, 2, 4, 7, 12):
        for start in range(0, len(xs), q):
            block = xs[start:start + q]
            common = prod(gcd(x, y) for x, y in combinations(block, 2))
            cost = prod(a << (e - 1) for e in exps[start:start + len(block) - 1])
            assert common <= cost ** (q * q)
            for threshold in (2, 5, 8, 19, 64, 1000):
                low = prod(min(threshold, pp)
                           for row in factors[start:start + q] for pp in row.values())
                assert low <= threshold ** len(primes) * common
    return pairs


def order_mod_prime_power(q, a, pp):
    v = q * pow(a, -1, pp) % pp
    current = 1
    for t in range(1, pp + 1):
        current = current * v % pp
        if current == 1:
            return t
    raise AssertionError("nonunit")


def check_cycle(xs, a, sign):
    """The same divisibility tests work for either sign using |D_j|."""
    assert len(xs) == len(set(xs))
    for i, x in enumerate(xs):
        assert odd_step(x, a, sign)[0] == xs[(i + 1) % len(xs)]
    n = sum(odd_step(x, a, sign)[1] for x in xs)
    A, Q, P = 1 << n, a ** len(xs), prod(xs)
    assert gcd(P, A * Q) == 1 and (A - Q) * sign > 0
    cases = 0
    for z in xs:
        for U in (P, P // z):
            factors = powers(U)
            modulus = U // gcd(U, z)
            order = lcm(*(order_mod_prime_power(Q, A, pp)
                          for pp in powers(modulus).values()))
            assert pow(Q, order, modulus) == pow(A, order, modulus)
            for R in (1, 2, 3, 5, 8, 10, 12, 24, 50):
                H = lcm(*(abs(A**j - Q**j) for j in range(1, R + 1)))
                X = U * (z * pow(U, -1, A**R) % (A**R) + A**R)
                assert X % U == 0 and (X - z) % (A**R) == 0
                y = X
                witness = set(factors)
                for j in range(1, R + 1):
                    for _ in range(n):
                        y = (a * y + sign) // 2 if y & 1 else y // 2
                    assert A**j * (y - X) == (Q**j - A**j) * (X - z)
                    witness = {p for p in witness if (y - X) % factors[p]}
                    assert ((y - X) % U == 0) == (j % order == 0)
                assert witness == set(powers(U // gcd(U, z * H)))
                returned_primes = prod(pp for p, pp in factors.items() if H % p == 0)
                assert order % (returned_primes // gcd(returned_primes, z * H)) == 0
                cases += 1
    return cases


if __name__ == "__main__":
    cycles = (
        ([1], 3, 1),
        ([5, 7], 3, -1),
        ([17, 25, 37, 55, 41, 61, 91], 3, -1),
        ([1, 3], 5, 1),
        ([13, 33, 83], 5, 1),
        ([17, 43, 27], 5, 1),
        ([1], 7, 1),
    )
    pairs = 0
    for start in (27, 97, 6171, 77031, 837799):
        xs = [start]
        while xs[-1] != 1:
            xs.append(odd_step(xs[-1], 3, 1)[0])
        pairs += check_interval(xs, 3, 1)
    for xs, a, sign in cycles:
        pairs += check_interval(xs + xs[:1], a, sign)
    cases = sum(check_cycle(xs, a, sign) for xs, a, sign in cycles)
    assert [order_mod_prime_power(3**7, 2**11, 5**e) for e in (1, 2, 3)] == [2, 10, 50]
    print(f"Checked {pairs} pairs and {cases} copied-word cases on {len(cycles)} cycles.")
