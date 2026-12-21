"""Binary states and incoming carries for the shortened Collatz rule.

Python 3.9+, standard library. From the project root try
    python3 experiments/carry_window.py 27 --delay 8
    python3 experiments/carry_window.py 3 --delay 6 --steps 27
    python3 experiments/carry_window.py 5 --omega 2 --delay 8
The default length tests the ordinary and lag-two matrices on the same path.
Tensor costs use the formula in research/Carry-window-tensors.md. The class
multiplicities are exact, while the displayed cost in bits is rounded.
"""

import argparse
from collections import Counter
import json
from math import gcd, log2

if __package__:
    from .adelic_windows import det, factors, path, pivots
else:
    from adelic_windows import det, factors, path, pivots


def cutoff(k):
    return k * (k + 3) // 2


def add(x, bits, active, low_carry):
    """Pack c_j, incoming at output position j. Also compute the next state.

    This uses an ordinary binary adder. In particular the last incoming
    carry must be computed even if the next state no longer fits.
    """
    if bits < 1 or not 0 <= x < 1 << bits:
        raise ValueError("state does not fit the positive bit width")
    incoming = low_carry
    carries = output = 0
    for j in range(bits):
        carries |= incoming << j
        total = ((x >> (j+1)) & 1) + active * ((x >> j) & 1) + incoming
        output |= (total & 1) << j
        incoming = total >> 1
    return carries, output + (incoming << bits)


def carry_word(x, bits):
    return add(x, bits, x & 1, x & 1)


def lattice_step(z, bits):
    """The two signed coordinates share a multiplier. Store 4*bits positions."""
    a, b = z
    both = (a & b) & 1
    active = (a | b) & 1
    packed, out = 0, []
    for j, x in enumerate(z):
        low = both if x < 0 else (x & 1) - both
        c, nxt = add(abs(x), bits, active, low)
        packed |= (abs(x) | (c << bits)) << (2*j*bits)
        out.append(-nxt if x < 0 else nxt)
    return packed, tuple(out)


def lattice_record(z, steps):
    """Allocate the least common magnitude width after a first pass."""
    if steps < 0:
        raise ValueError("need nonnegative length")
    points = [z]
    for _ in range(steps):
        a, b = points[-1]
        active = (a | b) & 1
        both = (a & b) & 1
        points.append(tuple(((1+2*active)*x + (x & 1) - 2*both)//2 for x in (a, b)))
    bits = max(1, max(abs(x).bit_length() for pair in points for x in pair))
    code = []
    for t, point in enumerate(points):
        packed, nxt = lattice_step(point, bits)
        if t < steps and nxt != points[t+1]:
            raise ArithmeticError("magnitude adder disagrees with signed coordinates")
        code.append(packed)
    return points, code, bits


def record(xs, bits=None):
    """Return packed observations, checking the step and internal overflow."""
    if not xs:
        raise ValueError("empty path")
    if bits is None:
        bits = max(1, max(xs).bit_length())
    code = []
    for t, x in enumerate(xs):
        c, nxt = carry_word(x, bits)
        if nxt != (x//2 + (x & 1)*(x+1)):
            raise ArithmeticError("binary addition disagrees with the scalar rule")
        if t+1 < len(xs) and nxt != xs[t+1]:
            raise ValueError("not a shortened Collatz path")
        code.append(x | (c << bits))
    return code, bits


def matrix(code, bits, k, lag=0):
    """Rows (time, bit), columns 0..k. For lag>0 take d(t+lag)-d(t)."""
    if k < 0 or lag < 0 or len(code) <= k + lag:
        raise ValueError("need at least delay + lag steps")
    rows = []
    for j in range(2*bits):
        ds = [(c >> j) & 1 for c in code]
        if lag:
            ds = [a-b for a, b in zip(ds[lag:], ds)]
        # Zero rows can be discarded at every place.
        if any(ds):
            rows.extend(ds[i:i+k+1] for i in range(len(ds)-k))
    return rows


def mod_pivots(a, p):
    """First independent columns and original witness rows over F_p."""
    if p < 2 or factors(p) != {p: 1}:
        raise ValueError("expected a prime")
    basis = {}
    for i, row in enumerate(a):
        v = [x % p for x in row]
        for j in sorted(basis):
            if v[j]:
                v = [(x - v[j]*y) % p for x, y in zip(v, basis[j][1])]
        j = next((j for j, x in enumerate(v) if x), None)
        if j is not None:
            inv = pow(v[j], -1, p)
            basis[j] = (i, [inv*x % p for x in v])
            if len(basis) == len(row):
                break
    cols = sorted(basis)
    return [basis[j][0] for j in cols], cols


def direction(column, p):
    """Canonical nonzero column up to scaling over Q or F_p."""
    if p is None:
        lead = next((x for x in column if x), 0)
        if not lead:
            return None
        divisor = gcd(*column) * (1 if lead > 0 else -1)
        return tuple(x // divisor for x in column)
    lead = next((x % p for x in column if x % p), 0)
    if not lead:
        return None
    inv = pow(lead, -1, p)
    return tuple(x * inv % p for x in column)


def flag_counts(classes, sizes, p):
    """Assign each column to the first span containing it, over Q or F_p.

    A new pivot gives a basis element after eliminating the earlier ones.
    For a dependent column, the last pivot used is its least flag level.
    """
    basis, counts = [], []
    for col, size in zip(classes, sizes):
        v = col
        level = None
        for i, (j, row) in enumerate(basis):
            if v[j]:
                level = i
                updated = (row[j]*x - v[j]*y for x, y in zip(v, row))
                v = tuple(updated) if p is None else tuple(x % p for x in updated)
        j = next((j for j, x in enumerate(v) if x), None)
        if j is not None:
            level = len(basis)
            if p is None:
                divisor = gcd(*v)
                v = tuple(x // divisor for x in v)
            basis.append((j, v))
            counts.append(0)
        counts[level] += size
    return counts


def wire_bounds(a, columns, p=None):
    """Bounds on the optimal triangle cost for W(a), exactly or modulo p.

    The independent representatives are selected in descending class size.
    Integer multiplicities determine the formulas without floating point.
    """
    if p is not None and (p < 2 or factors(p) != {p: 1}):
        raise ValueError("expected a prime")
    if any(len(row) != columns for row in a):
        raise ValueError("column count does not match the matrix")
    counts = Counter(direction(col, p) for col in zip(*a))
    counts.pop(None, None)
    classes = sorted(counts, key=counts.get, reverse=True)
    sizes = [counts[u] for u in classes]
    reps = list(map(list, zip(*classes)))
    _, chosen = pivots(reps) if p is None else mod_pivots(reps, p)
    independent = [sizes[j] for j in chosen]
    live = sum(sizes)
    flag = sizes if len(chosen) == len(classes) else flag_counts(classes, sizes, p)

    def charge(partition):
        return 1.5 * log2(sum(t**(2/3) for t in partition)) if partition else 0.0

    lower = charge(flag)
    return dict(class_sizes=sizes, independent_sizes=independent, flag_sizes=flag,
                zero_columns=columns-live, exact=len(classes) == len(chosen),
                approx_bits=[round(lower, 6), round(charge(sizes), 6)])


def profile(code, bits, k, lag, primes):
    """At the sample cutoff a defect certifies cycle entry by k."""
    n = len(code)-1
    a = matrix(code, bits, k, lag)
    ranks, minors, costs = {}, {}, {}
    for label in ["Q", *primes]:
        rows, cols = pivots(a) if label == "Q" else mod_pivots(a, label)
        ranks[str(label)] = len(cols)
        costs[str(label)] = wire_bounds(a, k+1, None if label == "Q" else label)
        if len(costs[str(label)]["independent_sizes"]) != len(cols):
            raise ArithmeticError("inconsistent column ranks")
        if len(cols) == k+1:
            minors[str(label)] = abs(det([a[i] for i in rows]))
    threshold = cutoff(k+lag)
    certified = n >= threshold and min(ranks.values()) < k+1
    return dict(columns=k+1, time_origins=n-k-lag+1, bit_rows=2*bits,
                lag=lag, ranks=ranks, minimum_steps=threshold,
                return_certified=certified, cycle_by=k if certified else None,
                full_minor_abs=minors, minors_certify_all_fields=gcd(*minors.values()) == 1,
                tensor_cost=costs)


def report(seed, k, steps=None, primes=(2, 3, 5, 7), lag=2):
    if seed <= 0 or k <= 0 or lag <= 0:
        raise ValueError("need positive seed, delay and lag")
    if steps is None:
        steps = cutoff(k+lag)
    if steps < k:
        raise ValueError("need steps >= delay")
    xs = path(seed, steps)
    code, bits = record(xs)
    out = dict(seed=seed, steps=steps, bits=bits, delay=k,
               first_one=xs.index(1) if 1 in xs else None,
               ordinary=profile(code, bits, k, 0, primes))
    if steps >= k+lag:
        out["lag_two" if lag == 2 else f"lag_{lag}"] = profile(code, bits, k, lag, primes)
    return out


def lattice_report(a, b, k, steps=None, primes=(2, 3, 5, 7)):
    if k <= 0:
        raise ValueError("need positive delay")
    if steps is None:
        steps = cutoff(k)
    if steps < k:
        raise ValueError("need steps >= delay")
    points, code, bits = lattice_record((a, b), steps)
    seen, repeat = {}, None
    for t, point in enumerate(points):
        if point in seen:
            repeat = [seen[point], t]
            break
        seen[point] = t
    return dict(seed=[a, b], steps=steps, bits_per_coordinate=bits, delay=k,
                first_repeat=repeat, ordinary=profile(code, 2*bits, k, 0, primes))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("seed", type=int, help="scalar seed or first lattice coordinate")
    parser.add_argument("--omega", type=int, help="second coordinate for a lattice orbit")
    parser.add_argument("--delay", type=int, default=8)
    parser.add_argument("--lag", type=int, help="scalar difference lag (default 2)")
    parser.add_argument("--steps", type=int, help="default B(delay + lag) or B(delay) on lattice")
    parser.add_argument("--primes", nargs="+", type=int, default=[2, 3, 5, 7])
    args = parser.parse_args()
    try:
        if args.omega is None:
            lag = 2 if args.lag is None else args.lag
            data = report(args.seed, args.delay, args.steps, args.primes, lag)
        elif args.lag is not None:
            parser.error("--lag is available on scalar paths")
        else:
            data = lattice_report(args.seed, args.omega, args.delay, args.steps, args.primes)
    except ValueError as error:
        parser.error(str(error))
    print(json.dumps(data, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
