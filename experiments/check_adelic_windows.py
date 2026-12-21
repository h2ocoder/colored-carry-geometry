"""Reproduce the finite controls in the adelic window notes. Python 3.9+, no packages."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations, product
import json
from math import gcd, prod
from random import Random

from adelic_windows import (
    cycle_report, det, factors, hankel, layers, line_bits, line_bound, line_report,
    path, pivots, prefix_report, root_bound, seed_bound,
)
from colored_carry_experiments import TE


def signed_sum(a):
    """Leibniz determinant, independent of the Bareiss implementation."""
    total = 0
    for w in permutations(range(len(a))):
        inversions = sum(x > y for i, x in enumerate(w) for y in w[i+1:])
        total += (-1)**inversions * prod(row[j] for row, j in zip(a, w))
    return total


def minor(a, rows, cols):
    return [[a[i][j] for j in cols] for i in rows]


def divisor(a, r):
    """GCD of all r-rowed minors, together with the full minor list."""
    minors = []
    for rows in combinations(range(len(a)), r):
        for cols in combinations(range(len(a[0])), r):
            b = minor(a, rows, cols)
            value = signed_sum(b)
            assert det(b) == value
            minors.append((rows, cols, value))
    return gcd(*(v for _, _, v in minors)), minors


def check_restriction(a, p, h, r, minors):
    """Extract the shared diagonal after a dense p**h perturbation of W."""
    def valuation(v):
        if v == 0:
            return float("inf")
        k = 0
        while v % p == 0:
            v //= p
            k += 1
        return k

    rows, cols, delta = min(minors, key=lambda item: valuation(item[2]))
    b = minor(a, rows, cols)
    # Column i of the adjugate consists of the signed cofactors of row i.
    rest = [tuple(j for j in range(r) if i != j) for i in range(r)]
    inverse = [[Fraction((-1)**(i+j)*signed_sum(minor(b, rest[j], rest[i])), delta)
                for j in range(r)] for i in range(r)]
    for i, j in product(range(r), repeat=2):
        assert (inverse[i][j] * p**(h-1)).denominator % p
        assert sum(inverse[i][k]*b[k][j] for k in range(r)) == int(i == j)
    for i, j, k in product(range(r), repeat=3):
        def entry(t):
            noise = (rows[t]+1)*(cols[j]+2) + cols[k] + 1
            return b[t][j]*int(j == k) + p**h*noise
        value = sum(inverse[i][t]*entry(t) for t in range(r))
        diff = value - int(i == j == k)
        assert diff.denominator % p and diff.numerator % p == 0


def check_matrices(count):
    rng = Random(20261221)
    matrices = [[list(v[:3]), list(v[3:])] for v in product((0, 1), repeat=6)]
    matrices += [[[rng.randrange(-12, 13) for _ in range(3)] for _ in range(4)]
                 for _ in range(40)]
    matrices += [[[4, 2, 0], [8, 4, 18], [0, 0, 27]], [[1, 2], [2, 4]],
                 [[25, 5], [0, 125]], [[0, 0], [0, 0]]]
    for a in matrices:
        count["small_matrices"] += 1
        smith, minors, previous = [], {}, 1
        for r in range(1, min(len(a), len(a[0]))+1):
            d, minors[r] = divisor(a, r)
            count["leibniz_minors"] += len(minors[r])
            if not d:
                break
            assert d % previous == 0
            smith.append(d // previous)
            previous = d
        rows, cols = pivots(a)
        assert len(cols) == len(smith)
        assert det(minor(a, rows, cols))
        for p in (2, 3, 5):
            for h, rank in enumerate(layers(a, p, 4), 1):
                assert rank == sum(v % p**h != 0 for v in smith)
                count["layers_against_minor_gcds"] += 1
                if rank:
                    check_restriction(a, p, h, rank, minors[rank])
                    count["dense_modular_restrictions"] += 1


def brute_order(xs, modulus):
    """Enumerate monic recurrences directly on a small cyclic trace."""
    n = len(xs)
    for r in range(n):
        for c in product(range(modulus), repeat=r):
            if all((xs[(i+r) % n] - sum(c[j]*xs[(i+j) % n] for j in range(r)))
                   % modulus == 0 for i in range(n)):
                return r
    return n  # S**n - 1


def root_of_unity(n):
    """Find one splitting prime, then a primitive root of order n modulo p²."""
    p = n + 1
    while factors(p) != {p: 1}:
        p += n
    for v in range(2, p):
        w = pow(v, p*(p-1)//n, p*p)
        if pow(w, n, p*p) == 1 and all(pow(w, n//a, p) != 1 for a in factors(n)):
            return p, w
    raise AssertionError("no primitive root")


def check_fourier(xs, count, tensor):
    """Independent evaluation, including the actual three-index transform."""
    n = len(xs)
    p, w = root_of_unity(n)
    m = p*p
    f = [[pow(w, i*j, m) for j in range(n)] for i in range(n)]

    def transform(v):
        return [sum(x*y for x, y in zip(row, v)) % m for row in f]

    spectrum = transform(xs)
    a = hankel(xs + xs[:-1], n)
    assert layers(a, p, 2) == [sum(x % M != 0 for x in spectrum) for M in (p, m)]
    count["split_fourier_profiles"] += 1
    if tensor:
        t = {(i, j, k): xs[(i+j+k) % n] for i, j, k in product(range(n), repeat=3)}
        for _ in range(3):
            out = {}
            for i, j in product(range(n), repeat=2):
                values = transform([t[i, j, k] for k in range(n)])
                for k, value in enumerate(values):
                    out[k, i, j] = value
            t = out
        for (i, j, k), value in t.items():
            assert value == (n*n*spectrum[i] if i == j == k else 0) % m
        count["three_site_fourier_entries"] += n**3


def check_cycle(word, count, tensor=False):
    report = cycle_report(word)
    xs, q, n = report["numerators"], report["q"], len(word)
    assert path(xs[0], n, q) == xs + xs[:1]
    assert [int(a) for a in word] == [x % 2 for x in xs]
    # Check the denominator and all rotated carries by the explicit weight sum.
    for j, x in enumerate(xs):
        pos = [i for i, a in enumerate(word[j:]+word[:j]) if a == "1"]
        carry = sum(2**i * 3**(len(pos)-1-t) for t, i in enumerate(pos))
        assert x * report["D"] == q * carry
        count["rotation_carries"] += 1
    a = hankel(xs + xs[:-1], n)
    delta = abs(det(a))
    rank = report["order"]
    assert (rank == n) == (delta != 0)
    if delta:
        count["nonsingular_cyclic_matrices"] += 1
    # Compare every pair of nontrivial shifts, including coincident shifts.
    for d, e in product(range(1, n), repeat=2):
        assert any(xs[i]+xs[(i+d+e) % n] != xs[(i+d) % n]+xs[(i+e) % n]
                   for i in range(n))
        count["mixed_shift_pairs"] += 1
    phi = [p**(h-1)*(p-1) for p, h in factors(n).items()]
    assert rank >= 1 + max(phi)
    assert 3*(rank-1) >= sum(a*b for a, b in combinations(phi, 2))
    if len(phi) <= 2:
        assert rank >= 1 + prod(phi)
    for row in report["layers"]:
        p, r = row["prime"], row["order"]
        assert r <= row["period"] and r <= rank
        count["closing_layers"] += 1
        if row["period"] == n and r < rank:
            count["full_period_order_losses"] += 1
    # Test simultaneous divisibility with the actual primes at all sizes.
    for b in range(1, rank+1):
        rows, cols = pivots([row[:b] for row in a])
        assert len(cols) == b
        minor_abs = abs(det(minor(a, rows, cols)))
        loss = prod(row["prime"]**max(0, b-row["order"]) for row in report["layers"])
        assert minor_abs > 0 and minor_abs % loss == 0
        assert minor_abs**2 <= b**b * max(xs)**(2*b)
        count["simultaneous_minor_budgets"] += 1
    if n <= 5:
        for p, h in ((2, 2), (3, 2), (5, 1), (7, 1)):
            for j, r in enumerate(layers(a, p, h), 1):
                assert brute_order(xs, p**j) == r
                count["direct_minimal_orders"] += 1
    if n <= 14:
        check_fourier(xs, count, tensor)
    return report


def primitive_words(n):
    for bits in product("01", repeat=n):
        word = "".join(bits)
        if 3**word.count("1") >= 2**n:
            continue
        if all(word < word[i:]+word[:i] for i in range(1, n)):
            yield word


def check_prefixes(count):
    for seed in range(1, 513):
        xs = path(seed, 200)
        assert len(set(xs)) < len(xs)
        for k in range(1, 9):
            n = k*(k+3)//2
            while not seed_bound(seed, 1, n, k):
                n += 1
            length0 = k*(k+3)//2
            while not root_bound(seed, 1, length0, k):
                length0 += 1
            for length in sorted({k*(k+3)//2, length0, n}):
                report = prefix_report(seed, length, k)
                count["prefixes"] += 1
                if report["rank"] < k+1 and report["seed_bound"]:
                    assert report["valuation_certificate"]
                    count["seed_bound_hits"] += 1
                if report["rank"] < k+1 and report["root_bound"]:
                    count["root_bound_hits"] += 1
                    assert report["return_certified"]
                if report["return_certified"]:
                    r = report["first_dependence"]
                    assert len(pivots(hankel(xs, r+1))[1]) == r
                    count["certified_returns"] += 1
                    if report["valuation_certificate"]:
                        count["valuation_hits"] += 1
    # A genuine rational recurrence on these inputs would first leave Z at step 13.
    fail = prefix_report(4096, 12, 1)
    assert fail["rank"] == 1 and fail["determinant"] == 4096
    assert not fail["return_certified"] and path(4096, 13)[-1] == 2
    assert prefix_report(3, 27, 6)["valuation_certificate"]
    assert not prefix_report(27, 40, 4)["valuation_certificate"]


def check_line(count):
    for seed in range(1, 65):
        bits = line_bits(seed, 256)
        point = seed, -1-seed
        for b in bits:
            assert point[0] % 2 == b
            point = TE(*point)
            assert point[0] + point[1] == -1
            count["expanding_line_steps"] += 1
        for k in range(1, 7):
            rows = 4*k+10
            box, low = line_bound(seed, rows, k)
            a = hankel(bits[:rows+k-1], k)
            assert len(pivots(a)[1]) >= low
            b = min(box, 2)
            if b:
                # Count all distinct outputs on this smaller box directly.
                images = set()
                for v in product(range(b+1), repeat=k):
                    image = tuple(sum(s*t for s, t in zip(v, row)) for row in a)
                    assert image not in images
                    images.add(image)
                count["line_box_inputs"] += len(images)
    report = line_report(1, 360, 100)
    assert report["certified_order"] == report["rank"] == 100
    assert report["bounding_width"] == 106
    return report


def run():
    count = Counter()
    check_matrices(count)
    check_prefixes(count)
    line = check_line(count)
    for n in range(2, 15):
        for i, word in enumerate(primitive_words(n)):
            check_cycle(word, count, tensor=(n <= 8 or i == 0))
            count["primitive_cycles_through_14"] += 1
    near = check_cycle("10001011001011010110111010001100000000", count)
    assert (near["D"], near["q"]) == (274834860223, 77)
    assert [r["order"] for r in near["layers"]] == [38, 37, 38, 38]
    example = cycle_report("00101101")
    assert [(r["period"], r["order"]) for r in example["layers"]] == [(8, 6), (8, 6), (8, 7)]
    return dict(checks=dict(count), expander=line, rational_example=example,
                near_miss=near, pass_example=prefix_report(3, 27, 6),
                fractional_control=prefix_report(4096, 12, 1))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run without -O to enable the checks")
    print(json.dumps(run(), indent=2, sort_keys=True))
