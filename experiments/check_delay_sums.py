"""Direct recurrence checks for delay_sums.py. Python 3.9+, assertions on."""

from itertools import product
import json
from math import gcd

if __package__:
    from .adelic_windows import factors, layers
    from .delay_sums import cyclic, window
    from .primitive_frequency import sign_block
    from .trace_period_lattice import cycle
else:
    from adelic_windows import factors, layers
    from delay_sums import cyclic, window
    from primitive_frequency import sign_block
    from trace_period_lattice import cycle


def check_lift(result):
    """X^r-1 at an auxiliary prime not dividing r certifies separability."""
    r, f = result["order"], result["monic_lift"]
    assert len(f) == r+1 and f[-1] == 1
    if r:
        p = result["auxiliary_prime"]
        assert factors(p) == {p: 1} and gcd(p, r*result["modulus"]) == 1
        assert [t % p for t in f] == [p-1]+[0]*(r-1)+[1]


def brute(xs, modulus):
    """Test every lower degree directly over a possibly composite ring."""
    n = len(xs)
    for r in range(n):
        for f in product(range(modulus), repeat=r):
            if all((xs[(i+r) % n] + sum(t*xs[(i+j) % n] for j, t in enumerate(f)))
                   % modulus == 0 for i in range(n)):
                return r
    return n


def all_small():
    total = 0
    for modulus, limit in ((2, 5), (3, 4), (4, 4), (5, 3), (6, 3), (8, 3),
                           (9, 3), (10, 2), (12, 2)):
        for n in range(1, limit+1):
            for xs in product(range(modulus), repeat=n):
                result = cyclic(xs, modulus)
                check_lift(result)
                assert result["order"] == brute(xs, modulus)
                total += 1
    return total


def window_checks():
    total = 0
    for seed in range(1, 33):
        x = seed
        t = 0
        while x > 2:
            x = x//2 if x % 2 == 0 else (3*x+1)//2
            t += 1
        for k, m in [(2, 12), (5, 256), (7, 225)]:
            for lag in (0, 1, 2, 3):
                result = window(seed, k, lag, m)
                check_lift(result)
                assert result["order"] == min(k+1, t+(2 if lag == 0 else lag % 2))
                total += 1
    return total


def six_cycles():
    reps = {}
    for f in product(range(2), repeat=3):
        for g in product(range(2), repeat=5):
            if len(set(f)) == 2 and len(set(g)) == 2:
                word = sign_block(f, g)
                key = min(tuple(word[i:]+word[:i]) for i in range(120))
                reps.setdefault(key, tuple(word))  # Keep a copy at a block boundary.
    assert len(reps) == 6
    expected = {5: [30, 30, 30, 88], 193: [30, 88], 8861: [30, 88]}
    for w in sorted(reps.values()):
        xs, q, _ = cycle(w)
        assert q == 213771625
        matrix = [xs[j:]+xs[:j] for j in range(120)]
        for p, h in factors(q).items():
            assert layers(matrix, p, h+1) == expected[p]
        for m, r in [(q, 30), (q*q, 88)]:
            answer = cyclic(xs, m)
            check_lift(answer)
            assert answer["order"] == r
        # The separate 30-term construction covers every sum of three times.
        b, c = 3*pow(4, -1, q) % q, pow(2, -1, q)
        val = xs[0]
        for t in range(0, 3*120, 4):
            signs = [(-1)**w[(t+j) % 120] for j in (0, 2)]
            block = [val, val*(1-c*signs[0]), b*val, b*val*(1-c*signs[1])]
            assert all(y % q == xs[(t+j) % 120] % q for j, y in enumerate(block))
            val = (b*b*val) % q
    return dict(cycles=len(reps), q=q, layers=expected, order_mod_q=30,
                order_mod_q_squared=88, verified_three_time_sums_per_model=358)


def main():
    if not __debug__:
        raise RuntimeError("Run without -O to enable certificate checks.")
    print(json.dumps(dict(brute_force_cases=all_small(), scalar_tests=window_checks(),
                          example=window(3, 6, 2, 72), period_four=cyclic([1, 2, 4, 3], 25),
                          primitive_exceptions=six_cycles()), indent=2))


if __name__ == "__main__":
    main()
