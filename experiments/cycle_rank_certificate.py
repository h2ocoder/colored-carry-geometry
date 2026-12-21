"""Exact certificate for research/Cycle-rank-certificate.md.

Python 3.9+ with a GCC or Clang C++17 compiler supporting unsigned __int128.
The default run uses a small-factor sieve. --cross-check also runs an
exhaustive traversal without the sieve and compares the denominator lists.
"""

import argparse
from fractions import Fraction
from itertools import combinations, product
import json
from math import gcd, prod
import os
from pathlib import Path
import subprocess
import tempfile

if __package__:
    from .trace_period_lattice import cycle, factors
else:
    from trace_period_lattice import cycle, factors

SCALE = 1 << 90
CAP = 5_000_000
PAIR_CAP = 53_831


def log_interval(n, terms=90):
    """Strict rational lower and upper bounds for ln(n), n > 1."""
    x = Fraction(n - 1, n + 1)
    y = 2 * sum(x**i / i for i in range(1, 2 * terms, 2))
    j = 2 * terms + 1
    return y, y + 2 * x**j / (j * (1 - x*x))


def slope_bounds():
    a, b = log_interval(2)
    c, d = log_interval(3)
    assert c > Fraction(13, 12) and b / c < Fraction(16, 25)
    floor = (SCALE * a) // d
    assert SCALE * b < (floor + 1) * c
    gap = 5 * 2**71
    return floor - (SCALE + gap - 1) // gap, floor + 1


def search(low, high, cross_check):
    """Compute the complete list passing the inexpensive inequalities."""
    source = Path(__file__).with_name("cycle_rank_sieve.cpp")
    with tempfile.TemporaryDirectory() as directory:
        binary = Path(directory) / "sieve"
        subprocess.run([os.environ.get("CXX", "c++"), "-O3", "-std=c++17",
                        str(source), "-o", str(binary)], check=True)

        def run(*args):
            out = subprocess.check_output([str(binary), *args], text=True)
            params, *numbers = out.splitlines()
            assert list(map(int, params.split())) == [
                SCALE, high, high-low, PAIR_CAP if "--pairs-only" in args else CAP,
                16*9*5*7*11*13]
            values = sorted(map(int, numbers))
            assert len(set(values)) == len(values)
            return values

        values = run()
        # A separate lower bound independent of the global grid argument.
        assert run("--pairs-only") == []
        if cross_check:
            assert run("--direct") == values
            assert run("--pairs-only", "--direct") == []
        return values


def weights(b):
    powers = factors(b)
    assert prod(p**a for p, a in powers.items()) == b
    return sorted(w for p, a in powers.items() if (w := (p-1)*p**(a-1)) >= 4)


def elementary(v, k):
    return sum(prod(t) for t in combinations(v, k))


def bonus(b, v):
    """Extra frequencies beyond the selected triples, assuming a reduced slope."""
    two = b & -b
    if two >= 8:
        return two + (two//4)*(sum(v)-two//2)
    if two == 4:
        return 1 + elementary(v, 2)
    return two


def screen(b, low, high):
    """Check the integer conditions in the proof, including the pure 2-power bonus."""
    first = (b*low + SCALE - 1) // SCALE
    last = b*high // SCALE
    assert first <= last
    v = weights(b)
    p, t = elementary(v, 2), elementary(v, 3)
    assert max(v, default=0) <= CAP and p <= CAP and t <= CAP
    extra = bonus(b, v)
    return dict(denominator=b, numerator_min=first, numerator_max=last,
                reduced_numerators=[s for s in range(first, last+1) if gcd(s, b) == 1],
                totients=v, pairs=p, triples=t, two_part=b & -b,
                extra_frequencies=extra, rank_floor=max(1+max(v, default=0), 1+p, t+extra))


def orders(xs):
    """Find the active cyclotomic orders with integer arithmetic.

    The energy of the d-th roots is d times the sum of squares of the
    sums over index classes modulo d. Subtract the proper divisors' energy.
    """
    n = len(xs)
    energy = {}
    for d in range(1, n+1):
        if n % d:
            continue
        all_d = d * sum(sum(xs[i::d])**2 for i in range(d))
        energy[d] = all_d - sum(e for k, e in energy.items() if d % k == 0)
        assert energy[d] >= 0
    return [d for d, e in energy.items() if e]


def rational_controls():
    """One sparse spectrum and an example with four reduced prime powers."""
    ps = [3, 5, 7, 11]
    word = []
    for i in range(prod(ps)):
        for p in ps:
            first = int(i % p == 0)
            word.extend([first, 1-first])
    xs, q, _ = cycle(word)
    n = len(word)
    active = orders(xs)
    assert q > 1 and n // gcd(n, sum(word)) == 2
    assert max(sum(d % p == 0 for p in ps) for d in active) == 2
    assert all(any(d % (p*r) == 0 for d in active) for p, r in combinations(ps, 2))
    # Rank by Galois orbits. Check that the two-shift witness can occur
    # strictly between aligned boundaries in this example.
    rank = sum(prod((p-1)*p**(a-1) for p, a in factors(d).items()) for d in active)
    u, v = n // ps[0], n // ps[1]
    mixed = [xs[i] + xs[(i+u+v) % n] - xs[(i+u) % n] - xs[(i+v) % n]
             for i in range(n)]
    assert not any(mixed[::2]) and any(mixed[1::2])
    return {"period": n, "odd_steps": sum(word), "reduced_denominator": 2,
            "active_orders": active, "rank": rank, "max_odd_prime_support": 2}


def check_orders(word, expect_missing=False):
    """Test all triples of prime-power axes and the quarter component."""
    xs, _, _ = cycle(word)
    n, s = len(xs), sum(word)
    assert n == len(word) and len(set(xs)) == n
    active = orders(xs)
    b = n // gcd(n, s)
    full = [p**a for p, a in factors(b).items()]
    count = 0
    for triple in combinations(full, 3):
        assert any(d % prod(triple) == 0 for d in active)
        count += 1
    grid_total = forced = 0
    axes = [tuple(p**j for j in range(1, k+1)) for p, k in factors(n).items()]
    for family in combinations(axes, 3):
        for h in product(*family):
            grid_total += 1
            if s % prod(h):
                assert any(all((n // k) % d for k in h) for d in active)
                forced += 1
    quarter = None
    if s % 2:
        assert all(1 << i in active for i in range((n & -n).bit_length()))
        if n % 4 == 0:
            t = n//4
            alt = [xs[i]-xs[i+t]+xs[i+2*t]-xs[i+3*t] for i in range(t)]
            alt += [-v for v in alt]
            selected = [d for d in active if (d & -d) == (n & -n)//2]
            assert orders(alt) == selected
            assert all(alt != alt[2*t//p:] + alt[:2*t//p] for p in factors(2*t))
            quarter = len(alt)
    if expect_missing:
        assert len(factors(n)) == 3 and n not in active and b == 2
    return dict(period=n, odd_steps=s, reduced_denominator=b, triples=count,
                grids=grid_total, forced_grids=forced, quarter_least_period=quarter,
                missing_full_order=n not in active,
                rank=sum(prod((p-1)*p**(a-1) for p, a in factors(d).items())
                         for d in active))


def quarter_counterexample():
    """Even odd-step count. The trace has full order 48 but layer 8 misses 24."""
    word = []
    for j in range(12):
        a, b = int(j % 4 < 2), int(j % 3 == 0)
        word.extend([a, 1-a, b, 1-b])
    xs, q, _ = cycle(word)
    assert len(xs) == len(set(xs)) == 48
    alt = [xs[i]-xs[i+12]+xs[i+24]-xs[i+36] for i in range(12)]
    alt += [-v for v in alt]
    active = orders(xs)
    assert [d for d in active if (d & -d) == 8] == orders(alt) == [8]
    assert min(k for k in range(1, 25) if alt[k:]+alt[:k] == alt) == 8
    return dict(word="".join(map(str, word)), period=len(word), odd_steps=sum(word),
                q=q, active_orders=active, quarter_least_period=8, values=alt[:8])


def small_examples():
    results = []
    # Even and odd counts, unreduced and reduced. Each one-run word is primitive.
    for n, s in [(12, 7), (30, 13), (60, 26), (105, 53), (210, 101),
                 (420, 201), (840, 404), (2520, 1561)]:
        results.append(check_orders([1]*s+[0]*(n-s)))
    # Same construction as the four-prime control, including the two-level axis.
    word = []
    for i in range(30):
        for p in (2, 3, 5):
            a = int(i % p == 0)
            word.extend([a, 1-a])
    results.append(check_orders(word, expect_missing=True))
    return results


def main():
    if not __debug__:
        raise RuntimeError("Run without -O to enable certificate checks.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cross-check", action="store_true",
                        help="also run the full unsieved enumeration")
    args = parser.parse_args()
    low, high = slope_bounds()
    values = search(low, high, args.cross_check)
    rows = [screen(b, low, high) for b in values]
    lower = min([CAP+2] + [r["rank_floor"] for r in rows if r["reduced_numerators"]])
    assert lower == 4_816_416
    print(json.dumps({
        "condition": "least numerator >= odd denominator times 2^71",
        "slope_enclosure": {"low": low, "high": high, "scale": SCALE},
        "pair_only_rank_bound": PAIR_CAP + 2,
        "nonconstant_frequency_cap": CAP,
        "denominators_after_sieve": len(values),
        "surviving_slope_tests": rows,
        "conditional_rational_rank_at_least": lower,
        "three_shift_controls": small_examples(),
        "unreduced_control": rational_controls(),
        "even_quarter_control": quarter_counterexample(),
    }, indent=2))


if __name__ == "__main__":
    main()
