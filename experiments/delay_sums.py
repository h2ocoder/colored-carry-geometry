"""Minimum modular triangle cost and a lift attaining it. Standard library.

    python3 experiments/delay_sums.py --seed 3 --delay 6 --modulus 72
    python3 experiments/delay_sums.py --cycle 1 2 4 3 --modulus 25

See research/Sums-of-delays.md. The monic lift is given coefficient
first, including its last (leading) 1. The costs use binary logarithms.
"""

import argparse
import json
from math import gcd, log2

if __package__:
    from .adelic_windows import factors, layers, path
    from .carry_window import cutoff, matrix, record
else:
    from adelic_windows import factors, layers, path
    from carry_window import cutoff, matrix, record


def solve(a, b, n, p, h):
    """One solution to a x = b mod p^h by unit pivots and division by p."""
    m = p**h
    if not a or h == 0:
        return [0]*n
    rows = [[t % m for t in row]+[v % m] for row, v in zip(a, b)]
    piv = []
    # Use each unit pivot to remove its variable from the other rows.
    left = list(range(n))
    for j in range(n):
        i = next((i for i, row in enumerate(rows) if row[j] % p), None)
        if i is None:
            continue
        u = rows.pop(i)
        w = pow(u[j], -1, m)
        u = [t*w % m for t in u]
        for row in rows:
            if row[j]:
                c = row[j]
                row[:] = [(t-c*s) % m for t, s in zip(row, u)]
        piv.append((j, u))
        left.remove(j)
    if any(row[-1] % p for row in rows):
        raise ValueError("inconsistent residues")
    x = [0]*n
    if left and rows:
        y = solve([[row[j]//p for j in left] for row in rows],
                  [row[-1]//p for row in rows], len(left), p, h-1)
        for j, t in zip(left, y):
            x[j] = t
    elif any(row[-1] for row in rows):
        raise ValueError("inconsistent constant row")
    for j, u in reversed(piv):
        x[j] = (u[-1]-sum(t*s for t, s in zip(u, x))) % m
    if any((sum(t*s for t, s in zip(row, x))-v) % m for row, v in zip(a, b)):
        raise ArithmeticError("incorrect modular solution")
    return x


def separable_lift(polynomials):
    """CRT, then reduce to X^r-1 at an auxiliary prime away from r M."""
    r = max(len(f) for m, f in polynomials)-1
    if r == 0:
        return [1], None
    modulus, result = 1, [0]*r
    for m, f in polynomials:
        padded = [0]*(r+1-len(f)) + f
        inv = pow(modulus, -1, m)
        result = [x+modulus*((y-x)*inv % m) for x, y in zip(result, padded)]
        modulus *= m
    aux = 2
    while gcd(aux, modulus*r) != 1 or factors(aux) != {aux: 1}:
        aux += 1
    inv = pow(modulus, -1, aux)
    for i, x in enumerate(result):
        y = -1 if i == 0 else 0
        lifted = x+modulus*((y-x)*inv % aux)
        result[i] = lifted if 2*lifted <= modulus*aux else lifted-modulus*aux
    return result+[1], aux


def price(a, width, modulus):
    """Use on the cycle or carry matrices in the note, not arbitrary data."""
    if modulus <= 1 or width < 1:
        raise ValueError("need positive width and modulus greater than one")
    polynomials, local = [], []
    for p, h in factors(modulus).items():
        m = p**h
        ranks = layers(a, p, h)
        r = ranks[-1]
        if r == width:
            f = [-1]+[0]*(r-1)+[1]
        else:
            f = solve([row[:r] for row in a], [-row[r] for row in a], r, p, h) + [1]
            if any(sum(row[i+j]*v for j, v in enumerate(f)) % m
                   for row in a for i in range(width-r)):
                raise ArithmeticError("recurrence failed at a later origin")
        polynomials.append((m, f))
        local.append(dict(prime=p, depths=ranks))
    f, aux = separable_lift(polynomials)
    r = len(f)-1
    if any(sum(row[i+j]*v for j, v in enumerate(f)) % modulus
           for row in a for i in range(width-r)):
        raise ArithmeticError("merged recurrence failed")
    return dict(modulus=modulus, local=local, order=r, cost_bits=round(1.5*log2(max(1, r)), 8),
                monic_lift=f, auxiliary_prime=aux)


def extend(values, f, count):
    """Compute the integral lift. One list represents all three time sites."""
    r = len(f)-1
    if not r:
        return [0]*count
    if len(values) < r or f[-1] != 1:
        raise ValueError("need a monic recurrence and its initial values")
    out = list(values[:r])
    while len(out) < count:
        out.append(-sum(c*t for c, t in zip(f, out[-r:])))
    return out[:count]


def cyclic(xs, modulus):
    n = len(xs)
    a = [xs[j:]+xs[:j] for j in range(n)]
    result = price(a, n, modulus)
    # Check every attainable i+j+l, including sums wrapping twice.
    zs = extend(xs, result["monic_lift"], 3*n-2)
    if any((z-xs[i % n]) % modulus for i, z in enumerate(zs)):
        raise ArithmeticError("integral model failed on a cyclic time sum")
    return dict(period=n, sums_checked=len(zs), **result)


def window(seed, k, lag, modulus):
    if k < 0 or lag < 0 or modulus <= 1:
        raise ValueError("need nonnegative delays and modulus greater than one")
    h = max(factors(modulus).values())
    steps = max(cutoff(k+lag), cutoff(lag)+h*k)
    xs = path(seed, steps)
    code, bits = record(xs)
    a = matrix(code, bits, k, lag)
    result = price(a, k+1, modulus)
    for row in a:
        zs = extend(row, result["monic_lift"], 2*k+1)
        if any((z-x) % modulus for z, x in zip(zs, row)):
            raise ArithmeticError("integral model failed on the observed triangle")
    defect = result["order"] < k+1
    return dict(seed=seed, delay=k, lag=lag, steps=steps, state_at_delay=xs[k],
                cycle_by=k if defect else None, **result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--seed", type=int)
    mode.add_argument("--cycle", type=int, nargs="+", help="one turn of any integer sequence")
    parser.add_argument("--delay", type=int)
    parser.add_argument("--lag", type=int)
    parser.add_argument("--modulus", type=int, required=True)
    args = parser.parse_args()
    try:
        if args.seed is not None:
            if args.delay is None:
                parser.error("--seed requires --delay")
            result = window(args.seed, args.delay, 2 if args.lag is None else args.lag,
                            args.modulus)
        else:
            if args.delay is not None or args.lag is not None:
                parser.error("--cycle takes neither --delay nor --lag")
            result = cyclic(args.cycle, args.modulus)
    except ValueError as err:
        parser.error(str(err))
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
