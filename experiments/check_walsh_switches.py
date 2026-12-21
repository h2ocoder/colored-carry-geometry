"""Verify the Walsh switch law in research/Walsh-switches.md.

Python 3.9+ with no dependencies. All tests use exact integer arithmetic.
"""

from collections import Counter
from itertools import product
import json

if __package__:
    from .opposite_points import blocks
    from .primitive_frequency import sign_block
    from .trace_period_lattice import cycle
else:
    from opposite_points import blocks
    from primitive_frequency import sign_block
    from trace_period_lattice import cycle


W = [[(-1)**bin(i & j).count("1") for j in range(8)] for i in range(8)]


def profile(x, q, h):
    assert len(set(x)) == 8 and min(x) > 0
    y = [2*a+q for a in x]
    wx = [sum(a*b for a, b in zip(row, y)) for row in W]
    assert all(a % 8 == 0 for a in wx)
    v = [a//8 for a in wx]
    sign = 1-2*(x[0] % 2)
    t, = [i for i in range(8) if all((1-2*(a % 2)) == sign*b for a, b in zip(x, W[i]))]
    assert t != h and v[h] == 0
    return x, v, t, sign


def switch(data, i, s, h):
    """Time i is the first occurrence of t after the different nonzero mask s."""
    n = len(data)
    x, v, t, _ = data[i]
    assert s and t and s != t and s ^ t != h
    c = h ^ s ^ t
    assert v[h] == v[h ^ s] == v[h ^ t] == 0
    d = v[c]
    assert d and d % 2 == 0
    e = (abs(d) & -abs(d)).bit_length()-1
    normal, = [j for j in range(1, 8) if W[s][j] == W[t][j] == 1]
    assert all(x[u]-x[u ^ normal] == W[c][u]*d for u in range(8))
    counts = Counter()
    for j in range(e):
        y, w, r, sign = data[(i+j) % n]
        assert r in (0, s, t) and w[c]*d > 0
        assert all((y[u]-y[u ^ normal])*d*W[c][u] > 0 for u in range(8))
        counts[r, sign] += 1
    _, last, outside, _ = data[(i+e) % n]
    assert outside not in (0, s, t, s ^ t)
    predicted = c
    for a in (s, t):
        if (counts[a, 1] + counts[a, -1]) % 2:
            predicted ^= a
    assert outside == predicted
    assert any(counts[a, 1] == counts[a, -1] for a in (s, t))
    # Check all four Fourier coefficients of the paired differences at exit.
    for j in (0, s, t, s ^ t):
        z = (d // (1 << e)) * 3**(counts[0, -1])
        for a in (s, t):
            eps = -1 if j in (a, s ^ t) else 1
            z *= (3**counts[a, -1] + eps*3**counts[a, 1])//2
        assert z == last[c ^ j]
    assert d % 3 == 0
    trace = [data[(i+j) % n][0] for j in range(e+1)]
    for u in range(8):
        diff = [y[u]-y[u ^ normal] for y in trace]
        assert all(a % 3 == 0 for a in diff)
        assert [a % 2 for a in diff] == [0]*e + [1]
        assert all((a*(1 << j)) % d == 0 for j, a in enumerate(diff))
    return e, predicted


def periodic(word, h, hist, exit_masks):
    xs, q, _ = cycle(word)
    n = len(xs)
    total = turns = 0
    for b, c in product((1, 2), range(1, 5)):
        offsets = [60*i+40*b*j+24*c*k for i, j, k in product(range(2), repeat=3)]
        data = [profile([xs[(t+j) % n] for j in offsets], q, h) for t in range(n)]
        prev = next(a for _, _, a, _ in reversed(data) if a)
        for i, (_, _, t, _) in enumerate(data):
            total += 1
            if not t:
                continue
            if t != prev:
                e, outside = switch(data, i, prev, h)
                # The rule for the next run also allows intervening zeros.
                run = 0
                weight = 0
                for j in range(n):
                    _, _, r, sign = data[(i+j) % n]
                    if r == t:
                        run += 1
                        weight += sign
                    if r and r != t:
                        break
                if run % 2:
                    assert r == h ^ prev
                else:
                    assert r in (prev, h ^ prev ^ t)
                assert r != prev or weight == 0
                hist[e] += 1
                exit_masks[f"{outside:03b}"] += 1
                turns += 1
            prev = t
    return total, turns


def family(words, h):
    hist, exit_masks = Counter(), Counter()
    cases, turns = zip(*(periodic(w, h, hist, exit_masks) for w in words))
    return dict(missing=f"{h:03b}", orbits=len(cases), steps=sum(cases), switches=sum(turns),
                exit_after=dict(sorted(hist.items())), at_exit=dict(sorted(exit_masks.items())))


def example():
    """First cycle in the explorer. Construct a period-(e+1) upper model."""
    xs, q, _ = cycle(sign_block((1, 0, 0), (1, 0, 0, 0, 0)))
    # At this switch the normal has bits 111, giving offset 124 mod 120.
    d = xs[0]-xs[4]
    e = (abs(d) & -abs(d)).bit_length()-1
    assert e == 4
    gap = [xs[i]-xs[i+4] for i in range(e+1)]
    assert all(a % 9 == 0 for a in gap) and gap[0] % 27
    # Entries prescribed up through sum e, with free higher entries.
    # Check every contraction supported up through a over F_2 on two
    # very different completions, including the cyclic upper construction.
    checked = 0
    for fill in ("periodic", "varying"):
        def entry(i, j, k):
            t = i+j+k
            if fill == "periodic" or t <= e:
                return gap[t % (e+1)] % 2
            return (i*j + i*k + k) % 2

        for a in range(e+1):
            for u in product(range(2), repeat=a+1):
                if not any(u):
                    continue
                top = max(i for i, v in enumerate(u) if v)
                for i in range(e+1-top):
                    for j in range(e+1-top-i):
                        v = sum(bit*entry(i, j, k) for k, bit in enumerate(u)) % 2
                        assert v == int(i+j+top == e)
                checked += 1
    return dict(denominator=q, missing="111", old="101", current="110",
                distance_index="100", normal="111", start=xs[0], partner=xs[4],
                differences=gap, first_odd_index=e, terms_mod_2=e+1,
                zero_mod=9, contractions_tested=checked)


def finite():
    """An odd-length middle run on eight independent integer trajectories."""
    x = [64, 52, 38, 26, 13, 9, 15, 11]
    data = []
    for _ in range(4):
        data.append(profile(x, 1, 7))
        x = [(3*a+1)//2 if a % 2 else a//2 for a in x]
    e, outside = switch(data, 1, data[0][2], 7)
    assert e == 1 and outside == 3
    assert sum(a*b for a, b in zip(W[7], x)) != 0
    return dict(start=data[0][0], masks=[f"{t:03b}" for _, _, t, _ in data],
                time=1, value=data[1][1][1], exit_after=e, exit_mask=f"{outside:03b}",
                first_failed_balance=4)


def main():
    if not __debug__:
        raise RuntimeError("Run without -O to enable checks.")
    f, g = (1, 0, 0), (0, 1, 1)
    five = [tuple(map(int, w)) for w in ("10000", "11000", "10100", "11100", "10110", "11110")]
    cases = [family([sign_block(f, b) for b in five], 7),
             family([blocks(a, b) for a, b in product((f, g), five[:3])], 3),
             family([blocks(b, f) for b in five], 3)]
    print(json.dumps(dict(period_120=cases, tensor=example(), finite=finite()), indent=2))


if __name__ == "__main__":
    main()
