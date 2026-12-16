"""Exact suffix checks and a single actual orbit. Python 3.10+, standard library.

Run python3 experiments/drop_suffix_decoder.py with assertions enabled.
All certificates use exact integer or rational arithmetic.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from hashlib import shake_256
from itertools import combinations
from math import comb, gcd, prod

from drop_gap_phases import drop, levels, log_bounds


def n(i, a=3):
    return (a**i).bit_length() - 1


def length(i, a=3):
    return i + n(i, a) + 1


def key(i, a=3):
    # 2^h_i, including i=0 as the left endpoint.
    return F(a**i, 1 << n(i, a))


def positive(word, a=3):
    v = 1
    for j, b in enumerate(word, 1):
        if b == '1':
            v *= a
        if v <= (1 << j):
            return False
    return True


def paths(s, a=3):
    """Enumerate all stripped words, keeping only positive prefixes."""
    def extend(w, left, zeroes, v):
        if left == zeroes == 0:
            yield w
        if left:
            yield from extend(w+'1', left-1, zeroes, a*v)
        if zeroes and v > (1 << (len(w)+1)):
            yield from extend(w+'0', left, zeroes-1, v)
    yield from extend('', s, n(s, a)-s, 1)


def suffixes(w, bound, a=3):
    for j in range(1, bound + 1):
        u = w[-n(j, a):]
        if u.count('1') == j and positive(u, a):
            yield j


def record(fragment, m, a=3):
    """Only counts of 1s in the observed fixed-size ending are used."""
    assert len(fragment) == n(m + 1, a)
    return max((j for j in range(1, m+2)
                if fragment[-n(j, a):].count('1') >= j),
               key=lambda j: key(j, a), default=0)


def decode(fragments, m, a=3):
    """Input does not include the hidden level. Output is in time order."""
    i = max((record(w, m, a) for w in fragments),
            key=lambda j: key(j, a), default=0)
    # Evaluate at the cut approached from the right, interpreting
    # a zero fractional part as 0+. Keys compare phases exactly.
    z = key(i, a)
    return tuple(1+n(1, a) + int(
        (z / key(r, a)) * (2 if z < key(r, a) else 1) < key(1, a))
        for r in range(m, 0, -1))


def truth(s, m, a=3):
    assert s >= m + 2
    return tuple(length(j, a) - length(j-1, a) for j in range(s-m, s))


def check_counts(a, limit):
    # Classify every word by its entire set of proper suffix levels.
    W, I, total = [1], [1], 0
    rows = list(levels(limit)) if a == 3 else None
    K = [key(j, a) for j in range(limit+1)]
    for s in range(1, limit+1):
        exact, joint = Counter(), Counter()
        for w in paths(s, a):
            ends = tuple(suffixes(w, s-1, a))
            exact[ends] += 1
            for r in range(len(ends)+1):
                joint.update(combinations(ends, r))
            if s >= 3:
                f = w[-n(s-1, a):]
                assert record(f, s-2, a) == max(ends, key=K.__getitem__, default=0)
            if s >= 4 and a == 3 and w.endswith(('1101', '1110')):
                assert truth(s, 2) == (2, 3)
        W.append(sum(exact.values()))
        total += W[s]
        if rows:
            assert rows[s-1].size == W[s]
        I.append(W[s] - sum(W[s-i]*I[i] for i in range(1, s) if K[i] < K[s]))
        assert (I[s] > 0) == (s == 1 or K[s] < F(a, 2))
        for r in range(s):
            for t in combinations(range(1, s), r):
                b = (0,) + t + (s,)
                diffs = [y-x for x, y in zip(b, b[1:])]
                ok = all(K[x] < K[y] for x, y in zip(b, b[1:]))
                assert joint[t] == (prod(W[d] for d in diffs) if ok else 0)
                assert exact[t] == (prod(I[d] for d in diffs) if ok else 0)
        for m in range(1, s-1):
            # A single representative of each possible set is enough.
            b = max((j for j in range(m+2) if K[j] < K[s]), key=K.__getitem__)
            if b:
                witness = next(paths(b, a)).rjust(n(m+1, a), '0')
            else:
                witness = '0'*n(m+1, a)
            # Ignore fake zeros when a longer count is required.
            assert decode([witness], m, a) == truth(s, m, a)
    print(f'a={a}, levels 1..{limit}, {total:,} stripped words, all subset counts passed')


def jump_test(target, N=256):
    """Enclose a positive multiple of eta_3 - target after N reverse steps."""
    from drop_phase_recovery import endpoint_rows, powers, scale, lo, hi
    x = 3*(scale+lo) - 4*scale
    full = endpoint_rows(N, x, True)
    rest = endpoint_rows(N-4, 0, True)
    low, high = powers(N)
    lower = upper = 0
    for k, (count, *_) in enumerate(full):
        # Two ways to touch 0+ after four steps, then a positive continuation.
        marked = 2*rest[k-3][0] if k >= 3 else 0
        assert 0 <= marked <= count
        v = marked*target.denominator - count*target.numerator
        i = len(full)-1-k
        y = x + N*scale - k*(scale+lo)
        assert y >= 0
        a = max(0, y-abs(3-k))*low[i]
        b = (y+abs(3-k)+hi)*high[i]
        lower += min(v*a, v*b)
        upper += max(v*a, v*b)
    return lower, upper


def decode58(observations):
    """Deterministic minimax sample-size variant for two preceding spacings."""
    assert len(observations) == 58 and all(len(w) == 4 for w in observations)
    answer = decode(observations, 2)
    if answer != (3, 3):
        return answer
    # Zero-based rank of the index set in colexicographic order.
    indices = [i for i, w in enumerate(observations) if w.endswith('1')]
    k = len(indices)
    if 2 <= k <= 56:
        rank = sum(comb(i, j) for j, i in enumerate(indices, 1))
        if rank < comb(58, k)//102:
            return (2, 3)
    return answer


def check_confidence():
    l2, u2 = log_bounds(2)
    l3, u3 = log_bounds(3)
    p, q = F(63092, 100000), F(36906, 100000)
    assert p < l2/u3 < u2/l3 < 1-q
    one, two = F(2328, 10000), F(92, 1000)
    assert p*q > one and p**3*q > two
    a, b = F(7620, 100000), F(7626, 100000)
    assert jump_test(a)[0] > 0 and jump_test(b)[1] < 0
    err = F(1, 100)
    assert (1-a)**59 < err
    assert (1-b)**58 - (1-one)**58 > err
    assert one-b > err
    assert (1-b)**57 > err/(1-err)
    assert (1-two)**58 < err
    assert (1-one)**58 + F(1, 102) < err
    assert (1-F(8, 100))**58 < err
    r = F(19, 100)
    assert one - F(4, 100) > r
    tail = (1-r)**58 + 58*r*(1-r)**57 + F(59, 2**58)
    assert tail < F(1, 1000)
    adjustment = F(1, 102) - F(1, comb(58, 2))
    assert (1-a)**58 * (1-adjustment*(1-tail)) < err
    assert decode58(['1101']*58) == (2, 3)
    assert decode58(['0001']*2 + ['0000']*56) == (2, 3)
    assert decode58(['0000']*56 + ['0001']*2) == (3, 3)
    print('Sharp 99% sample sizes passed: 59 for the simple rule, 58 optimal.')


def check_common_landings():
    for x, z, y, bound in ((1915, 2155, 1819, 48), (1755, 1975, 1667, 44),
                            (43, 49, 37, 6), (311, 467, 263, 12)):
        assert drop(x)[0] == drop(z)[0] == y
        assert gcd(x-y, z-y) == bound
    for t in range(264):
        for first in (True, False):
            x = (123 if first else 219) + 256*t
            z = (9*x + 5)//8
            u = (9*z + 5)//8 if first else (3*z + 1)//2
            y, s, w = drop(x)
            assert (s, w) == (5, '11011010' if first else '11011100')
            assert drop(z) == (y, 3, w[-5:])
            assert drop(u) == ((y, 1, '10') if first else (y, 2, '1100'))
            g, f, e = x-y, z-y, u-y
            assert 13*f-45*g == (48 if first else 44)
            assert 5*e-(9 if first else 21)*f == (6 if first else 12)
            assert e % 3 == 0
            if first:
                assert (g, f, e) == (5+13*t, 21+45*t, 39+81*t)
                assert gcd(g, f, e) == gcd(t-1, 6)
            else:
                assert (g, f, e) == (10+13*t, 38+45*t, 162+189*t)
                assert gcd(g, f, e) == gcd(t+2, 4)


def figure(path):
    import matplotlib.pyplot as plt
    ink, dim, grid = '#172c41', '#425f70', '#dce4e8'
    colors = ['#006b62', '#285da4', '#b0441f']
    xs, ys = [0], [379]
    while ys[-1] >= ys[0]:
        y = ys[-1]
        xs.append(xs[-1] + 1 + y % 2)
        ys.append((3*y+1)//2 if y % 2 else y//2)
    assert xs == [0, 2, 4, 5, 7, 9, 10, 12, 13]
    assert ys == [379, 569, 854, 427, 641, 962, 481, 722, 361]
    fig = plt.figure(figsize=(10, 6.0), dpi=165, facecolor='white')
    ax = fig.add_axes((.06, .098, .88, .75))
    ax.set(xlim=(-.55, 13.55), ylim=(-215, 1120))
    ax.axis('off')
    fig.text(.065, .91, 'Three first drops land on 361', size=23, weight='bold', color=ink)
    fig.text(.065, .85, 'Each test begins at a colored point and stops at the first value below it.',
             size=12.1, color=dim)
    for i in (0, 3, 6, 8):
        ax.plot([xs[i],xs[i]], [ys[i], -166], lw=1.0, color=grid, zorder=0)
    ax.plot(xs, ys, color='#8399a5', lw=2.35, solid_capstyle='round')
    for i, (x, y) in enumerate(zip(xs, ys)):
        start = i in (0, 3, 6)
        color = colors[i//3] if start else (ink if i == 8 else dim)
        ax.scatter([x], [y], marker='o' if i < 8 else 'D', s=107 if start or i==8 else 43,
                   color=color, edgecolor='white', linewidths=1.25, zorder=3)
        ax.text(x, y+56 if i in (1,2,4,5,7) else y-67, str(y), ha='center', va='center',
                color=color, fontsize=14 if start or i==8 else 11, weight='bold' if start or i==8 else 'normal')
    for i, color in enumerate(colors):
        j = i*3
        x, y = xs[j], 166-145*i
        ax.plot([x, 13], [y,y], lw=2.7, color=color, solid_capstyle='round')
        ax.scatter([x,13], [y,y], color=color, marker='|', s=95, lw=2.2)
        ax.text((x+13)/2, y, f'{13-x} steps' if i < 2 else '3 steps',
                fontsize=12, weight='bold', ha='center', va='center', color=color,
                bbox=dict(boxstyle='square,pad=0.28', ec='none', fc='white'))
        if i == 0:
            # Put the first gap label to the right of the length label.
            ax.text(10.15, y, '379 − 361 = 18', fontsize=12, ha='center', va='center', color=color,
                    bbox=dict(boxstyle='square,pad=0.25', ec='none', fc='white'))
        else:
            ax.text(x-0.35, y, f'{ys[j]} − 361 = {ys[j]-361}', fontsize=12,
                    ha='right', va='center', color=color)
    fig.text(.065, .052, 'The gaps share a factor of 6.', color=ink, weight='bold', size=11.4)
    fig.text(.935, .052, 'Points show shortened steps. Lengths count ordinary operations.',
             color=dim, size=9.7, ha='right')
    fig.savefig(path)
    plt.close(fig)


def examples():
    for x, y, w in [(123, 118, '11011010'), (219, 209, '11011100'),
                    (859, 776, '1101110101011100')]:
        s = w.count('1')
        assert drop(x, len(w)) == (y, s, w) and positive(w[:-1])
        assert decode([w[-5:-1]], 2) == truth(s, 2) == (2, 3)
    for x, y, z, s in [(143515, 114943, 92059, 8),
                       (6902063, 4145915, 2490359, 9),
                       (9215227, 8303071, 7481203, 10)]:
        for u, v in ((x, y), (y, z)):
            end, level, w = drop(u, n(s)+1)
            assert (end, level, len(w)) == (v, s, n(s)+1) and positive(w[:-1])
            assert (u-v) % 72 == 60 and (u-v) % 5
        assert gcd(x-y, y-z) == 12


def single_path():
    N = 32768
    # One deterministic start. No rejection sampling or search for a seed.
    low = shake_256(b'Collatz first-drop suffixes').digest(N//8)
    x = (1 << (2*N)) + int.from_bytes(low, 'big')
    # Keep actual values in a short rolling buffer to check the endpoints.
    from collections import deque
    targets = range(4, 21)
    last = n(max(targets))+1
    queue = deque([x])
    words = defaultdict(list)
    for j in range(N):
        queue.append((3*x+1)//2 if x % 2 else x//2)
        x = queue[-1]
        if len(queue) != last+1 and j != N-1:
            continue
        while len(queue) > 1:
            if queue[0] % 2:
                w, s, v = '', 0, 1
                start = queue[0]
                for k in range(1, len(queue)):
                    b = queue[k-1] % 2
                    s += b
                    w += str(b)
                    if b:
                        v *= 3
                    assert (queue[k] < start) == (v < 1 << k)
                    if queue[k] < start:
                        if s in targets:
                            assert k == n(s)+1 and w[-1] == '0'
                            words[s].append(w[:-1])
                        break
            queue.popleft()
            if j != N-1:
                break
    assert len(queue) == 1 and x >= 1 << N
    print('level length hits up to 59: (8-endings, decoded, true)  all hits: correct m=1..s-2')
    misses = {}
    assert sum(len(words[s]) < 59 for s in targets) == 4
    for s in targets:
        data = words[s]
        obs = [w[-4:] for w in data[:59]]
        count = sum(w in ('1101', '1110') for w in obs)
        assert decode(obs, 2) == truth(s, 2)
        if len(obs) >= 58:
            assert decode58(obs[:58]) == truth(s, 2)
        failed = [m for m in range(1, s-1)
                  if decode([w[-n(m+1):] for w in data], m) != truth(s, m)]
        if failed:
            misses[s] = failed
        good = s-2-len(failed)
        print(s, length(s), len(data), (count, decode(obs, 2), truth(s, 2)),
              f'{good}/{s-2}')

    assert misses == {19: list(range(6, 18))}
    assert [i for i in range(1, 19) if key(i) < key(19)] == [7, 12]
    assert Counter(i for w in words[19] for i in suffixes(w, 18)) == {12: 2}
    W = [1] + [a.size for a in levels(19)]
    assert F(W[7]*W[12], W[19]) == F(204, 4873)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--plot', metavar='FILE', help='optional plot, requires matplotlib')
    args = parser.parse_args()
    examples()
    check_common_landings()
    check_confidence()
    for a, limit in [(3, 13), (5, 7), (7, 6)]:
        check_counts(a, limit)
    single_path()
    if args.plot:
        figure(args.plot)
