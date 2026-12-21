"""Exact checks for E8-parity-cubes.md and E8-carries.md. Python 3.9+."""

from collections import Counter
from itertools import combinations, product
import json
from math import gcd

from adelic_windows import det, layers
from colored_carry_experiments import TE, weights
from e8_carries import TRIPLES, analyze, indicator, lift_weights, matvec, report, root, solve


# Ordered roots in two coordinate systems. The binary rows carry the
# factor 1/sqrt(2), the ternary rows use the A2 weight metric.
BINARY = [
    (-2, 0, 0, 0, 0, 0, 0, 0),
    (1, 0, 0, -1, 0, -1, -1, 0),
    (0, 0, 0, 2, 0, 0, 0, 0),
    (0, 0, -1, -1, 0, 0, 1, -1),
    (0, 0, 2, 0, 0, 0, 0, 0),
    (0, -1, -1, 0, 0, 1, -1, 0),
    (0, 0, 0, 0, -1, -1, 1, 1),
    (0, 1, 0, -1, 0, 1, 0, 1),
]
TERNARY = [
    (-2, -1, 0, 0, 0, 0, 0, 0),
    (1, -1, 0, 0, 0, 0, 0, 0),
    (0, 1, -1, -1, -1, -1, 0, 0),
    (0, 0, 0, 0, 1, 2, 0, 0),
    (0, 0, 0, 0, 1, -1, 0, 0),
    (0, 0, 0, 1, -1, 0, -1, 0),
    (0, 0, 0, 0, 0, 0, 1, -1),
    (0, 0, 2, 1, 0, 0, 0, 0),
]


def chi(k, i):
    return (-1)**(bin(k & i).count("1") % 2)


W = [[chi(k, i) for i in range(8)] for k in range(8)]


def codewords():
    return {tuple((1-s*chi(k, i))//2 for i in range(8)): (s, k)
            for s, k in product((-1, 1), range(8))}


def binary_roots():
    code = codewords()
    assert {x for x in product((0, 1), repeat=8)
            if all(sum(x[i] for i in range(8) if chi(k, i) == s) % 2 == 0
                   for k, s in product((1, 2, 4), (-1, 1)))} == set(code)
    assert Counter(map(sum, code)) == {0: 1, 4: 14, 8: 1}
    roots = {tuple(2*s*(i == j) for i in range(8))
             for s, j in product((-1, 1), range(8))}
    for c in code:
        if sum(c) == 4:
            for signs in product((-1, 1), repeat=4):
                it = iter(signs)
                roots.add(tuple(next(it) if a else 0 for a in c))
    return roots


def ternary_roots():
    def norm(x):
        a, b = x
        return a*a-a*b+b*b
    values = [v for v in product(range(-2, 3), repeat=2) if norm(v) <= 3]
    code = {(a, b, (-a-b) % 3, (a-b) % 3) for a, b in product(range(3), repeat=2)}
    assert all(sum(bool(x) for x in c) in (0, 3) for c in code)
    return {sum(t, ()) for t in product(values, repeat=4)
            if sum(map(norm, t)) == 3 and tuple(sum(v) % 3 for v in t) in code}


def compare_roots():
    br, tr = binary_roots(), ternary_roots()
    assert len(br) == len(tr) == 240
    assert set(BINARY) <= br and set(TERNARY) <= tr
    assert all(root(c) + (0, 0) in tr for c in TRIPLES)

    def binary_inner(x, y):
        return sum(a*b for a, b in zip(x, y))

    def ternary_inner(x, y):
        return sum((2*x[i]-x[i+1])*y[i] + (2*x[i+1]-x[i])*y[i+1]
                   for i in range(0, 8, 2))

    edges = {(i, i+1) for i in range(6)} | {(2, 7)}
    gram = [[2 if i == j else -int((min(i, j), max(i, j)) in edges)
             for j in range(8)] for i in range(8)]
    assert det(gram) == 1
    indices = [0, 1, 2, 3, 4, 7]
    assert det([[gram[i][j] for j in indices] for i in indices]) == 3
    for i, j in product(range(8), repeat=2):
        assert binary_inner(BINARY[i], BINARY[j]) == 2*gram[i][j]
        assert ternary_inner(TERNARY[i], TERNARY[j]) == 3*gram[i][j]
    # Inner products against a basis identify a root uniquely.
    assert {tuple(3*binary_inner(r, s) for s in BINARY) for r in br} == {
        tuple(2*ternary_inner(r, s) for s in TERNARY) for r in tr}
    transformed = [matvec(W, r) for r in br]  # four times the Walsh coordinates
    d7 = [r for r in transformed if not r[7]]
    assert len(d7) == 84
    assert all(sum(r[7 ^ k] == 0 for r in d7) == 60 for k in range(1, 7))
    assert sum(r[-2:] == (0, 0) for r in tr) == 72
    return dict(E8=len(br), D7=len(d7), D6=60, E6=72, active_triples=len(TRIPLES),
                binary_ternary_gram_determinant=det(gram))


def cube_profiles():
    """Test all lifts modulo four of the affine masks. A multiple of four
    at the first corner enforces the exact vanishing of the top character.
    """
    code = codewords()
    counts = Counter()
    for a, (s, k) in code.items():
        if k == 7:
            continue
        counts["masks"] += 1
        for y in product((0, 1), repeat=8):
            x = [u+2*v for u, v in zip(a, y)]
            top = matvec(W, x)[7]
            if top % 4:
                continue
            x[0] -= top
            for q in (1, 3):
                wx = matvec(W, x)
                assert wx[7] == 0 and all(t % 4 == 0 for t in wx)
                v = [t//4+q*(j == 0) for j, t in enumerate(wx)]
                assert sum(v) % 2 == 1
                nxt = [(3**bit*t + q*bit)//2 for bit, t in zip(a, x)]
                wy = matvec(W, nxt)
                assert all(wy[j]+4*q*(j == 0) ==
                           2*(2*v[j]-s*v[j ^ k]+q*(j == 0)) for j in range(8))
                counts["integral_profiles"] += 1
                mask = tuple(t % 2 for t in nxt)
                if mask in code and wy[7] == 0:
                    assert all(t % 2 == (j == k) for j, t in enumerate(v))
                    assert v[7 ^ k] == wy[7 ^ k] == 0
                    counts["compatible_steps"] += 1
    return dict(counts)


def full_minors():
    """Translate any included triple to 000 by independent color permutations.
    Count absolute determinants on sets containing 000, with columns once.
    """
    roots = [root(c) for c in TRIPLES]
    raw = Counter(abs(det([roots[0]] + [roots[i] for i in subset]))
                  for subset in combinations(range(1, 27), 5))
    ind = [indicator(c)[:-1] for c in TRIPLES]
    # After clearing the 000 column from the constant row, only 6x6 remains.
    aug = Counter(abs(det([ind[i] for i in subset]))
                  for subset in combinations(range(1, 27), 6))
    assert set(raw) == {0, 9, 18, 27}
    assert set(aug) == {0, 1, 2, 3, 4}
    return dict(root_abs=dict(raw), indicator_abs=dict(aug))


def minimal_balances():
    """Traverse independent prefixes in lexicographic order. On dependence
    the unique relation gives a minimal balance iff it has no zero component
    and its coefficient sum is nonzero. Use transitivity to fix the first root.
    """
    roots = [root(c) for c in TRIPLES]
    counts = Counter()
    largest = 0

    def visit(start, chosen, basis):
        nonlocal largest
        for j in range(start, len(roots)):
            x = roots[j]
            w = [0]*len(chosen)+[1]
            for col, row, expr in basis:
                a, b = row[col], x[col]
                if not b:
                    continue
                x = tuple(a*s-b*t for s, t in zip(x, row))
                w = [a*s-b*t for s, t in zip(w, expr)] + [a*s for s in w[len(expr):]]
                g = gcd(*w)
                if g > 1:
                    w = [v//g for v in w]
                    x = tuple(v//g for v in x)
            col = next((i for i, v in enumerate(x) if v), None)
            if col is not None:
                visit(j+1, chosen+[j], basis+[(col, x, w)])
            elif all(w) and sum(w):
                if sum(w) < 0:
                    w = [-c for c in w]
                assert gcd(*w) == 1 and sum(w) in (3, 6, 9, 12)
                largest = max(largest, max(map(abs, w)))
                assert largest <= 3
                assert len(w) == 7 or max(map(abs, w)) <= 2
                cells = [TRIPLES[i] for i in chosen+[j]]
                for t, a in product(range(3), "012"):
                    assert sum(c for c, cell in zip(w, cells) if cell[t] == a) == sum(w)//3
                counts[len(w), sum(w)//3, min(w) > 0] += 1
            if not chosen:
                break

    visit(0, [], [])
    # Count incidences (marked element, support) in two ways.
    groups = []
    for (k, m, positive), c in sorted(counts.items()):
        assert (27*c) % k == 0
        groups.append(dict(size=k, marginal=m, positive=positive, count=27*c//k))
    return dict(max_abs_coefficient=largest, minimal_sets=sum(g["count"] for g in groups),
                positive_sets=sum(g["count"] for g in groups if g["positive"]), groups=groups)


def fourth_slot():
    """The universal good-prime and affine assertions both fail at four slots."""
    word = "1110111000100100"
    colors = ("02122210", "12121100", "02001200", "11021220")
    h = weights([i for i, c in enumerate(word) if c == "1"])
    d = 2**len(word) - 3**len(h)
    labels = ["".join(c) for c in zip(*colors)]
    matrix = list(zip(*(root(t) for t in labels)))
    assert len(h) == len(labels) == 8 and abs(det(matrix)) == 135
    assert layers(matrix, 5, 2) == [7, 8]
    assert d % 5 == 0 and sum(h) % 5 != 0
    assert all(t % 5 == 0 for t in matvec(matrix, h))
    assert any(t % d for t in matvec(matrix, h))
    # All four projections to three slots recover the unit rank gap.
    for subset in combinations(colors, 3):
        data = report(word, subset, 5)
        assert data["triple_passes"] and data["support_certificate"]["signed_weights"]
    return dict(word=word, colors=colors, denominator=d, scalar_carry=sum(h),
                modulus=5, labels=labels, abs_determinant=abs(det(matrix)),
                layers=layers(matrix, 5, 2), carries=matvec(matrix, h))


def controls():
    colors = ("01102", "12210", "20021", "02201", "10012", "21120")
    # Independently enumerate all 3^5 colorings of the eight-step word.
    word = "11101010"
    found = []
    for c in product("012", repeat=5):
        s = "".join(c)
        r = report(word, [s]*3)
        if r["triple_passes"]:
            found.append(s)
    assert sorted(colors) == sorted(found)
    joint = 0
    for trio in product(found, repeat=3):
        witness = report(word, trio)
        assert witness["triple_passes"] and not witness["scalar_passes"]
        cert = witness["support_certificate"]
        assert cert["root_rank"] == 2 and cert["augmented_rank"] == 3
        assert sorted(cert["signed_weights"].values()) == [1]*3
        x = list(witness["triple_carry"])
        assert all(t % 13 == 0 for t in x)
        points = [(x[i]//13, x[i+1]//13) for i in range(0, 6, 2)]
        start = points
        for a in word:
            assert len({sum(p) % 3 for p in points}) == 1
            assert all(((u | v) & 1) == int(a) for u, v in points)
            points = [TE(*p) for p in points]
        assert points == start
        joint += 1
    local = report("11001001001", ["00012", "00012", "01200"], 5)
    assert local["triple_passes"] and not local["scalar_passes"]
    assert min(local["support_certificate"]["signed_weights"].values()) == -1
    assert not report(local["word"], local["colors"])["triple_passes"]
    assert analyze(["000", "110", "220"])["constant_value"] == 3
    assert local["exact_kernel_lift"] == [-4, 4, 4, 4, 4]
    # One lift satisfying both the three colorings and the scalar constraint.
    paired = report("10"*6, ("001122", "110022", "221100"), 7)
    assert paired["scalar_passes"] and paired["triple_passes"]
    assert not sum(paired["exact_kernel_lift"])
    assert report("1010", ("00", "11", "22"))["scalar_passes"]
    # A basis with index two. The lifting routine clears the denominator
    # without changing any of the seven residues mod 49.
    example = ["012", "221", "020", "121", "110", "222", "101"]
    coeff = [48, 48, 48, 1, 48, 48, 47]
    rows = list(zip(*(root(c) for c in example)))
    rhs = matvec(rows, coeff)
    sol = solve(rows, [v//49 for v in rhs])
    assert sol[0].denominator == 2
    assert lift_weights(example, coeff, 49) == [48, 48, 48, -48, 48, 48, 96]
    support = ["000", "001", "002", "110", "220"]
    x = [-1, 1, 1, 1, 1]
    assert lift_weights(support, x, 25) is not None
    assert lift_weights(support, x, 25, True) is None
    # An example where the triple coefficients themselves need changing.
    assert matvec(list(zip(*(root(c) for c in support))), [a % 25 for a in x]) != (0,)*6
    return dict(colorings=found, ordered_triples=joint,
                synchronized_steps=8*joint, local_signed_example=local)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run without -O to enable the checks")
    result = dict(roots=compare_roots(), cube=cube_profiles(), controls=controls(),
                  minors=full_minors(), balances=minimal_balances(), fourth_slot=fourth_slot())
    print(json.dumps(result, sort_keys=True, indent=2))
