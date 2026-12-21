"""Opposite-point sums on an even rational Collatz cycle.

Run without arguments for the period-120 census and modular checks.
    python3 experiments/opposite_points.py --common 10100 --split 100
The two nonconstant binary strings may have distinct odd prime lengths
in either order. See research/Opposite-points.md and research/Split-pairs.md.
Python 3.9+, standard library.
"""
import argparse
from fractions import Fraction
from itertools import product
import json
from math import prod

if __package__:
    from .adelic_windows import layers
    from .cycle_rank_certificate import orders
    from .delay_sums import cyclic
    from .primitive_frequency import cube, digits, part
    from .trace_period_lattice import cycle, factors
else:
    from adelic_windows import layers
    from cycle_rank_certificate import orders
    from delay_sums import cyclic
    from primitive_frequency import cube, digits, part
    from trace_period_lattice import cycle, factors


def blocks(common, split):
    """Generate the two common steps followed by the two split steps."""
    p, r = len(common), len(split)
    if p == r or any(t < 3 or factors(t) != {t: 1} for t in (p, r)):
        raise ValueError("use two distinct odd prime lengths")
    if set(common) != {0, 1} or set(split) != {0, 1}:
        raise ValueError("use both bits in each string")
    word = []
    for u in range(2*p*r):
        a = common[u % p]
        b = (u % 2) ^ split[u % r]
        word.extend([a, 1-a, b, 1-b])
    return word


def spectrum(common, split):
    p, r = len(common), len(split)
    word = blocks(common, split)
    xs, q, _ = cycle(word)
    n = len(xs)
    assert all(q < x < 2*q for x in xs[::2]) and q > n//2
    # Independent short formula, even at very large denominators.
    c = sum(16**i * 9**(p-1-i) * (-1)**a for i, a in enumerate(common))
    z = 3*Fraction(c, 16**p - 9**p) + 4*part(split)
    assert (3+z)/2 == Fraction(xs[0], q)
    assert (16**p-9**p)*(16**r+9**r) % q == 0
    active = orders(xs)
    assert active == [d for d in range(1, n+1)
                      if n % d == 0 and d not in (p*r, 2*p*r, 4*p*r)]
    rank = sum(prod((v-1)*v**(a-1) for v, a in factors(d).items()) for d in active)
    assert rank == n - 4*(p-1)*(r-1)
    sums = [x+xs[i+n//2] for i, x in enumerate(xs[:n//2])]
    assert orders(sums) == [d for d in active if (n//2) % d == 0]
    assert all(sums[i] + sums[(i+n//p+n//r) % (n//2)] ==
               sums[(i+n//p) % (n//2)] + sums[(i+n//r) % (n//2)]
               for i in range(n//2))
    return word, xs, q, active, rank


def example(common, split):
    w, xs, q, active, rank = spectrum(common, split)
    return dict(common=digits(common), split=digits(split), period=len(w), q=q,
                start=xs[0], minimum=min(xs), rank=rank, active_orders=active,
                cube=cube(xs, q, len(common), len(split), zero=3))


def check_layers(xs, q, p, r):
    """Layers through two extra powers. Also construct the two integral models."""
    mat = [xs[j:]+xs[:j] for j in range(120)]
    local = {p: layers(mat, p, h+2) for p, h in factors(q).items()}
    for m, order in [(q, 32), (q*q, 88)]:
        assert cyclic(xs, m)["order"] == order
    # A degree-32 annihilator from the periodic and antiperiodic signs.
    # Its terms are 1, S^(4p), S^(4r), S^(4p+4r).
    a = 9*pow(16, -1, q) % q
    for i in range(120):
        assert (xs[(i+4*p+4*r) % 120] + a**r * xs[(i+4*p) % 120]
                - a**p * xs[(i+4*r) % 120] - a**(p+r)*xs[i]) % q == 0
    return local


def census():
    # The representatives used by the interactive explorer.
    five = ["10000", "11000", "10100", "11100", "10110", "11110"]
    choices = [*product(["100", "011"], five[:3]), *product(five, ["100"])]
    marked, orbits = set(), {}
    for p, r in ((3, 5), (5, 3)):
        for b in product(range(2), repeat=p):
            for c in product(range(2), repeat=r):
                if len(set(b)) < 2 or len(set(c)) < 2:
                    continue
                word, xs, q, active, rank = spectrum(b, c)
                assert rank == 88 and q == (3729373375 if p == 3 else 4774467775)
                for i in range(4):
                    key = tuple(word[i:]+word[:i])
                    assert key not in marked
                    marked.add(key)
                key = min(xs)
                assert orbits.setdefault(key, q) == q
    assert len(marked) == 1440 and len(orbits) == 12
    samples, steps = [], 0
    for first, second in choices:
        b, c = tuple(map(int, first)), tuple(map(int, second))
        p, r = len(b), len(c)
        word, xs, q, active, rank = spectrum(b, c)
        assert orbits.pop(min(xs)) == q
        assert all(tuple(word[i:]+word[:i]) in marked for i in range(120))
        for j, k in product(range(1, p), range(1, r)):
            steps += cube(xs, q, p, r, zero=3, levels=(j, k))["steps_checked"]
        samples.append(dict(common=first, split=second, minimum=min(xs), q=q,
                            layers=check_layers(xs, q, p, r)))
    assert not orbits and steps == 11520
    return dict(period=120, aligned=len(marked)//4, marked=len(marked),
                cycles=len(samples), active_orders=active, rank=rank,
                order_mod_q=32, order_mod_q_squared=88,
                cube_steps=steps, layers_through_two_extra_powers=samples)


def main():
    if not __debug__:
        raise RuntimeError("Run without -O to enable certificate checks.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--common")
    parser.add_argument("--split")
    args = parser.parse_args()
    if args.common is None and args.split is None:
        result = census()
    else:
        if not args.common or not args.split or set(args.common + args.split) - set("01"):
            parser.error("supply two binary strings")
        try:
            result = example(tuple(map(int, args.common)), tuple(map(int, args.split)))
        except ValueError as err:
            parser.error(str(err))
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
