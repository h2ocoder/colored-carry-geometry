"""Checks of the Paper-only steps of research/One-circuit-case.md (sections 1-3).  Own code.

(a) Proposition 2.  F > 0: 2^beta > 3^v c for every pair of real carries and every v (the proof
    uses only c' < N).  F < 0: the proof uses |Delta| <= g; tested on all synthetic data
    h 2^beta = k 3^a - |Delta|, c = k g, c' = h g <= N - D, |Delta| <= g, in a small box.
    Also: for real carries with F < 0 the inequality c < 2^beta does fail (so the hypothesis
    "in a configuration" is needed), and the two congruences hold.
(a2) The sentence "|F| <= g^2 < 9^S, far below the two moduli 2^beta and 3^a": the eight
    size-admissible data of the previous note (convergents, not carries) and their |F|.
(b) Theorem 3 on synthetic data: h |Delta| |t0| <= N - D  =>  (3^v k |t0| - 1) |Delta| < 2^beta.
(c) Corollary 4: for every convergent p_n/q_n (1 <= n < m) of an admissible 3^a/2^beta, a <= 60,
    let M be the largest integer with (q_n M - 1) |Delta_n| < 2^beta; then a_{n+1} >= M - 2.
(d) Consequences of Theorem 5 for all pairs with S <= 14 (maximal common prefix and suffix).
(e) Corollary 6 and the two-label divisibility for all words with S <= 16.
(f) 3^d - 2^d and divisors t0 = 5 (mod 6), d <= 12.
(g) The closed form 12 c = 4 N - 3 D + sum, v_2(3^(S-1) - c) = a_1 - 1, v_3(4c + D) = a_r - 1
    for all words with S <= 18 (also r = 1).

Usage (from the repository root):  python3 research/audit/scripts/notes-audit-8/check4_paper_proofs.py
"""
import json
from fractions import Fraction as Fr
from itertools import combinations
from math import gcd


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


def part_a(Smax=14):
    st = dict(F_positive=0, F_negative=0, F_negative_with_c_at_least_2_beta=0,
              of_these_with_abs_Delta_at_most_g=0, congruences_checked=0)
    for S in range(4, Smax + 1):
        for r in range(1, S // 2 + 1):
            cs = [carry(w) for w in compositions(S, r)]
            for c in cs:
                for c2 in cs:
                    if c == c2:
                        continue
                    g = gcd(c, c2)
                    for v in range(1, 3 * S + 6):
                        a, beta = S + v, S + r + 2 * v
                        F = 2 ** beta * c2 - 3 ** a * c
                        if F > 0:
                            st['F_positive'] += 1
                            assert 2 ** beta > 3 ** v * c >= 3 * c
                        else:
                            st['F_negative'] += 1
                            if c >= 2 ** beta:
                                st['F_negative_with_c_at_least_2_beta'] += 1
                                if abs(F) <= g * g:
                                    st['of_these_with_abs_Delta_at_most_g'] += 1
                        if c < 2 ** beta:
                            assert c == (-F * pow(3, -a, 2 ** beta)) % 2 ** beta
                            assert c2 == (F * pow(2, -beta, 3 ** a)) % 3 ** a and 0 < c2 < 3 ** a
                            st['congruences_checked'] += 1
    # synthetic data for the case F < 0
    syn = 0
    worst = None
    for S in range(2, 13):
        for r in range(1, S // 2 + 1):
            N, D = 3 ** S, 2 ** (S + r)
            for v in range(1, 9):
                a, beta = S + v, S + r + 2 * v
                for k in range(1, 3000):
                    h = (k * 3 ** a) // 2 ** beta
                    for hh in (h, h - 1):
                        if hh < 1 or gcd(hh, k) != 1:
                            continue
                        Delta = hh * 2 ** beta - k * 3 ** a
                        if Delta >= 0:
                            continue
                        gmax = (N - D) // hh                 # c' = h g <= N - D
                        if gmax < -Delta:
                            continue
                        c = k * gmax                         # the largest c for this (h, k)
                        syn += 1
                        assert c < 2 ** beta, (S, r, v, hh, k)
                        ratio = Fr(c, 2 ** beta)
                        if worst is None or ratio > worst[0]:
                            worst = (ratio, S, r, v, hh, k)
    st['synthetic_negative_cases'] = syn
    st['largest_c_over_2_beta_synthetic'] = [float(worst[0])] + list(worst[1:])
    return st


def part_a2(amax=60):
    """size-admissible data from convergents (not carries): h/k a convergent of an admissible
    3^a/2^beta, h, k >= 5 prime to six, v admissible, t0 = 5 (mod 6) of the sign of Delta, and
    both numbers k|Delta||t0|, h|Delta||t0| in ((N - D)/3, N - D].  These are the eight values of
    the previous note (section 3.4).  For each: is |F| = Delta^2 |t0| below 3^a and 2^beta?"""
    out = []
    for a in range(3, amax + 1):
        P = 3 ** a
        L = P.bit_length()
        for beta in range(L - 3, L + 4):
            Q = 2 ** beta
            if not (Q < 4 * P and P < 4 * Q):
                continue
            v_lo = max(1, 2 * beta - 3 * a)
            if v_lo > beta - a - 1 or a - v_lo < 2:
                continue
            quots = []
            r0, r1 = P, Q
            while r1:
                q, r2 = divmod(r0, r1)
                quots.append(q)
                r0, r1 = r1, r2
            p_prev, q_prev, p, q = 1, 0, quots[0], 1
            for n_ in range(len(quots) - 1):
                h, k = p, q
                Delta = h * Q - k * P
                if h >= 5 and k >= 5 and h % 2 and k % 2 and h % 3 and k % 3:
                    for v in range(v_lo, beta - a):
                        S, r = a - v, beta - a - v
                        if r < 1 or S < 2 * r:
                            continue
                        N, D = 3 ** S, 2 ** (S + r)
                        ad = abs(Delta)
                        for t in range(1, (N - D) // (max(h, k) * ad) + 1):
                            t0 = t if Delta > 0 else -t
                            if t0 % 6 != 5 or 3 * min(h, k) * ad * t <= N - D:
                                continue
                            F = Delta * Delta * t
                            out.append(dict(a=a, beta=beta, S=S, r=r, v=v, h=h, k=k, Delta=Delta,
                                            t0=t0, abs_F=F, abs_F_above_3_pow_a=F > P,
                                            abs_F_above_2_pow_beta=F > Q,
                                            abs_F_over_3_pow_a=float(Fr(F, P))))
                p_prev, q_prev, p, q = p, q, quots[n_ + 1] * p + p_prev, quots[n_ + 1] * q + q_prev
    return out


def part_b():
    n = 0
    tight = None
    for S in range(2, 11):
        for r in range(1, S // 2 + 1):
            N, D = 3 ** S, 2 ** (S + r)
            for v in range(1, 7):
                a, beta = S + v, S + r + 2 * v
                for k in range(1, 200):
                    h0 = (k * 3 ** a) // 2 ** beta
                    for h in (h0 - 1, h0, h0 + 1, h0 + 2):
                        if h < 1:
                            continue
                        Delta = h * 2 ** beta - k * 3 ** a
                        if Delta == 0:
                            continue
                        tmax = (N - D) // (h * abs(Delta))
                        for t in (1, 2, 5, tmax):
                            if t < 1 or t > tmax:
                                continue
                            lhs = (3 ** v * k * t - 1) * abs(Delta)
                            assert lhs < 2 ** beta
                            n += 1
                            x = Fr(lhs, 2 ** beta)
                            if tight is None or x > tight:
                                tight = x
    return dict(cases=n, largest_lhs_over_2_beta=float(tight))


def part_c(amax=60):
    n = 0
    slack = {}
    for a in range(3, amax + 1):
        P = 3 ** a
        L = P.bit_length()
        for beta in range(L - 3, L + 4):
            Q = 2 ** beta
            if not (Q < 4 * P and P < 4 * Q):
                continue
            quots = []
            r0, r1 = P, Q
            while r1:
                q, r2 = divmod(r0, r1)
                quots.append(q)
                r0, r1 = r1, r2
            m = len(quots) - 1
            p_prev, q_prev, p, q = 1, 0, quots[0], 1
            for n_ in range(0, m):
                Delta = p * Q - q * P
                assert Delta != 0
                if n_ >= 1:
                    M = (Q // abs(Delta) + 1) // q
                    while (q * (M + 1) - 1) * abs(Delta) < Q:
                        M += 1
                    while (q * M - 1) * abs(Delta) >= Q:
                        M -= 1
                    assert quots[n_ + 1] >= M - 2
                    d = quots[n_ + 1] - (M - 2)
                    slack[d] = slack.get(d, 0) + 1
                    n += 1
                p_prev, q_prev, p, q = p, q, quots[n_ + 1] * p + p_prev, quots[n_ + 1] * q + q_prev
    return dict(convergents=n, distribution_of_a_next_minus_M_plus_2=dict(sorted(slack.items())))


def part_d(Smax=14):
    n = 0
    for S in range(5, Smax + 1):
        for r in range(2, S // 2 + 1):
            ws = list(compositions(S, r))
            N, D = 3 ** S, 2 ** (S + r)
            for w in ws:
                c = carry(w)
                for w2 in ws:
                    if w == w2:
                        continue
                    c2 = carry(w2)
                    i = 0
                    while w[i] == w2[i]:
                        i += 1
                    j = 0
                    while w[r - 1 - j] == w2[r - 1 - j]:
                        j += 1
                    s, t = w[:i], w[r - j:]
                    m, m2 = w[i:r - j], w2[i:r - j]
                    assert len(m) == len(m2) and sum(m) == sum(m2) and m != m2
                    dm = carry(m) - carry(m2)
                    assert dm != 0
                    assert c - c2 == 3 ** sum(t) * 2 ** (sum(s) + len(s)) * dm
                    g = gcd(c, c2)
                    assert gcd(g, 6) == 1 and dm % g == 0
                    assert abs(dm) < 3 ** sum(m)
                    assert (c // g) * 3 ** (sum(m) + 1) > N - D
                    n += 1
    return dict(S_max=Smax, ordered_pairs=n)


def part_e(Smax=16):
    moves = 0
    twolab = 0
    for S in range(4, Smax + 1):
        for r in range(2, S // 2 + 1):
            for w in compositions(S, r):
                c = carry(w)
                for i in range(r - 1):
                    # move d units from label i+1 to label i:  (p, q + d) -> (p + d, q)
                    p = w[i]
                    for d in range(1, w[i + 1] - 1):
                        q = w[i + 1] - d
                        w2 = w[:i] + (p + d, q) + w[i + 2:]
                        c2 = carry(w2)
                        g = gcd(c, c2)
                        assert (3 ** d - 2 ** d) % g == 0
                        assert carry((p, q + d)) - carry((p + d, q)) == \
                            2 ** (p - 1) * 3 ** (q - 1) * (3 ** d - 2 ** d)
                        twolab += 1
                        if d == 1:
                            assert g == 1
                            moves += 1
    return dict(S_max=Smax, unit_moves_with_gcd_one=moves, two_label_middle_parts=twolab)


def part_f():
    out = {}
    for d in range(1, 13):
        m = 3 ** d - 2 ** d
        out[d] = dict(value=m, divisors_5_mod_6=[t for t in range(1, m + 1)
                                                 if m % t == 0 and t % 6 == 5])
    return out


def part_g(Smax=18):
    n = 0
    for S in range(2, Smax + 1):
        for r in range(1, S // 2 + 1):
            N, D = 3 ** S, 2 ** (S + r)
            for w in compositions(S, r):
                c = carry(w)
                A = 0
                T = 0
                for i in range(1, r):
                    A += w[i - 1]
                    T += 3 ** (S - A) * 2 ** (A + i)
                assert 12 * c == 4 * N - 3 * D + T
                assert val(3 ** (S - 1) - c, 2) == w[0] - 1
                assert val(4 * c + D, 3) == w[-1] - 1
                n += 1
    return dict(S_max=Smax, words=n)


def main():
    out = dict(a_proposition_2=part_a(), a2_size_admissible_data=part_a2(), b_theorem_3=part_b(), c_corollary_4=part_c(),
               d_theorem_5_consequences=part_d(), e_corollary_6=part_e(),
               f_three_d_minus_two_d=part_f(), g_closed_form=part_g())
    print(json.dumps(out, indent=1))


if __name__ == '__main__':
    main()
