"""Three colorings of one carry word, in the A2^3 section of E8.

The three arguments to --colors list the color at each nonzero position.
    python3 experiments/e8_carries.py 11101010 --colors 01102 12210 20021
    python3 experiments/e8_carries.py 11001001001 --colors 00012 00012 01200 --modulus 5
    python3 experiments/e8_carries.py --support 000 001 002 110 220
Python 3.9+, standard library. See research/E8-carries.md.
"""

import argparse
from fractions import Fraction
from itertools import product
import json
from math import gcd, lcm

if __package__:
    from .adelic_windows import det, pivots
    from .colored_carry_experiments import UNITS, weights
else:
    from adelic_windows import det, pivots
    from colored_carry_experiments import UNITS, weights


TRIPLES = tuple("".join(c) for c in product("012", repeat=3))


def root(triple):
    """The fourth A2 coordinate is zero. Each pair uses the weight basis."""
    return tuple(t for color in triple for t in UNITS[int(color)])


def indicator(triple):
    """Delete one redundant color per site and retain the total row."""
    return tuple(int(c == a) for c in triple for a in "12") + (1,)


def matvec(a, x):
    return tuple(sum(u*v for u, v in zip(row, x)) for row in a)


def solve(a, b):
    """One rational solution or None, with no dependent columns used."""
    rows, cols = pivots(a)
    square = [[a[i][j] for j in cols] for i in rows]
    d = det(square)
    x = [Fraction(0) for _ in a[0]]
    for j in cols:
        repl = [[a[i][k] if k != j else b[i] for k in cols] for i in rows]
        x[j] = Fraction(det(repl), d)
    return x if matvec(a, x) == tuple(b) else None


def analyze(support):
    """A signed uniform-marginal certificate or a constant linear form."""
    labels = sorted(set(support))
    if not labels or not all(c in TRIPLES for c in labels):
        raise ValueError("expected nonempty support in {0,1,2} cubed")
    rows = [root(c) for c in labels]
    matrix = list(zip(*rows))
    augmented = [*matrix, (1,)*len(labels)]
    rank = len(pivots(matrix)[1])
    lift_rank = len(pivots(augmented)[1])
    data = dict(support=labels, root_rank=rank, augmented_rank=lift_rank)
    x = solve(augmented, [0]*6 + [1])
    if x is not None:
        den = lcm(*(t.denominator for t in x))
        coef = {c: int(t*den) for c, t in zip(labels, x) if t}
        if den not in (3, 6, 9, 12) or any(abs(t) > 3 for t in coef.values()):
            raise ArithmeticError("unexpected primitive relation")
        data.update(signed_weights=coef, each_marginal=den//3,
                    total_weight=den, constant_form=None)
    else:
        # Extend to a full basis to avoid accidental bad primes from
        # projecting a lower dimensional span onto an arbitrary minor.
        extended = rows + [root(c) for c in TRIPLES]
        basis = pivots(list(zip(*extended)))[1]
        f = solve([extended[j] for j in basis], [int(j < len(rows)) for j in basis])
        if f is None or matvec(rows, f) != (1,)*len(rows):
            raise ArithmeticError("invalid affine separator")
        den = lcm(*(t.denominator for t in f))
        if not any(d % den == 0 for d in (9, 18, 27, 36)):
            raise ArithmeticError("unexpected denominator prime")
        data.update(signed_weights=None, constant_form=[int(t*den) for t in f],
                    constant_value=den)
    return data


def lift_weights(labels, values, modulus, scalar=False):
    """Lift an accepted residue vector to the exact integral kernel.

    Use only the distinct columns in the rational solve. The denominator
    is a unit modulo the closing modulus by the complete-minor check.
    """
    cells = sorted(set(labels))
    matrix = list(zip(*(root(c) for c in cells)))
    if scalar:
        matrix.append((1,)*len(cells))
    first = {}
    g = dict.fromkeys(cells, 0)
    small = [v % modulus for v in values]
    for j, (c, val) in enumerate(zip(labels, small)):
        first.setdefault(c, j)
        g[c] += val
    rhs = matvec(matrix, list(g.values()))
    if any(t % modulus for t in rhs):
        return None
    y = solve(matrix, [t//modulus for t in rhs])
    if y is None:
        raise ArithmeticError("accepted residues have no rational preimage")
    den = lcm(*(t.denominator for t in y))
    if gcd(den, modulus) != 1:
        raise ArithmeticError("unexpected loss at a closing prime")
    # den * (small - modulus*y) is integral. Multiply by den^(-1)
    # modulo the modulus to recover the original residues.
    factor = den * pow(den, -1, modulus)
    out = [factor*t for t in small]
    for c, t in zip(cells, y):
        out[first[c]] -= modulus * int(factor*t)
    expanded = list(zip(*(root(c) for c in labels)))
    if (any(matvec(expanded, out)) or (scalar and sum(out))
            or any((a-b) % modulus for a, b in zip(values, out))):
        raise ArithmeticError("invalid integer lift")
    return out


def report(word, colors, modulus=None):
    if not word or set(word) - set("01") or "1" not in word:
        raise ValueError("expected binary support with a nonzero position")
    pos = [i for i, a in enumerate(word) if a == "1"]
    if len(colors) != 3 or any(len(c) != len(pos) or set(c) - set("012") for c in colors):
        raise ValueError("expected three color strings with one digit 0, 1 or 2 per active step")
    d = 2**len(word) - 3**len(pos)
    mod = abs(d) if modulus is None else modulus
    if mod <= 1 or d % mod:
        raise ValueError("the modulus must exceed 1 and divide the closing denominator")
    h = weights(pos)
    labels = ["".join(c) for c in zip(*colors)]
    carries = matvec(list(zip(*(root(c) for c in labels))), h)
    accepted = all(x % mod == 0 for x in carries)
    data = analyze(labels)
    scalar = sum(h) % mod == 0
    if accepted and not scalar and data["signed_weights"] is None:
        raise ArithmeticError("the support contradicts the saturation bound")
    lift = lift_weights(labels, h, mod, scalar)
    if (lift is not None) != accepted:
        raise ArithmeticError("invalid modular test")
    return dict(word=word, colors=list(colors), denominator=d, modulus=mod,
                full_closure_test=mod == abs(d), scalar_carry=sum(h),
                triple_carry=carries, triple_passes=accepted,
                scalar_passes=scalar, exact_kernel_lift=lift, support_certificate=data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("word", nargs="?")
    parser.add_argument("--support", nargs="+")
    parser.add_argument("--colors", nargs=3)
    parser.add_argument("--modulus", type=int)
    args = parser.parse_args()
    try:
        if args.support and not (args.word or args.colors or args.modulus is not None):
            data = analyze(args.support)
        elif args.word and args.colors and not args.support:
            data = report(args.word, args.colors, args.modulus)
        else:
            parser.error("use --support alone, or supply a word and --colors")
    except ValueError as error:
        parser.error(str(error))
    print(json.dumps(data, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
