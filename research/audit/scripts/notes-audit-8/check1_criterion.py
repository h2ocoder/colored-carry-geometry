"""Independent re-implementation of the search `criterion` of research/One-circuit-case.md, section 4.

Own code (nothing imported from experiments/).  Differences from the repository script:
  * words are produced from combinations (stars and bars), not by recursion on the first label;
  * the carry is obtained by composing the affine maps of the runs from left to right,
        (N, c, D)  followed by the run a  ->  (3^a N, 3^a c + D (3^(a-1) - 2^(a-1)), 2^(a+1) D),
    and is compared with the recursion  carry(a::t) = 3^(sum t) (3^(a-1) - 2^(a-1)) + 2^(a+1) carry(t)
    quoted in the task for every word;
  * F is computed from the definition of the note,  F = 2^beta c' - 3^a c,  a = S + v,
    beta = S + r + 2 v;
  * the divisibility F | c^2 is tested directly for every (pair, v) with |F| <= c^2 (a divisor
    of the nonzero number c^2 cannot be larger), not only when |F| <= gcd^2.

Usage (from the repository root):

    python3 research/audit/scripts/notes-audit-8/check1_criterion.py 14
    python3 research/audit/scripts/notes-audit-8/check1_criterion.py 18     # several minutes

Prints one JSON object.  If experiments/one_circuit_case_runs.txt contains a `criterion N` line
with the same N, the common fields are compared and the result of the comparison is printed.
"""
import json
import sys
from itertools import combinations
from math import gcd, log10


def compositions(S, r, lo):
    """all r-tuples of integers >= lo with sum S (first label first)."""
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


def carry_left_to_right(w):
    N, c, D = 1, 0, 1
    for a in w:
        c = 3 ** a * c + D * (3 ** (a - 1) - 2 ** (a - 1))
        N *= 3 ** a
        D *= 2 ** (a + 1)
    return c


def carry_recursive(w):
    if not w:
        return 0
    a, t = w[0], w[1:]
    return 3 ** sum(t) * (3 ** (a - 1) - 2 ** (a - 1)) + 2 ** (a + 1) * carry_recursive(t)


def main():
    Smax = int(sys.argv[1]) if len(sys.argv) > 1 else 14
    words = 0
    pairs = 0
    tests = 0
    size_ok = 0            # |F| <= gcd^2
    hits = []              # F | c^2
    best = None            # (|F|, g^2, S, r, v, w, w')
    byS = {}
    big = None             # largest gcd
    low = None             # least height max(h, k), all S
    for S in range(2, Smax + 1):
        vmax = 3 * S + 5
        for r in range(1, S // 2 + 1):
            ws = list(compositions(S, r, 2))
            words += len(ws)
            cs = []
            for w in ws:
                c = carry_left_to_right(w)
                assert c == carry_recursive(w)
                assert c % 2 == 1 and c % 3 != 0
                assert 3 ** S - 2 ** (S + r) < 3 * c <= 3 * (3 ** S - 2 ** (S + r))
                cs.append(c)
            assert len(set(cs)) == len(cs)
            if len(ws) < 2:
                continue
            P3 = [3 ** (S + v) for v in range(1, vmax + 1)]
            P2 = [2 ** (S + r + 2 * v) for v in range(1, vmax + 1)]
            for i, c in enumerate(cs):
                cc = c * c
                for j, c2 in enumerate(cs):
                    if i == j:
                        continue
                    pairs += 1
                    g = gcd(c, c2)
                    gg = g * g
                    if big is None or g > big[0]:
                        big = (g, ws[i], ws[j], c // g, c2 // g, S)
                    ht = max(c, c2) // g
                    if low is None or ht < low[0]:
                        low = (ht, g, ws[i], ws[j], S)
                    m = None
                    mv = 0
                    for t in range(vmax):
                        F = P2[t] * c2 - P3[t] * c
                        aF = -F if F < 0 else F
                        if m is None or aF < m:
                            m = aF
                            mv = t + 1
                        if aF <= cc:
                            assert F != 0
                            if aF <= gg:
                                size_ok += 1
                            if cc % F == 0:
                                hits.append([S, r, t + 1, ws[i], ws[j]])
                    tests += vmax
                    if best is None or m * best[1] < best[0] * gg:
                        best = (m, gg, S, r, mv, ws[i], ws[j])
                    b = byS.get(S)
                    if b is None or m * b[1] < b[0] * gg:
                        byS[S] = (m, gg, ws[i], ws[j], mv)
    out = dict(
        Smax=Smax, words=words, ordered_pairs=pairs, tests=tests,
        abs_F_at_most_g_squared=size_ok, F_divides_c_squared=hits,
        closest=dict(abs_F=best[0], g_squared=best[1], S=best[2], r=best[3], v=best[4],
                     w=best[5], w2=best[6]),
        log10_least_by_S={S: round(log10(x[0]) - log10(x[1]), 3) for S, x in sorted(byS.items())},
        least_by_S_attained_at={S: dict(w=x[2], w2=x[3], v=x[4], height=max(
            carry_left_to_right(x[2]), carry_left_to_right(x[3])) // gcd(
            carry_left_to_right(x[2]), carry_left_to_right(x[3])), g_squared=x[1])
            for S, x in sorted(byS.items())},
        largest_gcd=dict(g=big[0], w=big[1], w2=big[2], k=big[3], h=big[4], S=big[5]),
        least_height=dict(height=low[0], g=low[1], w=low[2], w2=low[3], S=low[4]))
    print(json.dumps(out))
    # comparison with the saved run of the repository, if present for this Smax
    try:
        saved = None
        with open('experiments/one_circuit_case_runs.txt') as f:
            lines = f.read().split('\n')
        for a, b in zip(lines, lines[1:]):
            if a.strip().endswith('criterion %d' % Smax) and b.startswith('{'):
                saved = json.loads(b)
        if saved is None and Smax == 17:
            with open('experiments/one_circuit_case_results.json') as f:
                saved = json.load(f)['criterion']
        if saved is not None:
            cmp = dict(
                ordered_pairs=saved['ordered_pairs'] == pairs,
                tests=saved['tests'] == tests,
                size_count=saved['abs_F_at_most_g_squared'] == size_ok,
                no_hits=(saved['hits'] == [] and hits == []),
                closest=(saved['closest']['abs_F_over_g_squared'] == best[0] / best[1]),
                by_S=all(abs(saved['log10_least_abs_F_over_g_squared_by_S'][str(S)]
                             - out['log10_least_by_S'][S]) < 1e-9
                         for S in out['log10_least_by_S']),
                largest_gcd=saved['largest_gcd']['g'] == big[0])
            print(json.dumps(dict(agreement_with_saved_run=cmp)))
    except FileNotFoundError:
        pass


if __name__ == '__main__':
    main()
