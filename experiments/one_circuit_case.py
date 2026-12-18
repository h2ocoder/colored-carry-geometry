"""One circuit per copy: the criterion without valleys, partial quotients, two-label words.

Note: research/One-circuit-case.md.  Exact integer arithmetic, standard library only.

Two different expanding words w, w' of one clock class (S, r), carries c, c', and a contraction
length v >= 1 give two consecutive copies at different valleys if and only if

    F = 2^b c' - 3^a c   divides   c^2,        a = S + v,  b = S + r + 2v

(Lean: TwoCopies.one_circuit_iff_dvd).  With g = gcd(c, c'), k = c/g, h = c'/g this is
Delta | g for Delta = h 2^b - k 3^a = F/g, and t0 = g/Delta.

Default run (about one minute):

    python3 experiments/one_circuit_case.py > reproduced.json
    diff -u experiments/one_circuit_case_results.json reproduced.json

Single parts, one JSON line each:

    python3 experiments/one_circuit_case.py criterion 18
    python3 experiments/one_circuit_case.py relaxed 11
    python3 experiments/one_circuit_case.py quotients 3 3000
    python3 experiments/one_circuit_case.py twolabel 250
    python3 experiments/one_circuit_case.py weight 60
"""
import json
import sys
from math import comb, gcd, log, log10


def carry(w):
    """carry of a word (first label first): c_{aV} = 3^{sum V} (3^(a-1) - 2^(a-1)) + 2^(a+1) c_V."""
    c = 0
    s = 0
    for a in reversed(w):
        c = 3 ** s * (3 ** (a - 1) - 2 ** (a - 1)) + 2 ** (a + 1) * c
        s += a
    return c


def words(S, r, lo=2):
    """all words with r labels >= lo and sum S."""
    if r == 1:
        if S >= lo:
            yield (S,)
        return
    for a in range(lo, S - lo * (r - 1) + 1):
        for rest in words(S - a, r - 1, lo):
            yield (a,) + rest


def v2(n):
    return (n & -n).bit_length() - 1


def v3(n):
    k = 0
    while n % 3 == 0:
        n //= 3
        k += 1
    return k


def identities(Smax):
    """closed form 12 c = 4 N - 3 D + sum_{i=1}^{r-1} 3^(S - A_i) 2^(A_i + i), A_i = a_1 + ... + a_i;
    v_2(3^(S-1) - c) = a_1 - 1 and v_3(4 c + D) = a_r - 1 for r >= 2, with the factorizations
    3^(S-1) - c = 2^(a_1-1) (3^(S-a_1) - 4 c_u) and 4 c + D = 3^(a_r-1) (12 c_u' + 2^(S-a_r+r+1));
    the two-label formula."""
    n = 0
    for S in range(2, Smax + 1):
        for r in range(1, S // 2 + 1):
            N, D = 3 ** S, 2 ** (S + r)
            for w in words(S, r):
                c = carry(w)
                A = 0
                T = 0
                for i in range(1, r):
                    A += w[i - 1]
                    T += 3 ** (S - A) * 2 ** (A + i)
                assert 12 * c == 4 * N - 3 * D + T
                if r >= 2:
                    assert v2(3 ** (S - 1) - c) == w[0] - 1
                    assert v3(4 * c + D) == w[-1] - 1
                # the two factorizations behind these valuations (all r >= 1)
                a1, ar = w[0], w[-1]
                assert 3 ** (S - 1) - c == 2 ** (a1 - 1) * (3 ** (S - a1) - 4 * carry(w[1:]))
                assert 4 * c + D == 3 ** (ar - 1) * (12 * carry(w[:-1]) + 2 ** (S - ar + r + 1))
                if r == 2:
                    p = w[0]
                    assert c == 3 ** (S - 1) - 2 ** S + 2 ** (p - 1) * 3 ** (S - p - 1)
                n += 1
    return dict(Smax=Smax, words=n)


def criterion(Smax, lo=2, v_min=1):
    """all ordered pairs of words of one class with different nonzero carries, S <= Smax, and
    all v with v_min <= v <= 3 S + 5: does F = 4^v D c' - 3^v N c divide c^2?

    For lo = 2 this is the criterion of the note.  For lo = 1 (labels >= 1, v >= 0: a relaxed
    model with contractions inside the words) the test is that 3^v c^2 / F, 3^v c c' / F,
    3^v c'^2 / F, 4^v c c' / F and 4^v c'^2 / F are integers.

    For lo = 2 the least value of |F| / gcd(c, c')^2 is reported twice for each S: over all v,
    and over the two contraction lengths at the sign change of F (the least v with F > 0 and
    the one before it), which are the only ones at which |F| <= gcd^2 is possible."""
    st = dict(Smax=Smax, min_label=lo, v_min=v_min, ordered_pairs=0, tests=0,
              abs_F_at_most_g_squared=0, hits=[])
    best = None
    big = None
    low = None
    byS = {}
    byS_change = {}
    for S in range(lo, Smax + 1):
        vs = range(v_min, 3 * S + 6)
        p3 = [3 ** v for v in vs]
        p4 = [4 ** v for v in vs]
        for r in range(1, S // lo + 1):
            ws = list(words(S, r, lo))
            if len(ws) < 2:
                continue
            cs = [carry(w) for w in ws]
            N, D = 3 ** S, 2 ** (S + r)
            for i, c in enumerate(cs):
                if c == 0:
                    continue
                Nc = N * c
                cc = c * c
                for j, c2 in enumerate(cs):
                    if c2 == 0 or c2 == c:
                        continue
                    st['ordered_pairs'] += 1
                    g = gcd(c, c2)
                    gg = g * g
                    if lo == 2 and (big is None or g > big[0]):
                        big = (g, c, S, r, ws[i], ws[j], c // g, c2 // g)
                    if lo == 2 and S >= 6 and (low is None or max(c, c2) // g < low[0]):
                        low = (max(c, c2) // g, g, S, r, ws[i], ws[j], c // g, c2 // g)
                    Dc2 = D * c2
                    prevF = None
                    changed = False
                    for t, v in enumerate(vs):
                        F = p4[t] * Dc2 - p3[t] * Nc
                        if F == 0:
                            continue
                        st['tests'] += 1
                        aF = abs(F)
                        if lo == 2 and not changed and F > 0:
                            changed = True
                            m = aF if prevF is None else min(aF, abs(prevF))
                            bC = byS_change.get(S)
                            if bC is None or m * bC[1] < bC[0] * gg:
                                byS_change[S] = (m, gg)
                        prevF = F
                        if best is None or aF * best[1] < best[0] * gg:
                            best = (aF, gg, S, r, v, ws[i], ws[j])
                        bS = byS.get(S)
                        if bS is None or aF * bS[1] < bS[0] * gg:
                            byS[S] = (aF, gg)
                        if aF <= gg:
                            st['abs_F_at_most_g_squared'] += 1
                        if lo == 2:
                            ok = cc % F == 0
                        else:
                            ok = all(x % F == 0 for x in
                                     (p3[t] * cc, p3[t] * c * c2, p3[t] * c2 * c2,
                                      p4[t] * c * c2, p4[t] * c2 * c2))
                        if ok:
                            st['hits'].append([S, r, v, ws[i], ws[j], F])
    st['closest'] = dict(abs_F_over_g_squared=best[0] / best[1], S=best[2], r=best[3], v=best[4],
                         w=best[5], w2=best[6])
    st['log10_least_abs_F_over_g_squared_by_S'] = {
        S: round(log10(x[0]) - log10(x[1]), 3) for S, x in sorted(byS.items())}
    if lo == 2:
        st['log10_least_abs_F_over_g_squared_at_the_sign_change_by_S'] = {
            S: round(log10(x[0]) - log10(x[1]), 3) for S, x in sorted(byS_change.items())}
    if big is not None:
        st['largest_gcd'] = dict(g=big[0], c=big[1], S=big[2], r=big[3], w=big[4], w2=big[5],
                                 k=big[6], h=big[7])
    if low is not None:
        st['least_height_for_S_at_least_6'] = dict(height=low[0], g=low[1], S=low[2], r=low[3],
                                                   w=low[4], w2=low[5], k=low[6], h=low[7])
    return st


def clock_range(a, b):
    """the admissible contraction lengths for exponents (a, b): r >= 1 and S >= 2r."""
    return max(1, 2 * b - 3 * a), b - a - 1


def quotients(a_lo, a_hi):
    """partial quotients of 3^a / 2^b for the exponent pairs of the continued-fraction scan
    (experiments/two_copies_one_circuit.py, same selection of b).

    A configuration with exponents (a, b) and contraction length v >= v_lo needs a partial
    quotient a_{n+1} > 3^v |t0| - 3 >= 3^v_lo - 3 (note, Sections 2 and 4).  Reported: the largest
    partial quotient a_j, j >= 1; the last fraction (in the order of the scan) that has a
    partial quotient above 3^v_lo - 3; and, for blocks of 500 values of a, the least value of
    bits(3^v_lo - 3) - bits(largest partial quotient of the fraction)."""
    out = dict(a_range=[a_lo, a_hi], fractions=0, partial_quotients=0)
    largest = None
    last_large = None
    hist = {}
    blocks = {}
    for a in range(a_lo, a_hi + 1):
        P = 3 ** a
        b0 = P.bit_length()
        for b in range(b0 - 3, b0 + 3):
            if b < 1:
                continue
            Q = 1 << b
            if not (P < 4 * Q and 4 * P > Q):
                continue
            v_lo, v_hi = clock_range(a, b)
            if v_lo > v_hi or a - v_lo < 2:
                continue
            out['fractions'] += 1
            need = 3 ** v_lo - 3
            r0, r1 = P, Q
            n = 0
            top = 0
            while r1:
                q, r2 = divmod(r0, r1)
                if n >= 1:
                    out['partial_quotients'] += 1
                    if q > top:
                        top = q
                    if largest is None or q > largest[0]:
                        largest = (q, a, b, n)
                r0, r1 = r1, r2
                n += 1
            if top > need:
                last_large = (a, b, v_lo, top)
            gap = need.bit_length() - top.bit_length()
            key = 500 * ((a - 1) // 500)
            blk = blocks.setdefault(key, [None, 0])
            if blk[0] is None or gap < blk[0]:
                blk[0] = gap
            if top.bit_length() > blk[1]:
                blk[1] = top.bit_length()
            hist[top.bit_length()] = hist.get(top.bit_length(), 0) + 1
    out['largest_partial_quotient'] = dict(value=largest[0], a=largest[1], b=largest[2],
                                           index=largest[3])
    out['last_fraction_with_a_partial_quotient_above_the_requirement'] = (
        None if last_large is None else
        dict(a=last_large[0], b=last_large[1], v_lo=last_large[2],
             largest_partial_quotient=last_large[3]))
    out['blocks'] = [dict(a_from=k + 1, a_to=k + 500, least_gap_bits=blocks[k][0],
                          most_bits_of_a_partial_quotient=blocks[k][1])
                     for k in sorted(blocks)]
    out['fractions_by_bits_of_largest_partial_quotient'] = dict(sorted(hist.items()))
    return out


def twolabel(Smax):
    """two-label words (p, S - p), 2 <= p <= S - 2, all ordered pairs, S <= Smax, without
    continued fractions.  c_p = 3^(S-1) - 2^S + 2^(p-1) 3^(S-p-1); a configuration needs
    F | m^2 for m = 3^d - 2^d, d = |p - p'| (Lean: TwoCopies.two_label_gcd_dvd), and F | c^2.
    Tested for the four contraction lengths around the least v with F > 0."""
    st = dict(Smax=Smax, ordered_pairs=0, tests=0, abs_F_at_most_m_squared=0,
              F_divides_m_squared=0, hits=[])
    best = None
    L43 = log(4 / 3)
    for S in range(4, Smax + 1):
        N, D = 3 ** S, 2 ** (S + 2)
        M = 3 ** (S - 1) - 2 ** S
        cs = {p: M + 2 ** (p - 1) * 3 ** (S - p - 1) for p in range(2, S - 1)}
        if S <= 40:
            for p in cs:
                assert cs[p] == carry((p, S - p))
        v0 = max(1, int(log(N / D) / L43))
        for p, c in cs.items():
            Nc = N * c
            for p2, c2 in cs.items():
                if p2 == p:
                    continue
                st['ordered_pairs'] += 1
                d = abs(p - p2)
                m = 3 ** d - 2 ** d
                mm = m * m
                assert (c - c2) % m == 0
                Dc2 = D * c2
                v = v0
                while 4 ** v * Dc2 <= 3 ** v * Nc:
                    v += 1
                while v > 1 and 4 ** (v - 1) * Dc2 > 3 ** (v - 1) * Nc:
                    v -= 1
                for u in range(max(1, v - 2), v + 2):
                    F = 4 ** u * Dc2 - 3 ** u * Nc
                    st['tests'] += 1
                    aF = abs(F)
                    if best is None or aF * best[1] < best[0] * mm:
                        best = (aF, mm, S, p, p2, u)
                    if aF <= mm:
                        st['abs_F_at_most_m_squared'] += 1
                        if mm % F == 0:
                            st['F_divides_m_squared'] += 1
                            if (c * c) % F == 0:
                                st['hits'].append([S, p, p2, u, F])
    st['closest'] = dict(log10_abs_F_over_m_squared=log10(best[0]) - log10(best[1]), S=best[2],
                         p=best[3], p2=best[4], v=best[5])
    return st


def weight(Smax):
    """heuristic weight of level S (note, Section 4):
    W(S) = sum over r and over the two contraction lengths v nearest to log(N/D)/log(4/3) of
    M (M - 1) 3^(-(2S + v)), M = C(S - r - 1, r - 1) the number of words of the class."""
    rows = {}
    total = 0.0
    L43 = log(4 / 3)
    for S in range(4, Smax + 1):
        W = 0.0
        for r in range(1, S // 2 + 1):
            M = comb(S - r - 1, r - 1)
            if M < 2:
                continue
            v = max(1, int((S * log(3) - (S + r) * log(2)) / L43))
            for u in (v, v + 1):
                W += M * (M - 1) * 3.0 ** (-(2 * S + u))
        total += W
        if S % 10 == 0 or S in (5, 6, 7, 8):
            rows[S] = log10(W) if W > 0 else None
    return dict(Smax=Smax, log10_weight_by_S=rows, log10_total=log10(total))


def main():
    a = sys.argv[1:]
    if a and a[0] == 'criterion':
        print(json.dumps(criterion(int(a[1]))))
    elif a and a[0] == 'relaxed':
        print(json.dumps(criterion(int(a[1]), lo=1, v_min=0)))
    elif a and a[0] == 'quotients':
        print(json.dumps(quotients(int(a[1]), int(a[2]))))
    elif a and a[0] == 'twolabel':
        print(json.dumps(twolabel(int(a[1]))))
    elif a and a[0] == 'weight':
        print(json.dumps(weight(int(a[1]))))
    else:
        res = dict(identities=identities(18), criterion=criterion(17),
                   relaxed=criterion(10, lo=1, v_min=0), quotients=quotients(3, 2000),
                   two_label=twolabel(160), weight=weight(60))
        print(json.dumps(res, indent=1))


if __name__ == '__main__':
    main()
