"""Shared first-drop landings, using integer counts and exact fractions.

Run with Python 3.10+ (standard library only). A level i has stripped
length n[i] = floor(i log_2 3). No height comparison uses floating point.
"""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations


def lengths(m):
    return [(3**i).bit_length() - 1 for i in range(m + 1)]


def ladder_counts(m, n):
    """Count first strict upper records through time n[m], split by sign."""
    alive = Counter({(0, 0): 1})  # (#ones, sign), sign unset before first 1
    out = {-1: Counter(), 1: Counter()}
    for t in range(1, n[m] + 1):
        nxt = Counter()
        for (i, sign), count in alive.items():
            nxt[i, sign] += count  # append 0
            new_sign = sign or (-1)**t
            if n[i + 1] >= t:
                assert n[i + 1] == t
                out[new_sign][i + 1] += count
            else:
                nxt[i + 1, new_sign] += count
        alive = nxt
    # Fair bits. E[2^S_T ; no crossing through T] bounds a later crossing.
    omitted = F(sum(count * 3**i for (i, _), count in alive.items()), 4**n[m])
    assert sum(alive.values()) + sum(
        count << (n[m] - n[i]) for part in out.values() for i, count in part.items()
    ) == 1 << n[m]
    return out, omitted


def product(a, b, n, limit):
    """Convolution restricted to total height below 1, kept as counts."""
    out = Counter()
    for i, u in a.items():
        for j, v in b.items():
            if i + j <= limit and n[i] + n[j] == n[i + j]:
                out[i + j] += u * v
    return out


def tables(m, kmax):
    """For k=1,...,kmax return mu^k and mu_{-r} * mu_r^{k-1} counts."""
    n = lengths(max(m * kmax, m + 1))
    signs, omitted = ladder_counts(m, n)
    mu = signs[-1] + signs[1]
    all_counts = [None, mu]
    same = [None, {r: signs[-r] for r in (-1, 1)}]
    for k in range(2, kmax + 1):
        all_counts.append(product(all_counts[-1], mu, n, k * m))
        same.append({r: product(same[-1][r], signs[r], n, k * m) for r in (-1, 1)})
    assert same[2][-1] == same[2][1]
    return n, all_counts, same, omitted


def direct_parent_counts(s, n):
    """Enumerate positive words and check every suffix directly."""
    def positive(w):
        ones = 0
        for t, bit in enumerate(w, 1):
            ones += bit == '1'
            if n[ones] < t:
                return False
        return True

    def residue(w):
        return (-1)**(len(w) - w.rindex('1'))

    counts, same = Counter(), Counter()
    for indices in combinations(range(n[s]), s):
        bits = ['0'] * n[s]
        for i in indices:
            bits[i] = '1'
        word = ''.join(bits)
        if not positive(word):
            continue
        cuts = [i for i in indices if i and positive(word[i:])]
        k = 1 + len(cuts)
        counts[k] += 1
        r = residue(word + '0')
        if all(residue(word[:i]) == r for i in cuts):
            same[k, r] += 1
    return counts, same


def check_parents(m=10):
    n, all_counts, same, _ = tables(m, m)
    for s in range(1, m + 1):
        counts, direct = direct_parent_counts(s, n)
        for k in range(1, s + 1):
            assert counts[k] == all_counts[k][s]
            for r in (-1, 1):
                assert direct[k, r] == same[k][r][s]
        print(f'level {s:2d}, W={sum(counts.values()):4d}, '
              f'counts by K={dict(sorted(counts.items()))}, '
              f'all inner gaps divisible by 3={sum(direct.values())}')


def rounded(lo, hi, places=9):
    """Prove an interval lies strictly inside a single rounding cell."""
    scale = 10**places
    a = round(lo * scale)
    assert 2 * a - 1 < 2 * lo * scale <= 2 * hi * scale < 2 * a + 1
    return f'{a // scale}.{a % scale:0{places}d}'


def certify_fair(m=500, kmax=3):
    n, counts, same, delta = tables(m, kmax + 1)

    def mass(a):
        shift = n[max(a, default=0)]
        return F(sum(c << (shift - n[i]) for i, c in a.items()), 1 << shift)

    if m == 500:
        assert n[m] == 792 and delta < F(368, 10**18)
    print(f'cutoff {n[m]}, omitted crossing bound {float(delta):.6g}')
    pi = {-1: F(2, 3), 1: F(1, 3)}
    print('k  P(K>=k)      P(K=k)       P(K=k,M=k)   P(M=k|K=k)')
    for k in range(1, kmax + 1):
        tail = mass(counts[k]) / 2
        exact = tail - mass(counts[k + 1]) / 2
        first = sum(pi[r] * mass(same[k][r]) for r in pi) / 2
        shared = first - sum(mass(same[k + 1][r]) for r in pi) / 2
        # Couple to the true law by declaring an unobserved ladder a failure.
        err = (k + 1) * delta / 2
        assert exact > err and shared > err
        print(k, rounded(tail, tail + err), rounded(exact - err, exact + err),
              rounded(shared - err, shared + err),
              rounded((shared - err) / (exact + err), (shared + err) / (exact - err)))
        if k == 2:
            assert first == mass(same[2][1]) / 2
            print('   first two gaps share 3, K>=2:', rounded(first, first + err))


if __name__ == '__main__':
    check_parents()
    certify_fair()
