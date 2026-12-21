"""Check the first nonlinear precision of the cyclic tensor.

Python 3.9+, standard library. From the project root run
    python3 experiments/check_dyadic_cycles.py
See research/Dyadic-cycles.md for the formulas and their hypotheses.
"""

from collections import Counter
import json
from itertools import product

if __package__:
    from .adelic_windows import layers
    from .carry_window import mod_pivots
    from .opposite_points import blocks
    from .primitive_frequency import sign_block
    from .trace_period_lattice import cycle
else:
    from adelic_windows import layers
    from carry_window import mod_pivots
    from opposite_points import blocks
    from primitive_frequency import sign_block
    from trace_period_lattice import cycle


def shifts(x):
    return [x[i:]+x[:i] for i in range(len(x))]


def span(f):
    """Dimension generated over F2 after projecting away constants."""
    centered = [(x+sum(f)) % 2 for x in f]
    return len(mod_pivots(shifts(centered), 2)[0])


def three_bits(word, depth=3):
    x, q, _ = cycle(word)
    assert len(x) == len(word)
    a = list(word)
    b = [u*v for u, v in zip(a, a[1:]+a[:1])]
    z = [u+4*v for u, v in zip(a, b)]
    assert all((3*(2*y-t)-q*c) % 8 == 0 for t, y, c in zip(x, x[1:]+x[:1], z))
    result = layers(shifts(x), 2, depth)
    assert result[:2] == layers(shifts(a), 2, 2)
    assert result[:3] == layers(shifts(z), 2, 3)
    return x, q, result


def predicted(p, r, two_split, depth):
    """Multiplicity of each 2-adic Smith valuation on the four components."""
    axes = 4*(p+r-2)
    if two_split:
        values = Counter({0: 5, 3: 2, 6: 1})
        values[3] += axes
    else:
        values = Counter({0: 7, 6: 1})
        values[3] += 4*(p-1)
        values[5] += 4*(r-1)
    values[0] += axes
    values[2] += 4*(p-1)*(r-1)
    return [sum(count for e, count in values.items() if e < h) for h in range(1, depth+1)]


def check(first, second, two_split, depth=7):
    p, r = len(first), len(second)
    assert span(first) == p-1 and span(second) == r-1
    w = (sign_block if two_split else blocks)(first, second)
    x, q, result = three_bits(w, depth)
    lead = 4*(p+r) - (3 if two_split else 1)
    assert result[:3] == [lead, lead, lead + 4*(p-1)*(r-1)]
    assert result == predicted(p, r, two_split, depth)
    eight = [sum(x[i::8]) for i in range(8)]
    const = layers(shifts(eight), 2, 7)
    assert const == ([5, 5, 5, 7, 7, 7, 8] if two_split else [7, 7, 7, 7, 7, 7, 8])
    if depth == 7:
        return result
    other = layers(shifts(x), 3, depth)
    assert result[-1] == other[-1] == 4*(p*r+p+r-1)
    return dict(minimum=min(x), q=q, at_two=result, at_three=other)


def period_120():
    a, b = (1, 0, 0), (0, 1, 1)
    five = [tuple(map(int, w)) for w in ("10000", "11000", "10100", "11100", "10110", "11110")]
    result = [check(a, g, True, 10) for g in five]
    result += [check(f, g, False, 10) for f, g in product((a, b), five[:3])]
    result += [check(g, a, False, 10) for g in five]
    assert len(set(item["minimum"] for item in result)) == 18
    return result


def small():
    total = 0
    for n in range(2, 11):
        for word in product(range(2), repeat=n):
            if (sum(word) and 3**sum(word) < 2**n and
                    all(word[i:]+word[:i] != word for i in range(1, n))):
                three_bits(word)
                total += 1
    return total


def extra():
    out = []
    for first, second in (("100", "1000000"), ("11000", "1100000"),
                          ("101", "10000000000")):
        f, g = tuple(map(int, first)), tuple(map(int, second))
        out.append(dict(first=first, second=second, both_split=check(f, g, True),
                        common_first=check(f, g, False), common_second=check(g, f, False)))
    return out


def deficient():
    """The full binary span hypothesis cannot be dropped for p = 7."""
    f, g = (1, 0, 0), (1, 1, 0, 1, 0, 0, 0)
    assert span(g) == 3
    x, q, result = three_bits(sign_block(f, g), 7)
    assert len(set(x)) == 168 and result[0] == 5 + 4*(span(f) + span(g))
    return dict(p=3, r=7, second="1101000", span=span(g), q=q, at_two=result)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable checks.")
    print(json.dumps(dict(small_words=small(), period_120=period_120(),
                          other_periods=extra(), short_span=deficient()), indent=2))
