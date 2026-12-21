"""Primitive-frequency exception at period 120. Python 3.9+, no dependencies.

From repository root:
    python3 experiments/primitive_frequency.py
    python3 experiments/primitive_frequency.py --first 100 --second 10000

See research/Primitive-frequency.md for the paper classification that
precedes this finite test. We do not iterate through all 2^120 words.
"""

import argparse
from fractions import Fraction
from itertools import product
import json
from math import gcd, prod

if __package__:
    from .cycle_rank_certificate import orders
    from .trace_period_lattice import cycle, factors
else:
    from cycle_rank_certificate import orders
    from trace_period_lattice import cycle, factors


def sign_block(first, second):
    """Two adjacent complementary pairs, odd levels p and r."""
    p, r = len(first), len(second)
    if not (3 <= p < r and p % 2 and r % 2
            and factors(p) == {p: 1} and factors(r) == {r: 1}):
        raise ValueError("use two distinct increasing odd prime lengths")
    if set(first) != {0, 1} or set(second) != {0, 1}:
        raise ValueError("each string must have both bits")
    word = []
    for u in range(2*p*r):
        for bits in (first, second):
            a = (u % 2) ^ bits[u % len(bits)]
            word.extend([a, 1-a])
    return word


def part(bits):
    """The antiperiodic solution of 16 F(u+1) = 9 F(u) + sign(u)."""
    p = len(bits)
    h = sum(16**i * 9**(p-1-i) * (-1)**(i+a) for i, a in enumerate(bits))
    return Fraction(-h, 16**p+9**p)


def spectrum(first, second):
    word = sign_block(first, second)
    n = len(word)
    xs, q, _ = cycle(word)
    active = orders(xs)
    assert active == [d for d in range(1, n) if n % d == 0]
    assert all(q < x < 2*q for x in xs[::2])
    assert q > n//2
    # An independent calculation needs only the two short input lists.
    z = 3*part(first) + 4*part(second)
    assert (3+z)/2 == Fraction(xs[0], q) and z.denominator == q
    m = 16**len(first)+9**len(first)
    d = 16**len(second)+9**len(second)
    assert gcd(m, d) == 25 and (m*d//25) % q == 0
    rank = sum(prod((p-1)*p**(e-1) for p, e in factors(t).items())
               for t in active)
    assert rank == n - 4*(len(first)-1)*(len(second)-1)
    return word, xs, q, active, rank


def cube(xs, q, p, r, *, zero=7, levels=(1, 1)):
    """Check the Walsh transition for opposite differences (7) or sums (3)."""
    assert zero in (3, 7)
    n = len(xs)
    offsets = [a*(n//2) + b*levels[0]*(n//p) + c*levels[1]*(n//r)
               for a, b, c in product(range(2), repeat=3)]
    assert len(set(t % n for t in offsets)) == 8
    signs = [[(-1)**bin(i & j).count("1") for j in range(8)] for i in range(8)]
    samples = []
    prev = None
    for t in range(n+1):
        x = [xs[(t+j) % n] for j in offsets]
        y = [2*a+q for a in x]
        sums = [sum(a*b for a, b in zip(row, y)) for row in signs]
        assert all(a % 8 == 0 for a in sums)
        v = [a//8 for a in sums]
        mask, = [j for j, a in enumerate(v) if a % 2]
        s = (-1)**x[0]
        assert all((-1)**a == s*b for a, b in zip(x, signs[mask]))
        assert mask in ((4, 5, 6) if zero == 7 else (0, 2, 4, 5))
        assert v[zero] == v[zero ^ mask] == 0
        if prev is not None:
            u, eps, k = prev
            assert all(2*v[j] == 2*u[j] - eps*u[j ^ k] + q*(j == 0) for j in range(8))
            assert v[zero ^ k] == 0
        if t < 4:
            samples.append(dict(time=t, parity="".join(str(a % 2) for a in x),
                                mask=f"{mask:03b}", shifted_Walsh=v))
        prev = v, s, mask
    return dict(input=[xs[j % n] for j in offsets], steps_checked=n, sample=samples)


def digits(seq):
    return "".join(map(str, seq))


def example(first, second):
    w, xs, q, active, rank = spectrum(first, second)
    return dict(first=digits(first), second=digits(second), period=len(w), odd_steps=sum(w),
                q=q, start=xs[0], minimum=min(xs), rank=rank, active_orders=active,
                cube=cube(xs, q, len(first), len(second)))


def census():
    aligned, marked, reps = 0, set(), {}
    for f in product(range(2), repeat=3):
        for g in product(range(2), repeat=5):
            if len(set(f)) < 2 or len(set(g)) < 2:
                continue
            w, xs, q, active, rank = spectrum(f, g)
            assert q == 213771625
            assert active == [d for d in range(1, 120) if 120 % d == 0]
            assert rank == 88
            aligned += 1
            word = digits(w)
            for j in range(4):
                key = word[j:] + word[:j]
                assert key not in marked
                marked.add(key)
            j = xs.index(min(xs))
            key = word[j:] + word[:j]
            assert reps.setdefault(key, xs[j]) == xs[j]
    assert (aligned, len(marked), len(reps)) == (180, 720, 6)
    assert all(all(w[j:]+w[:j] in marked for j in range(120)) for w in reps)
    return dict(aligned=aligned, marked=len(marked), cycles=len(reps),
                q=213771625, rank=88, minimum_numerators=sorted(reps.values()))


def main():
    if not __debug__:
        raise RuntimeError("Run without -O to enable certificate checks.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first", help="nonconstant binary string of odd prime length")
    parser.add_argument("--second", help="nonconstant binary string of larger odd prime length")
    args = parser.parse_args()
    if args.first is None and args.second is None:
        result = dict(period_120=census(),
                      example=example((1, 0, 0), (1, 0, 0, 0, 0)))
    else:
        if not args.first or not args.second or set(args.first+args.second) - set("01"):
            parser.error("supply two binary strings")
        try:
            result = example(tuple(map(int, args.first)), tuple(map(int, args.second)))
        except ValueError as err:
            parser.error(str(err))
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
