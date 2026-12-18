"""Three further checks for research/One-circuit-case.md.  Own code.

(1) Where the per-level minimum of |F| / gcd^2 (table of section 4) is attained, and the same
    minimum restricted to the two contraction lengths at the sign change of F (the least v with
    F > 0 and the one before; by section 3.2 of the previous note no other v can have
    |F| <= gcd^2).  All ordered pairs, S <= SMAX (default 18).
(2) Theorem 3 (`one_circuit_quality`) on real carries: all (w', v, h, k, t0) with
    carry(w') = h (h 2^beta - k 3^a) t0, h, k > 0, for S <= 12 and v <= 12, i.e. all instances of
    the hypotheses of the Lean lemma in this range; the inequality
    (3^v k |t0| - 1) |Delta| < 2^beta is evaluated on them.
(3) The remark "outer labels as valuations" (added to the note during the review):
    v_2(F + 3^(a+S-1)) = a_1 - 1 and v_3(F + 2^(beta+S+r-2)) = a'_r - 1, for all ordered pairs of
    words of one class with S <= 13 and v = 0..8 (not only in a configuration), and the two
    valuation formulas used at its end.

Usage (from the repository root):  python3 research/audit/scripts/notes-audit-8/check7_extras.py [SMAX]
"""
import json
import sys
from itertools import combinations
from math import gcd, log10


def compositions(S, r, lo=2):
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


def val(n, p):
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def part1(Smax):
    rows = {}
    for S in range(5, Smax + 1):
        best_all = None        # (|F|, g^2, v, v*, w, w')
        best_sc = None
        for r in range(2, S // 2 + 1):
            ws = list(compositions(S, r))
            cs = [carry(w) for w in ws]
            for i, c in enumerate(cs):
                B0 = 3 ** S * c
                for j, c2 in enumerate(cs):
                    if i == j:
                        continue
                    gg = gcd(c, c2) ** 2
                    A = 2 ** (S + r) * c2
                    B = B0
                    Fs = []
                    vstar = None
                    for v in range(1, 3 * S + 6):
                        A *= 4
                        B *= 3
                        Fs.append(A - B)
                        if vstar is None and A > B:
                            vstar = v
                    for v, F in enumerate(Fs, start=1):
                        aF = abs(F)
                        if best_all is None or aF * best_all[1] < best_all[0] * gg:
                            best_all = (aF, gg, v, vstar, ws[i], ws[j])
                        if v in (vstar - 1, vstar):
                            if best_sc is None or aF * best_sc[1] < best_sc[0] * gg:
                                best_sc = (aF, gg, v, vstar, ws[i], ws[j])
        rows[S] = dict(
            log10_min_all_v=round(log10(best_all[0]) - log10(best_all[1]), 3),
            attained_at_v=best_all[2], sign_change_at_v=best_all[3],
            log10_min_at_sign_change=round(log10(best_sc[0]) - log10(best_sc[1]), 3),
            sign_change_pair=[best_sc[4], best_sc[5], best_sc[2]])
    return rows


def divisors(n):
    out = []
    d = 1
    while d * d <= n:
        if n % d == 0:
            out.append(d)
            if d * d != n:
                out.append(n // d)
        d += 1
    return out


def part2(Smax=12, vmax=12):
    inst = 0
    worst = None
    examples = []
    for S in range(2, Smax + 1):
        for r in range(1, S // 2 + 1):
            N, D = 3 ** S, 2 ** (S + r)
            for w in compositions(S, r):
                c2 = carry(w)
                divs = divisors(c2)
                for v in range(1, vmax + 1):
                    a, beta = S + v, S + r + 2 * v
                    for h in divs:
                        for x in divisors(c2 // h):           # x = |Delta|, |t0| = c2/(h x)
                            t = c2 // (h * x)
                            for Delta in (x, -x):
                                num = h * 2 ** beta - Delta
                                if num > 0 and num % 3 ** a == 0:
                                    k = num // 3 ** a
                                    inst += 1
                                    lhs = (3 ** v * k * t - 1) * x
                                    assert lhs < 2 ** beta
                                    q = lhs / 2 ** beta
                                    if worst is None or q > worst:
                                        worst = q
                                    if len(examples) < 3:
                                        examples.append(dict(w2=w, v=v, h=h, k=k, Delta=Delta,
                                                             t0=t if Delta > 0 else -t))
    return dict(instances=inst, largest_lhs_over_2_beta=worst, examples=examples)


def part3(Smax=13):
    n = 0
    for S in range(2, Smax + 1):
        for r in range(1, S // 2 + 1):
            ws = list(compositions(S, r))
            cs = [carry(w) for w in ws]
            for w, c in zip(ws, cs):
                for w2, c2 in zip(ws, cs):
                    for v in range(0, 9):
                        a, beta = S + v, S + r + 2 * v
                        F = 2 ** beta * c2 - 3 ** a * c
                        assert val(F + 3 ** (a + S - 1), 2) == w[0] - 1
                        assert val(F + 2 ** (beta + S + r - 2), 3) == w2[-1] - 1
                        n += 1
    for m in range(1, 400):
        assert val(3 ** m - 1, 2) == (1 if m % 2 else val(m, 2) + 2)
        assert val(2 ** m - 1, 3) == (0 if m % 2 else val(m, 3) + 1)
    return dict(triples=n)


def main():
    Smax = int(sys.argv[1]) if len(sys.argv) > 1 else 18
    print(json.dumps(dict(minimum_by_level=part1(Smax), theorem_3_on_real_carries=part2(),
                          valuation_remark=part3()), indent=1))


if __name__ == '__main__':
    main()
