"""Two consecutive copies of a paired window of b >= 1 circuits: formulas and bounded searches.

Note: research/Two-consecutive-copies.md.  Exact integer and rational arithmetic; numpy is
used only to find repeated carry ratios.

A window is a list of circuits (S_i, K_i = S_i + r_i, g_i, v_i): the expanding words of the
first copy have carries k g_i, those of the second copy h g_i (gcd(h, k) = 1, h != k), and
v_i >= 1 is the length of the contraction after circuit i.  With

    P = prod 3^(S_i + v_i),   Q = prod 2^(K_i + 2 v_i),   Delta = h Q - k P,
    G = sum_i g_i 3^(v_i + sum_{j>i} (S_j + v_j)) 2^(sum_{j<i} (K_j + 2 v_j)),

two consecutive copies at different valleys require Delta | G, and then the first valleys of
the copies are k^2 t, h k t, h^2 t with t = G / Delta (Lean: TwoCopies.two_copies_determinant).

Each search tests Delta | G for every window in its range ("hits").  It also counts three
necessary size conditions on the rational fixed point y_0 = k^2 G / Delta and its orbit
y_1, ..., y_b: |Delta| <= G; all |y_i| >= k; and, with y_i = 3^(v_(i-1)) k u_i, all |u_i| >= 1
together with |y_0| >= t_min 3^(v_(b-1)) k^2 (t_min = 5 for Delta > 0, 1 for Delta < 0).

Default run (about a minute):

    python3 experiments/two_copies_windows.py > reproduced.json
    diff -u experiments/two_copies_windows_results.json reproduced.json

Larger searches, one JSON line each:

    python3 experiments/two_copies_windows.py same 18 2
    python3 experiments/two_copies_windows.py mixed 18 3
    python3 experiments/two_copies_windows.py mixed 14 4 list

(the word "list" adds the windows counted in all_valleys_ge_k to the output).
"""
import json
import random
import sys
from fractions import Fraction
from itertools import product
from math import ceil, gcd, log

P3 = [3 ** i for i in range(800)]
P2 = [2 ** i for i in range(1600)]
L43 = log(4 / 3)
LIST_VALLEY_WINDOWS = False       # command-line word "list": also print the windows counted
                                  # in all_valleys_ge_k


def carry(w):
    c = 0
    s = 0
    for a in reversed(w):
        c = 3 ** s * (3 ** (a - 1) - 2 ** (a - 1)) + 2 ** (a + 1) * c
        s += a
    return c


def words(S, r):
    if r == 1:
        if S >= 2:
            yield (S,)
        return
    for a in range(2, S - 2 * (r - 1) + 1):
        for rest in words(S - a, r - 1):
            yield (a,) + rest


def classes(Smax):
    for S in range(4, Smax + 1):
        for r in range(1, S // 2 + 1):
            ws = sorted(words(S, r), key=carry)
            if len(ws) >= 2:
                yield S, r, ws


def window_G(types, vs):
    """types: list of (S, K, g)."""
    e3 = sum(S for S, K, g in types) + sum(vs)
    e2 = 0
    G = 0
    for (S, K, g), v in zip(types, vs):
        e3 -= S
        G += g * P3[e3] * P2[e2]
        e3 -= v
        e2 += K + 2 * v
    return G


def valleys(types, vs, scale, y):
    """the valleys after each circuit, starting from y, with carries scale * g_i (rationals)."""
    out = [Fraction(y)]
    y = Fraction(y)
    for (S, K, g), v in zip(types, vs):
        z = (P3[S] * y + scale * g) / P2[K]
        y = z * Fraction(P3[v], P2[2 * v])
        out.append(y)
    return out


def formula_check(trials):
    """the fixed point y_0 = k^2 G / Delta of the twisted window map, on random windows:
    y_{i+b} = (h/k) y_i for the second copy, and the distortion product
    (h/k) / (P/Q) = prod (1 + k g_i / (N_i y_i))."""
    rng = random.Random(7)
    n = 0
    for _ in range(trials):
        b = rng.randrange(1, 6)
        h, k = rng.choice([(67, 61), (61, 67), (233, 203), (7, 5), (11, 13), (355, 197)])
        types = []
        for _ in range(b):
            S = rng.randrange(4, 15)
            types.append((S, S + rng.randrange(1, S // 2 + 1), rng.randrange(1, 999)))
        vs = [rng.randrange(1, 9) for _ in range(b)]
        P = P3[sum(S for S, K, g in types) + sum(vs)]
        Q = P2[sum(K for S, K, g in types) + 2 * sum(vs)]
        Delta = h * Q - k * P
        y0 = Fraction(k * k * window_G(types, vs), Delta)
        lam = Fraction(h, k)
        first = valleys(types, vs, k, y0)
        second = valleys(types, vs, h, first[-1])
        assert all(second[i] == lam * first[i] for i in range(b + 1))
        dist = Fraction(1)
        for (S, K, g), y in zip(types, first):
            dist *= 1 + Fraction(k * g, P3[S] * y)
        assert dist == lam * Q / P
        n += 1
    return n


def merge_check(Smax):
    """12 c(U <> V) = 4 N_V c_U + 3 D_U c_V for the merged word U <> V, all words of sum <= Smax."""
    ws = [w for S in range(2, Smax + 1) for r in range(1, S // 2 + 1) for w in words(S, r)]
    n = 0
    for U in ws:
        for V in ws:
            M = U[:-1] + (U[-1] + V[0] - 1,) + V[1:]
            assert 12 * carry(M) == (4 * 3 ** sum(V) * carry(U)
                                     + 3 * 2 ** (sum(U) + len(U)) * carry(V))
            n += 1
    return n


def shared_ratios(Smax):
    """reduced ratios h/k > 1 of two carries of one class realised by at least two pairs of
    words, S <= Smax; returns {(h, k): [(w_lo, w_hi), ...]} and the counts of pairs and ratios.
    The repeated ratios are found on 64-bit keys (carries are below 2^32 for S <= 20)."""
    import numpy as np
    assert Smax <= 20
    keys = []
    for S, r, ws in classes(Smax):
        cs = np.array([carry(w) for w in ws], dtype=np.uint64)
        i, j = np.triu_indices(len(cs), 1)
        g = np.gcd(cs[i], cs[j])
        keys.append(((cs[j] // g) << np.uint64(32)) | (cs[i] // g))
    keys = np.concatenate(keys)
    uniq, counts = np.unique(keys, return_counts=True)
    rep = set(int(x) for x in uniq[counts >= 2])
    table = {}
    for S, r, ws in classes(Smax):
        cs = [carry(w) for w in ws]
        for i in range(len(cs)):
            for j in range(i + 1, len(cs)):
                g = gcd(cs[i], cs[j])
                if ((cs[j] // g) << 32 | (cs[i] // g)) in rep:
                    table.setdefault((cs[j] // g, cs[i] // g), []).append((ws[i], ws[j]))
    return table, int(len(keys)), int(len(uniq))


def has_ratio(u, u2, h, k):
    return len(u) == len(u2) and sum(u) == sum(u2) and k * carry(u2) == h * carry(u)


def decomposable(w, w2, h, k):
    """is (w, w2) a concatenation or a merge of two pairs of words with the same ratio h/k?"""
    for i in range(1, len(w)):
        if has_ratio(w[:i], w2[:i], h, k) and has_ratio(w[i:], w2[i:], h, k):
            return True
    for i in range(len(w)):
        for p in range(2, w[i]):                 # w[i] = p + q - 1 with p, q >= 2
            q = w[i] + 1 - p
            p2 = p + sum(w[:i]) - sum(w2[:i])
            q2 = w2[i] + 1 - p2
            if q < 2 or p2 < 2 or q2 < 2:
                continue
            if (has_ratio(w[:i] + (p,), w2[:i] + (p2,), h, k)
                    and has_ratio((q,) + w[i + 1:], (q2,) + w2[i + 1:], h, k)):
                return True
    return False


def ratio_report(Smax):
    table, npairs, nratios = shared_ratios(Smax)
    mult = {}
    one_generator = 0
    other = []
    for (h, k), pairs in sorted(table.items()):
        mult[len(pairs)] = mult.get(len(pairs), 0) + 1
        gens = [(w, w2) for w, w2 in pairs if not decomposable(w, w2, h, k)]
        if len(gens) == 1:
            one_generator += 1
        else:
            other.append(dict(h=h, k=k, pairs=len(pairs), indecomposable=gens))
    smallest = min(table, key=lambda hk: hk[0])
    return dict(Smax=Smax, unordered_pairs=npairs, distinct_ratios=nratios,
                shared_ratios=len(table),
                multiplicities={str(m): mult[m] for m in sorted(mult)},
                smallest_shared_ratio=dict(h=smallest[0], k=smallest[1], pairs=table[smallest]),
                ratios_with_one_indecomposable_pair=one_generator, other_ratios=other)


def compositions(V, b):
    if b == 1:
        yield (V,)
        return
    for v in range(1, V - b + 2):
        for rest in compositions(V - v, b - 1):
            yield (v,) + rest


def search(types, h, k, st):
    """all contraction lengths for one sequence of circuit types.

    Delta depends only on V = sum v_i.  Let V* be the least V with Delta > 0.  By the
    distortion bounds of the note (Section 5) a configuration of positive integers has
    V* <= V < V* + x_pos and one of negative integers has V* - 1 - x_neg < V <= V* - 1, where
    (4/3)^x_pos = (76/75) (6/5)^(b-1) and (4/3)^x_neg = (75/74) (5/4)^(b-1).  The range tested
    contains both (and is V* - 2, ..., V* + 1 for b <= 3)."""
    b = len(types)
    x_pos = (log(76 / 75) + (b - 1) * log(6 / 5)) / L43
    x_neg = (log(75 / 74) + (b - 1) * log(5 / 4)) / L43
    below = max(2, ceil(x_neg))
    above = max(1, ceil(x_pos) - 1)
    N = P3[sum(S for S, K, g in types)]
    D = P2[sum(K for S, K, g in types)]
    V = max(b, int(log((k * N) / (h * D)) / L43))
    while h * D * P2[2 * V] <= k * N * P3[V]:
        V += 1
    while V > b and h * D * P2[2 * (V - 1)] > k * N * P3[V - 1]:
        V -= 1
    for VV in range(max(b, V - below), V + above + 1):
        Delta = h * D * P2[2 * VV] - k * N * P3[VV]
        ad = abs(Delta)
        for vs in compositions(VV, b):
            G = window_G(types, vs)
            st['windows'] += 1
            cl = st['closest']
            if cl is None or ad * cl[1] < cl[0] * G:
                st['closest'] = (ad, G, list(types), h, k, vs)
            if ad > G:
                continue
            st['abs_Delta_le_G'] += 1                 # i.e. |t| >= 1
            ys = valleys(types, vs, k, Fraction(k * k * G, Delta))
            if all(abs(y) >= k for y in ys):          # the valleys are nonzero multiples of k
                st['all_valleys_ge_k'] += 1
                if LIST_VALLEY_WINDOWS:
                    st.setdefault('valley_windows', []).append(
                        dict(types=list(types), h=h, k=k, vs=list(vs),
                             valleys_over_k=[round(float(y / k), 3) for y in ys]))
            # the valley after a contraction of length v is a nonzero multiple of 3^v k, and
            # y_0 = 3^v k^2 t_0 for the last v, with t_0 >= 5 (positive) or t_0 <= -1
            tmin = 5 if Delta > 0 else 1
            if (abs(ys[0]) >= tmin * P3[vs[b - 1]] * k * k and
                    all(abs(ys[i]) >= P3[vs[i - 1]] * k for i in range(1, b))):
                st['all_reduced_valleys_ge_1'] += 1
            if G % ad == 0:
                st['hits'].append(dict(types=list(types), h=h, k=k, vs=vs, Delta=Delta,
                                       t=G // Delta))


def new_stats(mode, Smax, b):
    return dict(mode=mode, Smax=Smax, b=b, sequences=0, windows=0, abs_Delta_le_G=0,
                all_valleys_ge_k=0, all_reduced_valleys_ge_1=0, hits=[], closest=None)


def finish(st):
    cl = st['closest']
    if cl:
        st['closest'] = dict(abs_Delta_over_G=cl[0] / cl[1], types=cl[2], h=cl[3], k=cl[4],
                             vs=cl[5])
    return st


def same_pair(Smax, b):
    """windows in which every circuit uses the same ordered pair of words."""
    st = new_stats('same', Smax, b)
    for S, r, ws in classes(Smax):
        cs = [carry(w) for w in ws]
        for i, c in enumerate(cs):
            for j, c2 in enumerate(cs):
                if i != j:
                    g = gcd(c, c2)
                    st['sequences'] += 1
                    search([(S, S + r, g)] * b, c2 // g, c // g, st)
    return finish(st)


def mixed(Smax, b):
    """windows whose circuits use pairs of words with one shared ratio, not all the same pair."""
    st = new_stats('mixed', Smax, b)
    table, _, _ = shared_ratios(Smax)
    st['shared_ratios'] = len(table)
    for (h, k), pairs in sorted(table.items()):
        types = [(sum(w), sum(w) + len(w), gcd(carry(w), carry(w2))) for w, w2 in pairs]
        for tup in product(types, repeat=b):
            if len(set(tup)) == 1:
                continue
            st['sequences'] += 2
            search(list(tup), h, k, st)
            search(list(tup), k, h, st)
    return finish(st)


# Long windows of circuits of the single type (5, 7, 1) (words (3,2) and (2,3), carries 61 and
# 67) whose rational fixed point passes every size condition.  The contraction lengths of the
# second and third were found by a local search; here all three are only verified.
LONG_WINDOWS = [
    (61, 67, 'balanced', 38, 85),
    (61, 67,
     [3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 2, 3, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 2,
      3, 2, 2, 2, 2, 2, 2, 3, 2, 3, 3, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 3, 2, 2, 2, 2, 2,
      2, 2, 2, 1, 1, 2, 1, 2, 2, 2, 2, 2, 1], 73, 163),
    (67, 61,
     [3, 3, 3, 2, 3, 4, 3, 3, 2, 3, 3, 3, 3, 3, 3, 3, 3, 2, 3, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 3,
      2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 2, 2,
      3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1],
     89, 198),
]


def long_windows():
    """exact size margins of the windows above: the least of |y_0| / (t_min 3^(v_(b-1)) k^2)
    and |y_i| / (3^(v_(i-1)) k), 0 < i < b.  A margin >= 1 means every size condition holds."""
    out = []
    for h, k, vs, b, V in LONG_WINDOWS:
        if vs == 'balanced':
            vs = [(V * (i + 1)) // b - (V * i) // b for i in range(b)]
        assert len(vs) == b and sum(vs) == V and min(vs) >= 1
        types = [(5, 7, 1)] * b
        Delta = h * P2[7 * b + 2 * V] - k * P3[5 * b + V]
        G = window_G(types, vs)
        ys = valleys(types, vs, k, Fraction(k * k * G, Delta))
        assert ys[b] == Fraction(h, k) * ys[0]
        tmin = 5 if Delta > 0 else 1
        margins = [abs(ys[0]) / (tmin * P3[vs[b - 1]] * k * k)]
        margins += [abs(ys[i]) / (P3[vs[i - 1]] * k) for i in range(1, b)]
        out.append(dict(h=h, k=k, b=b, V=V, vs=vs, sign=1 if Delta > 0 else -1,
                        Delta_bits=abs(Delta).bit_length(),
                        abs_lambda_over_theta_minus_1=float(
                            '%.3g' % (Fraction(abs(Delta), k * P3[5 * b + V]))),
                        size_margin=round(float(min(margins)), 4),
                        Delta_divides_G=G % abs(Delta) == 0))
    return out


def main():
    global LIST_VALLEY_WINDOWS
    if len(sys.argv) in (4, 5):
        LIST_VALLEY_WINDOWS = sys.argv[4:] == ['list']
        mode, Smax, b = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
        print(json.dumps(same_pair(Smax, b) if mode == 'same' else mixed(Smax, b)))
        return
    res = dict(formula_check_windows=formula_check(3000),
               merge_identity_checks=merge_check(9),
               ratios=ratio_report(16),
               searches=[same_pair(16, 2), same_pair(12, 3), mixed(16, 2), mixed(16, 3)],
               long_windows=long_windows())
    print(json.dumps(res, indent=1))


if __name__ == '__main__':
    main()
