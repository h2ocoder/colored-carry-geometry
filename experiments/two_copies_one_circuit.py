"""Two consecutive copies of a paired record, one circuit per copy.

Note: research/Two-consecutive-copies.md.  Exact integer arithmetic, standard library only.

Normalized coordinates x = (n - 1)/6.  An expanding word w (labels >= 2) with S odd steps and
r labels has the affine map (N x + c)/D, N = 3^S, D = 2^(S+r).  A configuration consists of
two words w, w' of one clock class (S, r) with carries c = k g, c' = h g (gcd(h, k) = 1,
h != k) and a contraction length v >= 1.  With

    a = S + v,   b = S + r + 2v,   Delta = h 2^b - k 3^a,

two consecutive copies at different valleys exist iff c = k Delta t0 and c' = h Delta t0 for
an integer t0 (Lean: TwoCopies.one_circuit_two_copies and its converse).  Then t0 is odd and
t0 = 2 mod 3, the valleys are 3^v k^2 t0, 3^v h k t0, 3^v h^2 t0, and h/k is a convergent of
3^a / 2^b (Lean: TwoCopies.one_circuit_convergent).

Default run (about half a minute):

    python3 experiments/two_copies_one_circuit.py > reproduced.json
    diff -u experiments/two_copies_one_circuit_results.json reproduced.json

Larger scans, one JSON line per range:

    python3 experiments/two_copies_one_circuit.py scan 3001 13900

Cross-check of the scan without continued fractions, for a <= 18 (several minutes):

    python3 experiments/two_copies_one_circuit.py crosscheck 18
"""
import json
import sys
from math import gcd, log


def carry(w):
    """carry of a word (first label first): c_{aV} = 3^{sum V} (3^(a-1) - 2^(a-1)) + 2^(a+1) c_V."""
    c = 0
    s = 0
    for a in reversed(w):
        c = 3 ** s * (3 ** (a - 1) - 2 ** (a - 1)) + 2 ** (a + 1) * c
        s += a
    return c


def words(S, r):
    """all words with r labels >= 2 and sum S."""
    if r == 1:
        if S >= 2:
            yield (S,)
        return
    for a in range(2, S - 2 * (r - 1) + 1):
        for rest in words(S - a, r - 1):
            yield (a,) + rest


def decode(c, S, r):
    """the word of class (S, r) with carry c, or None.

    The first label a of a word with at least two labels satisfies v_2(3^(S-1) - c) = a - 1,
    because c = 3^(S-1) - 3^(S-a) 2^(a-1) + 2^(a+1) c_rest and c_rest is odd."""
    w = []
    while True:
        if r == 0:
            return tuple(w) if (c == 0 and S == 0) else None
        if S < 2 * r or c <= 0:
            return None
        if r == 1:
            return tuple(w) + (S,) if c == 3 ** (S - 1) - 2 ** (S - 1) else None
        d = 3 ** (S - 1) - c
        if d == 0:
            return None
        a = (d & -d).bit_length()
        if a < 2 or a > S - 2 * (r - 1):
            return None
        num = c - 3 ** (S - a) * (3 ** (a - 1) - 2 ** (a - 1))
        if num % 2 ** (a + 1) != 0:
            return None
        w.append(a)
        c = num >> (a + 1)
        S -= a
        r -= 1


def selftest(Smax):
    """decode inverts carry; shift bounds; residues; carries of a class are distinct."""
    n = 0
    for S in range(2, Smax + 1):
        for r in range(1, S // 2 + 1):
            N, D = 3 ** S, 2 ** (S + r)
            seen = set()
            for w in words(S, r):
                c = carry(w)
                assert decode(c, S, r) == w
                assert 0 < c <= N - D < 3 * c
                assert gcd(c, 6) == 1 and (c + D) % 3 == 0
                assert c not in seen
                seen.add(c)
                n += 1
            for c in range(1, min(N - D, 4000) + 1):
                assert (decode(c, S, r) is not None) == (c in seen)
    return dict(Smax=Smax, words=n)


def brute(Smax):
    """all ordered pairs of distinct carries of one class, S <= Smax, both signs of Delta.

    For a pair, Delta(v) = 4^v D h - 3^v N k increases from negative to positive values; only
    the least v with Delta > 0 can have 0 < Delta <= g, and only the preceding v can have
    -g <= Delta < 0 (note, Section 3)."""
    st = dict(Smax=Smax, words=0, ordered_pairs=0, positive_within_g=0, negative_within_g=0,
              hits=[])
    best_pos = None
    best_neg = None
    L43 = log(4 / 3)
    for S in range(2, Smax + 1):
        for r in range(1, S // 2 + 1):
            ws = list(words(S, r))
            st['words'] += len(ws)
            if len(ws) < 2:
                continue
            cs = [carry(w) for w in ws]
            N, D = 3 ** S, 2 ** (S + r)
            for i, c in enumerate(cs):
                Nc = N * c
                for j, c2 in enumerate(cs):
                    if i == j:
                        continue
                    st['ordered_pairs'] += 1
                    Dc2 = D * c2
                    g = gcd(c, c2)
                    v = max(1, int(log(Nc / Dc2) / L43))
                    while 4 ** v * Dc2 <= 3 ** v * Nc:
                        v += 1
                    while v > 1 and 4 ** (v - 1) * Dc2 > 3 ** (v - 1) * Nc:
                        v -= 1
                    dp = (4 ** v * Dc2 - 3 ** v * Nc) // g
                    if best_pos is None or dp * best_pos[1] < best_pos[0] * g:
                        best_pos = (dp, g, S, r, v, ws[i], ws[j])
                    if dp <= g:
                        st['positive_within_g'] += 1
                        if g % dp == 0:
                            st['hits'].append([S, r, v, ws[i], ws[j], dp, g])
                    if v >= 2:
                        dn = (3 ** (v - 1) * Nc - 4 ** (v - 1) * Dc2) // g
                        if best_neg is None or dn * best_neg[1] < best_neg[0] * g:
                            best_neg = (dn, g, S, r, v - 1, ws[i], ws[j])
                        if dn <= g:
                            st['negative_within_g'] += 1
                            if g % dn == 0:
                                st['hits'].append([S, r, v - 1, ws[i], ws[j], -dn, g])
    for name, bst in (('smallest_positive', best_pos), ('smallest_negative', best_neg)):
        st[name] = dict(abs_Delta_over_g=bst[0] / bst[1], S=bst[2], r=bst[3], v=bst[4],
                        w=bst[5], w2=bst[6])
    return st


def clock_range(a, b):
    """the admissible contraction lengths for exponents (a, b): r >= 1 and S >= 2r."""
    return max(1, 2 * b - 3 * a), b - a - 1


def test_candidate(out, pow3, a, b, h, k, Delta):
    """size test and carry decoding for one fraction h/k."""
    if k < 5 or h < 5 or h == k or Delta == 0:
        return
    if h % 2 == 0 or k % 2 == 0 or h % 3 == 0 or k % 3 == 0:
        return
    if not (h < 3 * k and k < 3 * h):
        return
    out['admissible_hk'] += 1
    v_lo, v_hi = clock_range(a, b)
    tmin = 5 if Delta > 0 else 1          # t0 = 5 mod 6; so t0 >= 5 or t0 <= -1
    ad = abs(Delta)
    m = max(h, k) * ad * tmin
    for v in range(v_lo, v_hi + 1):
        S = a - v
        r = b - a - v
        if S < 2 * r or S < 2:
            break
        bound = pow3[S] - (1 << (S + r))   # c, c' <= N - D; non-increasing in v here
        if m > bound:
            break
        out['size_candidates'] += 1
        cand = dict(a=a, b=b, S=S, r=r, v=v, h=h, k=k, Delta=Delta, t0_tested=[])
        t = tmin
        while max(h, k) * ad * t <= bound:
            if 3 * min(h, k) * ad * t > bound:          # N - D < 3 c
                cand['t0_tested'].append(t if Delta > 0 else -t)
                w = decode(k * ad * t, S, r)
                if w is not None:
                    out['first_carry_decodes'] += 1
                    w2 = decode(h * ad * t, S, r)
                    if w2 is not None:
                        out['hits'].append(dict(S=S, r=r, v=v, h=h, k=k, Delta=Delta,
                                                t0=(t if Delta > 0 else -t), w=w, w2=w2))
            t += 6
        out['candidates'].append(cand)


def scan(a_lo, a_hi):
    """all configurations with a_lo <= S + v <= a_hi, by continued fractions.

    Euclid's algorithm on (P, Q) = (3^a, 2^b): r_0 = P, r_1 = Q, r_{n+2} = r_n - a_n r_{n+1}.
    The convergents p_n/q_n of P/Q satisfy
        q_n P - p_n Q = (-1)^n r_{n+2},      q_n r_{n+1} + q_{n-1} r_{n+2} = Q.
    For h/k = p_n/q_n this gives |Delta| = r_{n+2} and k > Q/(2 r_{n+1}).  A configuration has
    k |Delta| < 3^(a - v_lo), hence Q r_{n+2} < 2 * 3^(a - v_lo) * r_{n+1}.  Convergents that
    fail this inequality (tested on bit lengths, with a margin on the safe side) are skipped
    without computing p_n and q_n."""
    out = dict(a_range=[a_lo, a_hi], fractions=0, convergents=0, passed_remainder_filter=0,
               admissible_hk=0, size_candidates=0, first_carry_decodes=0, hits=[],
               candidates=[], min_margin_bits=None)
    pow3 = [1]
    for _ in range(a_hi + 2):
        pow3.append(pow3[-1] * 3)
    min_margin = None
    for a in range(a_lo, a_hi + 1):
        P = pow3[a]
        b0 = P.bit_length()
        for b in range(b0 - 3, b0 + 3):
            if b < 1:
                continue
            Q = 1 << b
            if not (P < 4 * Q and 4 * P > Q):        # 1/4 < 3^a / 2^b < 4
                continue
            v_lo, v_hi = clock_range(a, b)
            if v_lo > v_hi or a - v_lo < 2:
                continue
            out['fractions'] += 1
            lim = pow3[a - v_lo].bit_length() + 3 - b
            quots = []
            r0, r1 = P, Q
            n = 0
            while r1:
                q, r2 = divmod(r0, r1)
                quots.append(q)
                out['convergents'] += 1
                margin = r2.bit_length() - r1.bit_length() - lim
                if n >= 2 and r2 and (min_margin is None or margin < min_margin):
                    min_margin = margin
                if margin < 0:
                    out['passed_remainder_filter'] += 1
                    p0, q0, p1, q1 = 0, 1, 1, 0
                    for x in quots:
                        p0, q0, p1, q1 = p1, q1, x * p1 + p0, x * q1 + q0
                    Delta = p1 * Q - q1 * P
                    assert abs(Delta) == r2 and (Delta == 0 or (Delta > 0) == (n % 2 == 1))
                    test_candidate(out, pow3, a, b, p1, q1, Delta)
                r0, r1 = r1, r2
                n += 1
    out['min_margin_bits'] = min_margin
    return out


def crosscheck(a_hi):
    """size candidates for a <= a_hi without continued fractions: every denominator k below
    3^(a - v_lo), with h the integer nearest to k 3^a / 2^b (no other h can pass the size
    test, because the test forces |Delta| < 2^b / (2k))."""
    out = dict(admissible_hk=0, size_candidates=0, first_carry_decodes=0, hits=[], candidates=[])
    pow3 = [3 ** i for i in range(a_hi + 2)]
    for a in range(3, a_hi + 1):
        P = pow3[a]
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
            for k in range(5, pow3[a - v_lo]):
                h = (2 * k * P + Q) // (2 * Q)
                if gcd(h, k) != 1:
                    continue
                test_candidate(out, pow3, a, b, h, k, h * Q - k * P)
    return sorted((c['a'], c['b'], c['S'], c['r'], c['v'], c['h'], c['k'], c['Delta'])
                  for c in out['candidates'])


def main():
    if len(sys.argv) >= 4 and sys.argv[1] == 'scan':
        print(json.dumps(scan(int(sys.argv[2]), int(sys.argv[3]))))
        return
    if len(sys.argv) == 3 and sys.argv[1] == 'crosscheck':
        print(json.dumps(crosscheck(int(sys.argv[2]))))
        return
    Smax = int(sys.argv[1]) if len(sys.argv) > 1 else 20
    a_max = int(sys.argv[2]) if len(sys.argv) > 2 else 3000
    res = dict(selftest=selftest(14), all_pairs=brute(Smax))
    sc = scan(3, a_max)
    direct = crosscheck(13)
    via_cf = sorted((c['a'], c['b'], c['S'], c['r'], c['v'], c['h'], c['k'], c['Delta'])
                    for c in sc['candidates'] if c['a'] <= 13)
    res['crosscheck_a_le_13'] = dict(direct=direct, continued_fractions=via_cf,
                                     equal=(direct == via_cf))
    res['continued_fraction_scan'] = sc
    print(json.dumps(res, indent=1))


if __name__ == '__main__':
    main()
