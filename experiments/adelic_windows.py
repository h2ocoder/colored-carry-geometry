"""Exact finite Hankel tests for one shortened Collatz orbit (Python 3.9+).

Examples from the project root:
    python3 experiments/adelic_windows.py --seed 27 --steps 40 --width 7
    python3 experiments/adelic_windows.py --word 00101101
    python3 experiments/adelic_windows.py --line 1 --rows 240 --width 100
Use check_adelic_windows.py for the independent checks and recorded results.
"""

import argparse
import json
from math import gcd

if __package__:
    from .trace_period_lattice import cycle, factors, step
else:
    from trace_period_lattice import cycle, factors, step


def path(seed, steps, q=1):
    """Integers representing one orbit with a fixed positive odd denominator q."""
    if seed <= 0 or q <= 0 or q % 2 == 0 or steps < 0:
        raise ValueError("need a positive numerator, a positive odd q and steps >= 0")
    xs = [seed]
    for _ in range(steps):
        xs.append(step(xs[-1], q))
    return xs


def hankel(xs, columns):
    if not 1 <= columns <= len(xs):
        raise ValueError("column count must be in [1, number of observations]")
    return [xs[i:i + columns] for i in range(len(xs) - columns + 1)]


def det(matrix):
    """Bareiss determinant with row pivots. All divisions are exact."""
    a = [list(row) for row in matrix]
    n = len(a)
    if any(len(row) != n for row in a):
        raise ValueError("determinant needs a square matrix")
    previous, sign = 1, 1
    for j in range(n):
        p = next((i for i in range(j, n) if a[i][j]), None)
        if p is None:
            return 0
        if j != p:
            sign = -sign
            a[j], a[p] = a[p], a[j]
        pivot = a[j][j]
        for i in range(j + 1, n):
            for k in range(j + 1, n):
                num = pivot * a[i][k] - a[i][j] * a[j][k]
                a[i][k], remainder = divmod(num, previous)
                if remainder:
                    raise ArithmeticError("inexact Bareiss division")
        previous = pivot
    return sign * previous


def pivots(matrix):
    """Original row and column indices of a maximal nonsingular minor over Q."""
    basis = {}
    for i, row in enumerate(matrix):
        v = list(row)
        for j in sorted(basis):
            if v[j]:
                u = basis[j][1]
                v = [u[j] * t - v[j] * s for s, t in zip(u, v)]
                content = gcd(*v)
                if content > 1:
                    v = [t // content for t in v]
        j = next((a for a, value in enumerate(v) if value), None)
        if j is not None:
            basis[j] = (i, v)
            if len(basis) == len(row):
                break
    cols = sorted(basis)
    return [basis[j][0] for j in cols], cols


def layers(matrix, p, depth):
    """Smith ranks through p**depth, for prime p.

    When a unit remains, clear its column over the current residue ring.
    When none remains, divide the whole residual block by p and lower
    the precision by one. A pivot stays active at all deeper layers.
    """
    if depth < 1 or p < 2 or factors(p) != {p: 1}:
        raise ValueError("need a prime and depth >= 1")
    modulus = p**depth
    a = [[v % modulus for v in row] for row in matrix]
    answer = []
    rank = 0
    for _ in range(depth):
        while a:
            unit = next(((i, j) for i, row in enumerate(a)
                         for j, v in enumerate(row) if v % p), None)
            if unit is None:
                break
            i, j = unit
            row = a.pop(i)
            inv = pow(row.pop(j), -1, modulus)
            for k, rest in enumerate(a):
                c = rest.pop(j) * inv % modulus
                a[k] = [(v - c * w) % modulus for v, w in zip(rest, row)]
            rank += 1
        answer.append(rank)
        a = [[v // p for v in row] for row in a]
        modulus //= p
    return answer


def seed_bound(seed, q, steps, k):
    """Squared integer form of (1) of Adelic-windows.md."""
    if k < 1 or steps < k * (k + 3) // 2:
        return False
    t = k * (k - 1)
    return 2**(2 * (steps - 2*k + 2 + t)) > k**k * (seed + q)**(2*k) * 3**(2*t)


def root_bound(seed, q, steps, k):
    """The period-splitting bound (1') uses just two integer powers."""
    return (k >= 1 and steps >= k*(k+3)//2
            and 2**(steps-k+1) > (seed+q)*3**(k-1))


def prefix_report(seed, steps, k, q=1):
    """The valuation version uses the first dependent column, if it exists."""
    if not 1 <= k <= steps:
        raise ValueError("need 1 <= width <= steps")
    xs = path(seed, steps, q)
    h = hankel(xs, k + 1)
    rows, cols = pivots(h)
    report = dict(seed=seed, q=q, steps=steps, columns=k + 1, rows=len(h),
                  rank=len(cols), seed_bound=seed_bound(seed, q, steps, k),
                  root_bound=root_bound(seed, q, steps, k),
                  valuation_certificate=False, return_certified=False)
    if len(cols) == k + 1:
        minor = det([h[i] for i in rows])
        report.update(minor_rows=rows, minor_abs=abs(minor))
        return report
    r = next(i for i in range(k + 1) if i not in cols)
    length = steps - k + r
    report.update(first_dependence=r, fitted_steps=length)
    if length < r * (r + 3) // 2:
        return report
    delta = det([row[:r] for row in h[:r]])
    if not delta:
        raise ArithmeticError("first dependent column has a singular leading block")
    exponent = length - 2*r + 2
    report.update(determinant=delta, required_power=exponent,
                  valuation_certificate=bool(delta % 2**exponent))
    report["return_certified"] = (report["seed_bound"] or report["root_bound"]
                                  or report["valuation_certificate"])
    return report


def cycle_report(word):
    """Profile a primitive positive rational word at the factors of D."""
    if not word or set(word) - {"0", "1"}:
        raise ValueError("expected a binary word")
    bits = tuple(map(int, word))
    n = len(bits)
    if sum(bits) == 0 or 3**sum(bits) >= 2**n:
        raise ValueError("need at least one odd step and positive D")
    if word in (word + word)[1:-1]:
        raise ValueError("word must have least period equal to its length")
    xs, q, denominator = cycle(bits)
    a = hankel(xs + xs[:-1], n)
    order = len(pivots(a)[1])
    local = []
    for p, h in factors(denominator).items():
        ranks = layers(a, p, h)
        for j, r in enumerate(ranks, 1):
            modulus = p**j
            period = next(t for t in range(1, n + 1) if n % t == 0 and all(
                (xs[i] - xs[(i + t) % n]) % modulus == 0 for i in range(n)))
            local.append(dict(prime=p, depth=j, period=period, order=r))
    return dict(word=word, D=denominator, q=q, numerators=xs, order=order, layers=local)


def line_bits(seed, n):
    """Correction colors 0 and 1 on the expanding line (a,-1-a)."""
    if seed < 1 or n < 0:
        raise ValueError("need a positive line seed and nonnegative length")
    a, bits = seed, []
    for _ in range(n):
        bits.append(a % 2)
        a = (3*a + bits[-1]) // 2
    return bits


def line_bound(seed, rows, columns):
    """Largest box size and the resulting lower rank bound, with integer powers."""
    if min(seed, rows, columns) < 1:
        raise ValueError("need positive seed, row count and column count")
    k = columns
    box = min(2**(rows+k) // (2*(seed+1)*3**k),
              (seed*3**rows - 1) // (k * 2**(rows+k-1)))
    target = (box+1)**k
    rank, size = 0, 1
    while size < target:
        rank += 1
        size *= k*box + 1
    return box, rank


def line_report(seed, rows, columns):
    n = rows + columns - 1
    bits = line_bits(seed, n)
    box, bound = line_bound(seed, rows, columns)
    # Padding a relation by successive shifts transfers the lower bound.
    best, witness = 0, None
    for k in range(columns, min(n, 2*columns) + 1):
        _, low = line_bound(seed, n+1-k, k)
        if low > best:
            best, witness = low, k
        if best >= columns:
            break
    a = hankel(bits, columns)
    return dict(seed=seed, rows=rows, columns=columns, digits=n, box=box,
                direct_bound=bound, certified_order=min(best, columns),
                bounding_width=witness, rank=len(pivots(a)[1]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--seed", type=int, help="positive scalar numerator")
    mode.add_argument("--word", help="small primitive rational cycle word (trial division of D)")
    mode.add_argument("--line", type=int, help="positive expanding-line seed")
    parser.add_argument("--q", type=int, default=1, help="odd scalar denominator")
    parser.add_argument("--steps", type=int, default=40)
    parser.add_argument("--width", type=int, default=7,
                        help="maximal scalar delay or number of color columns")
    parser.add_argument("--rows", type=int, default=240, help="expanding-line rows")
    args = parser.parse_args()
    try:
        if args.word is not None:
            result = cycle_report(args.word)
        elif args.line is not None:
            result = line_report(args.line, args.rows, args.width)
        else:
            result = prefix_report(args.seed, args.steps, args.width, args.q)
    except ValueError as error:
        parser.error(str(error))
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
