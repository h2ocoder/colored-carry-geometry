"""Independent finite checks for the carry matrix. Python 3.9+, no packages."""

from collections import Counter
from itertools import combinations, product
import json
from math import gcd, log2
from random import Random

from carry_window import (
    carry_word, cutoff, det, factors, lattice_record, lattice_report, lattice_step,
    matrix, mod_pivots, path, pivots, record, report, wire_bounds,
)

from colored_carry_experiments import TE


def check_adders(count):
    # Every input in up to twelve positions, including overflow.
    for bits in range(1, 13):
        for x in range(1 << bits):
            c, y = carry_word(x, bits)
            a = x % 2
            assert y == ((1+2*a)*x + a)//2
            for j in range(bits+1):
                via_high = (y >> j) - (x >> (j+1)) - a*(x >> j)
                assert via_high == ((c >> j) & 1 if j < bits else (y >> bits))
                count["high_parts"] += 1
            count["adders"] += 1
    # Search *all* possible field outputs, allowing non-binary candidates.
    for p in (2, 3, 5, 7, 11):
        for a, b, d, c in product((0, 1), repeat=4):
            true_sum = b + a*d + c
            found = []
            for v, w in product(range(p), repeat=2):
                z = (v + 2*w - b - c) % p
                if z == a*d and (w - 2*c*w - b*z + c*(b+z)) % p == 0:
                    found.append((v, w))
                count["field_output_pairs"] += 1
            assert found == [(true_sum % 2, true_sum // 2)]
            count["unique_field_updates"] += 1


def minor(a, rows):
    return [a[i] for i in rows]


def cofactor(b, i, j):
    return (-1)**(i+j)*det([row[:j]+row[j+1:] for r, row in enumerate(b) if r != i])


def combine(a, b):
    """Return g,u,v with ua + vb = positive gcd(a,b)."""
    x, y, u, v = 1, 0, 0, 1
    while b:
        q = a // b
        a, b, x, u, y, v = b, a % b, u, x-q*u, v, y-q*v
    s = 1 if a >= 0 else -1
    return s*a, s*x, s*y


def certify(a, count, inverse=False):
    """A deterministic certificate over *every* field, with a left inverse on request.

    Start with one full minor, then examine just the primes dividing it.
    """
    r = len(a[0])
    rows, cols = pivots(a)
    assert len(cols) == r
    delta = det(minor(a, rows))
    assert delta
    selected = [(delta, rows)]
    g, coeff = abs(delta), [1 if delta > 0 else -1]
    for p in factors(abs(delta)):
        if g % p:
            continue
        rows, cols = mod_pivots(a, p)
        assert len(cols) == r
        d = det(minor(a, rows))
        assert d % p
        selected.append((d, rows))
        g, u, v = combine(g, d)
        coeff = [u*x for x in coeff] + [v]
    assert g == gcd(*(d for d, _ in selected)) == 1
    assert sum(x*d for x, (d, _) in zip(coeff, selected)) == 1
    count["all_field_certificates"] += 1
    count["certificates_with_multiple_minors"] += int(len(coeff) > 1)
    if inverse:
        # Form sparse rows of the integer left inverse by Bezout and adjugates.
        left = [Counter() for _ in range(r)]
        for x, (delta, rows) in zip(coeff, selected):
            b = minor(a, rows)
            for j, i in product(range(r), repeat=2):
                left[i][rows[j]] += x*cofactor(b, j, i)
        for i, j in product(range(r), repeat=2):
            assert sum(v*a[t][j] for t, v in left[i].items()) == int(i == j)
            count["left_inverse_entries"] += 1
        return dict(determinants=[d for d, _ in selected], bezout=coeff,
                    rows=[rows for _, rows in selected],
                    largest_inverse_entry=max(abs(v) for row in left for v in row.values()))


def first_basin_entry(xs):
    return next((j for j, x in enumerate(xs) if x in (1, 2)), None)


def check_prefixes(count):
    # For a known 1,2 tail after tau steps the two infinite orders are
    # tau+2 and tau, even over F_2. Check finite windows at the cutoffs.
    for seed in range(1, 257):
        xs = path(seed, 200)
        tau = first_basin_entry(xs)
        assert tau is not None
        for k in range(1, 8):
            for lag in (0, 2):
                n = cutoff(k+lag)
                code, bits = record(xs[:n+1])
                a = matrix(code, bits, k, lag)
                target = min(k+1, tau+2-lag)
                _, cols = pivots(a)
                assert len(cols) == target
                count["rank_profiles"] += 1
                if target == k+1:
                    certify(a, count)
                else:
                    # Direct verification of the eventual relation and its
                    # order on the finite matrix. Zeros include the 1,2 start.
                    for row in a:
                        if lag:
                            assert not any(row[tau:])
                        else:
                            assert row[tau] == row[tau+2]
                    count["defective_profiles"] += 1
                for p in (2, 3, 5, 7):
                    rows, cols = mod_pivots(a, p)
                    assert len(cols) == target
                    assert det([[a[i][j] for j in cols] for i in rows]) % p
                    count["modular_ranks"] += 1
                if k == 3:
                    wide, _ = record(xs[:n+1], bits+3)
                    # The top incoming carry at the last observation need
                    # not be zero if the unseen next step would overflow.
                    extra = (xs[n+1] >= 1 << bits)
                    expected = list(a)
                    if extra:
                        expected += [[0]*(k+1) for _ in range(n-k-lag+1)]
                        expected[-1][-1] = 1
                        count["terminal_overflows"] += 1
                    assert matrix(wide, bits+3, k, lag) == expected
                    count["width_padding_checks"] += 1


def check_costs(count):
    # Examine arbitrary integer columns, proportional reductions, zero
    # columns, and directions that coalesce only modulo a particular prime.
    rng = Random(20261221)
    matrices = [[[2, 3, 4, 2], [0, 0, 2, 5]], [[2, 0, 1, 1], [0, 3, 1, 1]]]
    matrices += [[[rng.randrange(-3, 4) for _ in range(6)] for _ in range(3)]
                 for _ in range(64)]
    for a in matrices:
        cols = list(zip(*a))
        for p in (None, 2, 3, 5):
            # Classify without normalization by checking two-row minors.
            groups = []
            for col in cols:
                if all((x if p is None else x % p) == 0 for x in col):
                    continue
                for g in groups:
                    minors = (col[i]*g[0][j] - col[j]*g[0][i]
                              for i, j in combinations(range(len(a)), 2))
                    if all((x if p is None else x % p) == 0 for x in minors):
                        g.append(col)
                        break
                else:
                    groups.append([col])
            info = wire_bounds(a, len(cols), p)
            assert info["class_sizes"] == sorted(map(len, groups), reverse=True)
            assert info["zero_columns"] == len(cols)-sum(map(len, groups))
            # Independent subsets by exhaustive minors. Compare their best
            # weighted sum against greedy pivoting of the ordered classes.
            best = 0
            for r in range(1, min(len(a), len(groups))+1):
                for sub in combinations(groups, r):
                    for rows in combinations(range(len(a)), r):
                        d = det([[g[0][i] for g in sub] for i in rows])
                        if (d if p is None else d % p):
                            best = max(best, sum(len(g)**(2/3) for g in sub))
                            break
            assert abs(best - sum(t**(2/3) for t in info["independent_sizes"])) < 1e-10
            assert info["approx_bits"][0] <= info["approx_bits"][1]
            flag = info["flag_sizes"]
            assert sum(flag) == sum(info["class_sizes"])
            assert len(flag) == len(info["independent_sizes"])
            assert all(f >= s for f, s in zip(flag, info["independent_sizes"]))
            # Recompute each prefix span from scratch rather than use
            # the last pivot encountered by flag_counts.
            basis = []
            expected = []
            for group in sorted(groups, key=len, reverse=True):
                for i in range(len(basis)+1):
                    test = [list(row) for row in zip(*basis[:i], group[0])]
                    rank = len((pivots(test) if p is None else mod_pivots(test, p))[1])
                    if rank <= i:
                        expected[i-1] += len(group)
                        break
                else:
                    expected.append(len(group))
                    basis.append(group[0])
            assert flag == expected
            count["weighted_class_tests"] += 1

    for seed in range(1, 33):
        xs = path(seed, 200)
        tau = first_basin_entry(xs)
        for k, lag in product((1, 3, 6), (1, 2, 3, 4)):
            out = report(seed, k, primes=(2, 3, 5), lag=lag)
            item = out["lag_two" if lag == 2 else f"lag_{lag}"]
            tail = k+1-min(k+1, tau)
            sizes = ([tail] if lag % 2 and tail else []) + [1]*min(k+1, tau)
            assert item["return_certified"] == (len(sizes) <= k)
            if item["return_certified"]:
                assert item["cycle_by"] == k and xs[k+2] == xs[k]
            for label, value in item["tensor_cost"].items():
                assert value["class_sizes"] == sizes and value["exact"]
                assert item["ranks"][label] == len(sizes)
                if not lag % 2:
                    bits = round(1.5 * log2(max(1, len(sizes))), 6)
                    assert value["approx_bits"] == [bits, bits]
                count["lag_cost_tests"] += 1


def check_halvings(count):
    # A long initial halving string gives a false short recurrence on
    # raw states. Every starting bit position is visible in the new test.
    for i in range(2, 21):
        n = cutoff(i)
        seed = 1 << n
        xs = path(seed, n)
        assert all(2*y == x for x, y in zip(xs, xs[1:]))
        code, bits = record(xs)
        assert all(x == d for x, d in zip(xs[:-1], code[:-1]))
        a = matrix(code, bits, i)
        certify(a, count)
        count["halving_controls"] += 1


def check_lattice(count):
    for z in product(range(-32, 33), repeat=2):
        bits = max(1, max(abs(x).bit_length() for x in z))
        packed, nxt = lattice_step(z, bits)
        assert nxt == TE(*z)
        active = (z[0] | z[1]) & 1
        both = (z[0] & z[1]) & 1
        for i, x in enumerate(z):
            assert (x < 0) == (nxt[i] < 0)
            c = (packed >> ((2*i+1)*bits)) & ((1 << bits)-1)
            assert (c & 1 if x < 0 else (x & 1) - (c & 1)) == both
            for j in range(bits):
                expected = (abs(nxt[i]) >> j) - (abs(x) >> (j+1)) - active*(abs(x) >> j)
                assert ((c >> j) & 1) == expected
                count["colored_high_parts"] += 1
        count["colored_steps"] += 1
    for seed in range(1, 17):
        # The positive scalar axis gives precisely the original stream,
        # with zero rows for the second coordinate.
        points, code, bits = lattice_record((seed, 0), 40)
        assert [a for a, b in points] == path(seed, 40) and not any(b for a, b in points)
        assert (code, bits) == record(path(seed, 40))
        count["axis_comparisons"] += 1
        for k in (2, 4, 6, 8):
            points, code, bits = lattice_record((seed, -1-seed), cutoff(k))
            assert all(a+b == -1 for a, b in points)
            assert all(TE(*z) == nxt for z, nxt in zip(points, points[1:]))
            certify(matrix(code, 2*bits, k), count)
            count["expanding_full_ranks"] += 1
    points, code, bits = lattice_record((5, 2), 44)
    assert points[0] == points[8] and len(set(points)) == 8
    assert "".join(str((x | y) & 1) for x, y in points[:8]) == "11101010"
    certify(matrix(code, 2*bits, 7), count)
    assert all(row[0] == row[8] for row in matrix(code, 2*bits, 8))


def run():
    count = Counter()
    check_adders(count)
    check_prefixes(count)
    check_costs(count)
    check_halvings(count)
    check_lattice(count)
    code, bits = record(path(27, 65))
    witnesses = {str(lag): certify(matrix(code, bits, 8, lag), count, True)
                 for lag in (0, 2)}
    assert all(len(w["bezout"]) > 1 for w in witnesses.values())
    return dict(checks=dict(count), seed_27_inverses=witnesses,
                seed_27=report(27, 8, primes=(2, 3, 5, 7, 11)),
                seed_3=report(3, 6), seed_1=report(1, 3),
                colored_cycle=lattice_report(5, 2, 8),
                expanding_line=lattice_report(1, -2, 8))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run without -O to enable the checks")
    print(json.dumps(run(), indent=2, sort_keys=True))
