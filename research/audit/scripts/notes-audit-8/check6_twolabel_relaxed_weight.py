"""Two-label words, the relaxed model and the heuristic weight of research/One-circuit-case.md,
section 4.  Own code (nothing imported from experiments/).

twolabel SMAX [SALL]
    all ordered pairs (p, S - p), (p', S - p'), 2 <= p, p' <= S - 2, p != p', S <= SMAX.
    Carries from the left-to-right composition of the run maps.  For each pair the least v >= 1
    with F > 0 is found by exact comparison (no logarithm) and F is tested for
    v* - 2, ..., v* + 1 (v >= 1) against m^2, m = 3^d - 2^d, d = |p - p'|.
    For S <= SALL (default 40) every v from 1 to 3 S + 5 is tested as well, and gcd(c, c') | m.
relaxed SMAX
    labels >= 1, v from 0 to 3 S + 5, ordered pairs of words of one class with different nonzero
    carries: the five numbers 3^v c^2/F, 3^v c c'/F, 3^v c'^2/F, 4^v c c'/F, 4^v c'^2/F as
    fractions; counts |F| <= gcd^2 and the cases where all five are integers.
weight SMAX
    W(S) = sum_r sum_{u in {v, v+1}} M (M - 1) 3^(-(2S + u)),  M = C(S - r - 1, r - 1) >= 2,
    v = max(1, largest v with 4^v D <= 3^v N), as exact rationals; log10 by floats at the end.
    M is compared with the number of words for S <= 16, and v with the float formula of the note's
    script, floor(log(N/D)/log(4/3)).

Usage (from the repository root), e.g.

    python3 research/audit/scripts/notes-audit-8/check6_twolabel_relaxed_weight.py twolabel 250
    python3 research/audit/scripts/notes-audit-8/check6_twolabel_relaxed_weight.py relaxed 11
    python3 research/audit/scripts/notes-audit-8/check6_twolabel_relaxed_weight.py weight 200
"""
import json
import sys
from fractions import Fraction as Fr
from itertools import combinations
from math import comb, gcd, log, log10


def compositions(S, r, lo):
    free = S - lo * r
    if free < 0 or r < 1:
        return
    for bars in combinations(range(free + r - 1), r - 1):
        prev = -1
        out = []
        for b in bars + (free + r - 1,):
            out.append(b - prev - 1 + lo)
            prev = b
        yield tuple(out)


def carry(w):
    c, D = 0, 1
    for a in w:
        c = 3 ** a * c + D * (3 ** (a - 1) - 2 ** (a - 1))
        D *= 2 ** (a + 1)
    return c


def twolabel(Smax, Sall=40):
    pairs = tests = small = small_all_v = tests_all_v = 0
    best = None
    for S in range(4, Smax + 1):
        cs = {p: carry((p, S - p)) for p in range(2, S - 1)}
        r = 2
        for p, c in cs.items():
            for p2, c2 in cs.items():
                if p == p2:
                    continue
                pairs += 1
                d = abs(p - p2)
                m = 3 ** d - 2 ** d
                mm = m * m
                # least v >= 1 with F(v) = 2^(S + r + 2v) c' - 3^(S + v) c > 0
                A = 2 ** (S + r) * c2
                B = 3 ** S * c
                v = 0
                while True:
                    v += 1
                    A *= 4
                    B *= 3
                    if A > B:
                        break
                for u in range(max(1, v - 2), v + 2):
                    F = 2 ** (S + r + 2 * u) * c2 - 3 ** (S + u) * c
                    tests += 1
                    aF = abs(F)
                    if aF <= mm:
                        small += 1
                    if best is None or aF * best[1] < best[0] * mm:
                        best = (aF, mm, S, p, p2, u)
                if S <= Sall:
                    assert m % gcd(c, c2) == 0
                    for u in range(1, 3 * S + 6):
                        F = 2 ** (S + r + 2 * u) * c2 - 3 ** (S + u) * c
                        tests_all_v += 1
                        if abs(F) <= mm:
                            small_all_v += 1
    out = dict(Smax=Smax, ordered_pairs=pairs, tests=tests, abs_F_at_most_m_squared=small,
               closest=dict(log10_ratio=log10(best[0]) - log10(best[1]), S=best[2], p=best[3],
                            p2=best[4], v=best[5]),
               all_v_up_to_S=Sall, tests_all_v=tests_all_v,
               abs_F_at_most_m_squared_all_v=small_all_v)
    return out, 'twolabel %d' % Smax, dict(
        ordered_pairs='ordered_pairs', tests='tests', abs_F_at_most_m_squared='abs_F_at_most_m_squared')


def relaxed(Smax):
    pairs = tests = small = 0
    hits = []
    best = None
    zero_carry_words = 0
    for S in range(1, Smax + 1):
        for r in range(1, S + 1):
            ws = list(compositions(S, r, 1))
            cs = [carry(w) for w in ws]
            zero_carry_words += sum(1 for c in cs if c == 0)
            assert len(set(cs)) == len(cs)
            N, D = 3 ** S, 2 ** (S + r)
            for i, c in enumerate(cs):
                if c == 0:
                    continue
                for j, c2 in enumerate(cs):
                    if i == j or c2 == 0:
                        continue
                    pairs += 1
                    gg = gcd(c, c2) ** 2
                    for v in range(0, 3 * S + 6):
                        F = 2 ** (S + r + 2 * v) * c2 - 3 ** (S + v) * c
                        if F == 0:
                            continue
                        tests += 1
                        aF = abs(F)
                        if aF <= gg:
                            small += 1
                        if best is None or aF * best[1] < best[0] * gg:
                            best = (aF, gg, S, r, v, ws[i], ws[j])
                        if aF <= max(3 ** v, 4 ** v) * max(c, c2) ** 2:
                            five = (Fr(3 ** v * c * c, F), Fr(3 ** v * c * c2, F),
                                    Fr(3 ** v * c2 * c2, F), Fr(4 ** v * c * c2, F),
                                    Fr(4 ** v * c2 * c2, F))
                            if all(x.denominator == 1 for x in five):
                                hits.append([S, r, v, ws[i], ws[j]])
    out = dict(Smax=Smax, ordered_pairs=pairs, tests=tests, abs_F_at_most_g_squared=small,
               five_numbers_integers=hits, least_abs_F_over_g_squared=best[0] / best[1],
               closest=dict(S=best[2], r=best[3], v=best[4], w=best[5], w2=best[6]),
               words_with_carry_zero=zero_carry_words)
    return out, 'relaxed %d' % Smax, dict(
        ordered_pairs='ordered_pairs', tests='tests', abs_F_at_most_g_squared='abs_F_at_most_g_squared')


def weight(Smax):
    rows = {}
    total = Fr(0)
    float_v_differs = 0
    for S in range(4, Smax + 1):
        W = Fr(0)
        for r in range(1, S // 2 + 1):
            M = comb(S - r - 1, r - 1)
            if S <= 16:
                assert M == sum(1 for _ in compositions(S, r, 2))
            if M < 2:
                continue
            N, D = 3 ** S, 2 ** (S + r)
            v = 0
            while 4 ** (v + 1) * D <= 3 ** (v + 1) * N:
                v += 1
            v = max(1, v)
            if v != max(1, int((S * log(3) - (S + r) * log(2)) / log(4 / 3))):
                float_v_differs += 1
            for u in (v, v + 1):
                W += Fr(M * (M - 1), 3 ** (2 * S + u))
        total += W
        if S in (5, 20, 100, 200) and W > 0:
            rows[S] = log10(W.numerator) - log10(W.denominator)
    out = dict(Smax=Smax, log10_weight=rows,
               log10_total=log10(total.numerator) - log10(total.denominator),
               classes_where_float_v_differs=float_v_differs)
    if 100 in rows and 200 in rows:
        out['slope_100_to_200'] = (rows[200] - rows[100]) / 100
    return out, 'weight %d' % Smax, {}


def main():
    a = sys.argv[1:]
    if a[0] == 'twolabel':
        out, key, fields = twolabel(int(a[1]), int(a[2]) if len(a) > 2 else 40)
    elif a[0] == 'relaxed':
        out, key, fields = relaxed(int(a[1]))
    else:
        out, key, fields = weight(int(a[1]))
    print(json.dumps(out))
    with open('experiments/one_circuit_case_runs.txt') as f:
        lines = f.read().split('\n')
    for u, w in zip(lines, lines[1:]):
        if u.strip().endswith(key) and w.startswith('{'):
            sv = json.loads(w)
            cmp = {k: sv[k] == out[v] for k, v in fields.items()}
            if a[0] == 'relaxed':
                cmp['no_hits'] = sv['hits'] == [] and out['five_numbers_integers'] == []
                cmp['least_ratio'] = sv['closest']['abs_F_over_g_squared'] == \
                    out['least_abs_F_over_g_squared']
            if a[0] == 'twolabel':
                cmp['closest'] = abs(sv['closest']['log10_abs_F_over_m_squared']
                                     - out['closest']['log10_ratio']) < 1e-9
            if a[0] == 'weight':
                cmp['weights'] = all(abs(sv['log10_weight_by_S'][str(S)] - x) < 1e-6
                                     for S, x in out['log10_weight'].items())
                cmp['total'] = abs(sv['log10_total'] - out['log10_total']) < 1e-6
            print(json.dumps(dict(agreement_with_saved_run=cmp)))


if __name__ == '__main__':
    main()
