"""Sign mirror: redo the stride, cycle and factor-swap checks for 3x-1.

Python 3.8+, standard library. The heavy enumerations are in sign_mirror.cpp,
which this script compiles with g++ into a temporary directory and cross-checks.

    python3 experiments/sign_mirror.py > experiments/sign_mirror_results.json

Runs in a few minutes on one core. Every assertion is an exact integer test.
"""
import hashlib
import json
import os
import subprocess
import sys
import tempfile
from collections import Counter
from decimal import Decimal, getcontext
from fractions import Fraction
from math import comb, gcd, isqrt

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = {"commit_read": "0ad3f3b", "date": "2026-12-17"}


def log(msg):
    print(msg, file=sys.stderr, flush=True)


def build_helper():
    tmp = tempfile.mkdtemp(prefix="sign_mirror_")
    exe = os.path.join(tmp, "sign_mirror")
    subprocess.run(["g++", "-O2", "-std=c++17", "-o", exe, os.path.join(HERE, "sign_mirror.cpp")], check=True)
    return exe


def helper(exe, *args):
    res = subprocess.run([exe] + [str(a) for a in args], check=True, capture_output=True, text=True)
    return json.loads(res.stdout)


# ------------------------------------------------------------------ basics
def T(x, c):
    """Shortened step: halve, after 3x+c at odd x. Defined on all integers."""
    return (3 * x + c) // 2 if x & 1 else x // 2


def first_drop(x, c, cap=10**6):
    """(landing, bits k, odd count s, word) at the first value strictly below x, else None."""
    y, s, w = x, 0, []
    while len(w) < cap:
        if y & 1:
            y = (3 * y + c) // 2
            s += 1
            w.append("1")
        else:
            y //= 2
            w.append("0")
        if y < x:
            return y, len(w), s, "".join(w)
    return None


def offset(word):
    c = 0
    for i, b in enumerate(word):
        if b == "1":
            c = 3 * c + (1 << i)
    return c


def kceil(s):
    """ceil(s*log2 3) for s >= 1, exactly."""
    return (3 ** s).bit_length()


def family_words(s):
    """Words with every nonempty proper prefix slope above one and final slope below one.

    Ones sit at e_0 = 0 < e_1 < ... with e_i <= floor(i*log2 3); the length is ceil(s*log2 3).
    """
    k = kceil(s)
    dmax = [0] + [(3 ** i).bit_length() - 1 for i in range(1, s)]
    out = []

    def rec(i, nxt, pos):
        if i == s:
            w = ["0"] * k
            for e in pos:
                w[e] = "1"
            out.append("".join(w))
            return
        for e in range(nxt, dmax[i] + 1):
            rec(i + 1, e + 1, pos + [e])

    rec(1, 1, [0])
    return out


def slopes_ok(word):
    s = 0
    for i, b in enumerate(word, 1):
        s += b == "1"
        if i < len(word) and not 3 ** s > 2 ** i:
            return False
    return 3 ** s < 2 ** len(word)


def sieve(n):
    flags = bytearray([1]) * (n + 1)
    flags[:2] = b"\0\0"
    for i in range(2, isqrt(n) + 1):
        if flags[i]:
            flags[i * i::i] = bytearray(len(range(i * i, n + 1, i)))
    return [i for i in range(n + 1) if flags[i]]


def divisors(n):
    small = [d for d in range(1, isqrt(n) + 1) if n % d == 0]
    return sorted(set(small + [n // d for d in small]))


def necklaces(n, s):
    g, tot = gcd(n, s), 0
    for d in divisors(g):
        phi = sum(1 for i in range(1, d + 1) if gcd(i, d) == 1)
        tot += phi * comb(n // d, s // d)
    assert tot % n == 0
    return tot // n


# ------------------------------------------------------------------ 1. mirror lemma
def check_mirror_lemma():
    for x in range(-5000, 5001):
        assert T(-x, -1) == -T(x, 1)
    checked = 0
    for s in range(1, 9):
        for w in family_words(s):
            k, C = len(w), offset(w)
            assert slopes_ok(w)
            plus = (-C * pow(3 ** s, -1, 2 ** k)) % 2 ** k
            minus = (C * pow(3 ** s, -1, 2 ** k)) % 2 ** k
            assert (plus + minus) % 2 ** k == 0
            for t in (1, 2, 5):
                for sign, r in ((1, plus), (-1, minus)):
                    x = r + t * 2 ** k
                    y, bits = x, []
                    for _ in range(k):
                        bits.append(str(y & 1))
                        y = T(y, sign)
                    assert "".join(bits) == w and y * 2 ** k == 3 ** s * x + sign * C
            checked += 1
    # every finite word, not only first-drop words
    for k in range(1, 11):
        for m in range(2 ** k):
            w = format(m, "0%db" % k)
            s, C = w.count("1"), offset(w)
            r = (C * pow(3 ** s, -1, 2 ** k)) % 2 ** k
            x, y, bits = r + 2 ** k, r + 2 ** k, []
            for _ in range(k):
                bits.append(str(y & 1))
                y = T(y, -1)
            assert "".join(bits) == w and y * 2 ** k == 3 ** s * x - C
    OUT["mirror_lemma"] = {"negation_range": 5000, "family_words_checked": checked, "all_words_to_length": 10}


# ------------------------------------------------------------------ early drops under 3x-1
def early_drop_bound(hmax):
    """Starts whose 3x-1 first drop has ordinary length <= hmax while 3^s > 2^k are below this."""
    best = Fraction(0)
    for s in range(1, hmax):
        for k in range(s, hmax - s + 1):
            if 2 ** k < 3 ** s:
                C = sum(3 ** (s - 1 - i) * 2 ** min(k - s + i, (3 ** i).bit_length() - 1) for i in range(s))
                best = max(best, Fraction(C, 3 ** s - 2 ** k))
    return best


def check_early_drops():
    b19, b55, b256 = early_drop_bound(19), early_drop_bound(55), early_drop_bound(256)
    assert b19 < 28 and b55 < 220
    limit = 1 << 16
    assert b256 < limit
    never, early = [], []
    for x in range(2, limit):
        d = first_drop(x, -1, cap=4000)
        if d is None:
            never.append(x)
        elif 3 ** d[2] > 2 ** d[1]:
            early.append(x)
    assert never == [5, 17] and early == []
    OUT["early_drops_minus"] = {
        "bound_h19": float(b19), "bound_h55": float(b55), "bound_h256": float(b256),
        "scan_limit": limit, "starts_that_never_drop": never, "drops_before_slope_crossing": early}


# ------------------------------------------------------------------ 1b. length 19
def check_length_19():
    words = family_words(7)
    assert len(words) == 30 and all(len(w) == 12 for w in words)
    limit = 4096 * 40
    res = {}
    for sign in (1, -1):
        starts = []
        for x in range(2, limit):
            d = first_drop(x, sign, cap=4000)
            if d and d[1] + d[2] == 19:
                starts.append((x, d[0], d[3]))
        assert {w for _, _, w in starts} == set(words) and len(starts) == 30 * 40
        firsts = {}
        for x, d, w in starts:
            firsts.setdefault(w, (x, d))
        order = sorted(firsts, key=lambda w: firsts[w][0])
        rows = []
        for slot, w in enumerate(order, 1):
            x0, d0 = firsts[w]
            C = offset(w)
            assert x0 == (-sign * C * pow(3 ** 7, -1, 4096)) % 4096
            assert 4096 * d0 == 2187 * x0 + sign * C
            rows.append([slot, w, C, x0, d0, x0 - d0])
        # ranks are slot + 30 t exactly
        for rank, (x, d, w) in enumerate(starts, 1):
            slot = order.index(w) + 1
            assert rank == slot + 30 * ((x - firsts[w][0]) // 4096)
            assert (x - d - (firsts[w][0] - firsts[w][1])) % 1909 == 0
        by23 = [r[0] for r in rows if r[5] % 23 == 0]
        by83 = [r[0] for r in rows if r[5] % 83 == 0]
        res[sign] = (rows, by23, by83)
    plus, minus = res[1], res[-1]
    assert plus[1] == [8] and plus[2] == [] and minus[1] == [23] and minus[2] == []
    assert plus[0][7][1:] == ["111111000100", 2507, 1087, 581, 506]
    assert minus[0][22][1:] == ["111111000100", 2507, 3009, 1606, 1403]
    # the two orders are exact reverses, and the starts are negatives modulo 4096
    for i in range(30):
        assert plus[0][i][1] == minus[0][29 - i][1]
        assert plus[0][i][3] + minus[0][29 - i][3] == 4096
        assert (plus[0][i][5] + minus[0][29 - i][5]) % 1909 == 0
    primes = set(sieve(400))
    prime_ranks = [r for r in range(23, 400, 30) if r in primes]
    examples = []
    for r in prime_ranks[:6]:
        t = (r - 23) // 30
        x = 3009 + 4096 * t
        d = first_drop(x, -1)
        assert d[1] + d[2] == 19 and (x - d[0]) % 23 == 0
        examples.append([r, x, d[0], x - d[0], (x - d[0]) // 23])
    OUT["length_19"] = {
        "families": 30, "scan_limit": limit,
        "plus": {"rows": plus[0], "slots_gap_div_23": plus[1], "slots_gap_div_83": plus[2]},
        "minus": {"rows": minus[0], "slots_gap_div_23": minus[1], "slots_gap_div_83": minus[2],
                  "prime_ranks_below_400_in_slot_23": prime_ranks,
                  "rank_start_landing_gap_gap_over_23": examples},
        "order_reversed": True}


# ------------------------------------------------------------------ 2. cycles
def minimum_bounds(N, s):
    """Exact range of a possible least scaled state on a cycle of mean N/s."""
    q = 2 ** N - 3 ** s
    if q > 0:
        ok = lambda m: (3 * m + q) ** s >= 2 ** N * m ** s
        lo = 1
    else:
        ok = lambda m: (3 * m + q) ** s <= 2 ** N * m ** s
        lo = -q                         # every state of a positive 3x-1 cycle is at least 1
    assert ok(lo)
    hi = lo
    while ok(2 * hi):
        hi *= 2
    a, b = hi, 2 * hi
    while b - a > 1:
        m = (a + b) // 2
        a, b = (m, b) if ok(m) else (a, m)
    return lo, a


def python_cycles(N, s):
    """Independent slow recount of the helper's cycle list."""
    q = 2 ** N - 3 ** s
    lo, hi = minimum_bounds(N, s)
    found = []
    for z0 in range(lo | 1, hi + 1, 2):
        if z0 % 3 == 0:
            continue
        y, so, no, seen = z0, 0, 0, set()
        while True:
            w = 3 * y + q
            v = (w & -w).bit_length() - 1
            y, so, no = w >> v, so + 1, no + v
            if y < z0 or y in seen:
                break
            if y == z0:
                if no * s == so * N:
                    found.append([z0, so, no, gcd(z0, abs(q))])
                break
            seen.add(y)
    return found


def check_cycles(exe):
    table, special = [], {}
    pairs = [(N, s) for s in range(1, 13) for N in range(s, 2 * s)] + [(24, 16)]
    for N, s in pairs:
        q = 2 ** N - 3 ** s
        lo, hi = minimum_bounds(N, s)
        r = helper(exe, "cycles", N, s, lo, hi)
        cyc = r["cycles"]
        if hi - lo < 20000:
            assert sorted(cyc) == sorted(python_cycles(N, s)), (N, s)
        aq = abs(q)
        base = s // gcd(N, s)
        B = len(cyc)
        nk = necklaces(N, s)
        assert B >= nk
        assert sum(1 for c in cyc if c[1] <= s and s % c[1] == 0) == nk       # the necklace cycles
        divs = divisors(aq)
        by_q = {Q: sum(1 for c in cyc if Q % (aq // c[3]) == 0) for Q in divs}
        qmax = max(Q for Q in divs if Q ** 3 <= aq ** 2)
        mult = sorted(Counter(c[1] // base for c in cyc).items())
        status = "equal" if B == qmax else ("below" if B < qmax else "above")
        row = {"N": N, "s": s, "sign": "+" if q > 0 else "-", "denominator": aq, "B": B,
               "necklaces": nk, "largest_Q_with_Q3_le_den2": qmax, "status": status,
               "by_divisor": {str(Q): n for Q, n in by_q.items()},
               "by_period_multiple": mult, "candidates": [lo, hi],
               "stops": [r["drops"], r["repeats"], r["other_mean"]]}
        table.append(row)
        special[(N, s)] = (row, cyc)
    r127, c127 = special[(12, 7)]
    assert r127["B"] == 83 and r127["by_period_multiple"] == [(1, 66), (2, 8), (3, 5), (4, 2), (6, 1), (12, 1)]
    assert r127["by_divisor"] == {"1": 0, "23": 0, "83": 3, "1909": 83}
    assert r127["candidates"] == [1, 6785]
    repo = helper(exe, "cycles", 12, 7, 1, 7635)        # the candidate range used in Denominator-83.md
    assert [repo["drops"], repo["repeats"], repo["other_mean"]] == [2299, 159, 4]
    assert sorted(repo["cycles"]) == sorted(c127)
    r117, c117 = special[(11, 7)]
    assert r117["B"] == 36 and r117["by_period_multiple"] == [(1, 30), (2, 4), (3, 2)]
    assert r117["by_divisor"] == {"1": 1, "139": 36}
    integral = [c for c in c117 if c[3] == 139]
    assert integral == [[17 * 139, 7, 11, 139]]
    # x_min <= 1/(3-2^(11/7)) < 36, i.e. (3m-139)^7 <= 2^11 m^7 fails at m = 36*139
    assert (3 * 36 * 139 - 139) ** 7 > 2 ** 11 * (36 * 139) ** 7 and r117["candidates"][1] < 36 * 139
    assert 1909 + 139 == 2048
    for s in range(1, 400):
        k = kceil(s)
        D, E = 2 ** k - 3 ** s, 3 ** s - 2 ** (k - 1)
        assert D > 0 and E > 0 and D + E == 2 ** (k - 1) and gcd(D, E) == 1
    OUT["cycles"] = {
        "table": table,
        "minus_period_14_and_21_minima_over_139": sorted(
            [c[0], c[1]] for c in c117 if c[1] > 7),
        "plus_equalities_in_table": [[r["N"], r["s"], r["largest_Q_with_Q3_le_den2"]] for r in table
                                     if r["sign"] == "+" and r["status"] == "equal"],
        "minus_equalities_in_table": [[r["N"], r["s"], r["largest_Q_with_Q3_le_den2"]] for r in table
                                      if r["sign"] == "-" and r["status"] == "equal"],
        "minus_failures_in_table": [[r["N"], r["s"], r["B"], r["largest_Q_with_Q3_le_den2"]] for r in table
                                    if r["sign"] == "-" and r["status"] == "below"],
    }
    return {k: v[0] for k, v in special.items()}


def check_count_theorem(rows):
    """Finite part of the divisor bound on 3/2 <= N/s < 2, both signs."""
    NMAX = 60
    # entropy step at N >= 60: C(N,s)/N >= 3^N 2^(-2N/3)/(N(N+1)) and den^(2/3) < 2^(2N/3) or 3^(4N/9)
    assert 3 ** (3 * NMAX) > 2 ** (4 * NMAX) * (NMAX * (NMAX + 1)) ** 3
    assert 3 ** (5 * NMAX) > 2 ** (6 * NMAX) * (NMAX * (NMAX + 1)) ** 9
    assert 27 * NMAX ** 3 > 16 * (NMAX + 2) ** 3 and 243 * NMAX ** 9 > 64 * (NMAX + 2) ** 9
    for N in range(2, 400):                      # entropy lower bound for the binomial, spot-checked exactly
        for s in range(N // 2 + 1, 2 * N // 3 + 1):
            # C(N,s) (N+1) >= (N/s)^s (N/(N-s))^(N-s)
            assert comb(N, s) * (N + 1) * s ** s * (N - s) ** (N - s) >= N ** N
    leftover, need_exact = [], []
    for N in range(2, NMAX):
        for s in range(1, N):
            if not (3 * s <= 2 * N < 4 * s):
                continue
            q = 2 ** N - 3 ** s
            aq = abs(q)
            if comb(N, s) ** 3 > N ** 3 * aq ** 2:
                continue
            assert aq < 10 ** 12
            qmax = max(Q for Q in divisors(aq) if Q ** 3 <= aq ** 2)
            nk = necklaces(N, s)
            leftover.append([N, s, "+" if q > 0 else "-", aq, nk, qmax])
            if qmax >= nk:
                need_exact.append((N, s))
    assert need_exact == [(3, 2), (9, 6), (12, 7), (12, 8), (15, 10), (18, 12), (24, 16)]
    verdict = []
    for N, s in need_exact:
        r = rows[(N, s)]
        verdict.append([N, s, r["sign"], r["denominator"], r["B"], r["largest_Q_with_Q3_le_den2"], r["status"]])
    assert [v[6] for v in verdict] == ["equal", "below", "equal", "below", "below", "below", "below"]
    failing = []
    for N, s in need_exact:
        r = rows[(N, s)]
        aq, B = r["denominator"], r["B"]
        eligible = [Q for Q in divisors(aq) if Q ** 3 <= aq ** 2]
        if r["status"] == "below":
            assert B not in eligible
            failing.append([N, s, aq, B, [Q for Q in eligible if Q > B]])
        else:
            assert max(eligible) == B
    assert [f[4] for f in failing] == [[31], [85, 145], [641], [1241, 2263, 3689], [53285]]
    assert all(N == 3 * (s // 2) and s % 2 == 0 for N, s in need_exact if (N, s) != (12, 7))
    # asymptotic threshold: H(u) = (2/3) u log2 3
    from math import log2
    H = lambda u: -u * log2(u) - (1 - u) * log2(1 - u)
    a, b = 0.7, 0.8
    for _ in range(60):
        m = (a + b) / 2
        a, b = (m, b) if H(m) > 2 * m * log2(3) / 3 else (a, m)
    OUT["count_theorem"] = {
        "range": "3/2 <= N/s < 2", "entropy_from_N": NMAX,
        "pairs_failing_cube_test": leftover, "pairs_needing_exact_count": verdict,
        "failures_N_s_den_B_divisors_above_B": failing,
        "threshold_ratio_N_over_s": round(1 / a, 6)}


# ------------------------------------------------------------------ 3. debuts
def check_debuts(exe):
    getcontext().prec = 80
    alpha = Decimal(3).ln() / Decimal(2).ln()
    A = int(alpha * 2 ** 90)
    assert A == (106365032 << 64) | 16712675829213047880
    assert int((alpha - Decimal(10) ** -60) * 2 ** 90) == A == int((alpha + Decimal(10) ** -60) * 2 ** 90)
    p3 = 1
    for s in range(1, 20001):
        p3 *= 3
        assert (s * A) >> 90 == (s * (A + 1)) >> 90 == p3.bit_length() - 1
    r = helper(exe, "debut", 50000, "all")
    rows = r["rows"]
    assert r["parents"] == 5131 == len(rows)
    primes = sieve(620000)
    for p, q, *_ in rows:
        assert primes[p - 1] == q

    def k_of(s):
        lo = (s * A) >> 90
        assert lo == (s * (A + 1)) >> 90
        return lo + 1

    def hits(prime, s):
        k = k_of(s)
        return pow(2, k, prime) == pow(3, s, prime), pow(2, k - 1, prime) == pow(3, s, prime)

    for p, q, dp, dq, ep, eq_, jp, jm in rows:      # every reported debut is a hit
        assert hits(p, dp)[0] and hits(q, dq)[0] and hits(p, ep)[1] and hits(q, eq_)[1]
    # minimality recomputed in Python for parents up to 1000
    def slow_debut(prime):
        dp = dm = 0
        t3, t2, k, s = 1, 1, 0, 0
        while not (dp and dm):
            s += 1
            kk = k_of(s)
            t3 = t3 * 3 % prime
            t2 = t2 * (1 << (kk - k)) % prime
            k = kk
            if not dp and t2 == t3:
                dp = s
            if not dm and t2 == 2 * t3 % prime:
                dm = s
        return dp, dm
    rechecked = 0
    for p, q, dp, dq, ep, eq_, jp, jm in rows:
        if p > 1000:
            break
        assert slow_debut(p) == (dp, ep) and slow_debut(q) == (dq, eq_)
        rechecked += 1
    equal_plus = [[x[0], x[1], x[2]] for x in rows if x[2] == x[3]]
    equal_minus = [[x[0], x[1], x[4]] for x in rows if x[4] == x[5]]
    joint_plus = [[x[0], x[1], x[2], x[3]] for x in rows if x[6]]
    joint_minus = [[x[0], x[1], x[4], x[5]] for x in rows if x[7]]
    assert equal_plus == [[23, 83, 7]]
    assert joint_plus == [[7, 17, 2, 38], [19, 67, 19, 30], [23, 83, 7, 7], [37, 157, 31, 87],
                          [15641, 171697, 6724, 71742]]
    digest = hashlib.sha256(json.dumps(rows, separators=(",", ":")).encode()).hexdigest()
    # crude reference: if a prime r divided each term independently with probability 1/r
    ref_equal = sum(Fraction(1, x[0] + x[1] - 1) for x in rows)
    ref_joint = sum(Fraction(1, x[0]) + Fraction(1, x[1]) - Fraction(1, x[0] + x[1] - 1) for x in rows)
    by_s = {}
    for s in range(1, 13):
        k = kceil(s)
        by_s[s] = [k, 2 ** k - 3 ** s, 3 ** s - 2 ** (k - 1)]
    OUT["debuts"] = {
        "parents": 5131, "parent_range": [5, 50000], "largest_debut_seen": r["max_debut"],
        "columns": ["p", "P(p)", "d+(p)", "d+(P(p))", "d-(p)", "d-(P(p))"],
        "first_rows": [x[:6] for x in rows[:12]],
        "row_23": [x[:6] for x in rows if x[0] == 23][0],
        "equal_debut_plus": equal_plus, "equal_debut_minus": equal_minus,
        "joint_debut_is_an_individual_debut_plus": joint_plus,
        "joint_debut_is_an_individual_debut_minus": joint_minus,
        "python_minimality_recheck_parents": rechecked,
        "independent_model_expected_equal_debuts": round(float(ref_equal), 4),
        "independent_model_expected_joint_coincidences": round(float(ref_joint), 4),
        "sha256_of_all_rows": digest,
        "s_k_D_E": by_s}


# ------------------------------------------------------------------ 4. factor swaps
def word_from_offset(s, k, C):
    word = ["0"] * k
    for i in range(s):
        if C <= 0:
            return None
        j = (C & -C).bit_length() - 1
        if j >= k or word[j] == "1":
            return None
        word[j] = "1"
        C -= 3 ** (s - 1 - i) << j
    w = "".join(word)
    return w if C == 0 and slopes_ok(w) else None


def witness(p, q, s, k, c, sign):
    """Least positive cofactor in the class of the template, verified on both actual paths."""
    U, V = 2 ** k, 3 ** s
    a = (-sign * c * pow(V, -1, U)) % U
    w1, w2 = word_from_offset(s, k, p * c), word_from_offset(s, k, q * c)
    assert w1 and w2 and a % 2 == 1
    b = (V * a + sign * c) // U
    for r, w in ((p, w1), (q, w2)):
        d = first_drop(r * a, sign)
        assert d == (r * b, k, s, w)
    return a, b


def check_swaps(exe):
    t = helper(exe, "templates", 21, 23, 83, 29, 109)
    counts = [x["words"] for x in t["by_s"]]
    assert counts[:13] == [1, 1, 2, 3, 7, 12, 30, 85, 173, 476, 961, 2652, 8045]
    matches = {x["s"]: x["matches"] for x in t["by_s"] if x["matches"]}
    assert sorted(matches) == [20, 21]
    expect = {(29, 109, 20): [122492677], (23, 83, 21): [501439237, 548014405, 598346053],
              (29, 109, 21): [377963791, 401769743]}
    got = {}
    for s, ms in matches.items():
        for p, q, c, m1, m2 in ms:
            got.setdefault((p, q, s), []).append(c)
            w1 = "".join("1" if m1 >> i & 1 else "0" for i in range(kceil(s)))
            assert offset(w1) == p * c and word_from_offset(s, kceil(s), p * c) == w1
    assert got == expect
    wit = []
    for (p, q, s), cs in sorted(expect.items()):
        for c in cs:
            ap, bp = witness(p, q, s, kceil(s), c, 1)
            am, bm = witness(p, q, s, kceil(s), c, -1)
            assert (ap + am) % 2 ** kceil(s) == 0
            wit.append({"p": p, "q": q, "s": s, "k": kceil(s), "c": c,
                        "plus_a_b": [ap, bp], "minus_a_b": [am, bm]})
    assert [2208772057, 1344860989] in [w["plus_a_b"] for w in wit]
    assert [3073883595, 2495471707] in [w["plus_a_b"] for w in wit]
    least_minus = {pq: min(w["minus_a_b"] for w in wit if (w["p"], w["q"]) == pq and w["s"] == smin)
                   for pq, smin in (((23, 83), 21), ((29, 109), 20))}
    assert least_minus[(23, 83)] == [3982020647, 2424543632]
    assert least_minus[(29, 109)] == [1221083701, 991312694]
    # two-logarithm constant: nonzero |i log 3 - j log 2| > 1/75 for |i| <= 21
    for i in range(1, 22):
        v = 3 ** i
        for j in (v.bit_length() - 1, v.bit_length()):
            assert 75 * abs(2 ** j - v) > max(2 ** j, v)
    assert 75 * 21 < 3 * 526 - 1
    # small cofactors: no proportional landing at all, either sign
    scans = []
    for sign in (1, -1):
        for p, q in ((23, 83), (29, 109)):
            r = helper(exe, "swapscan", sign, 20000001, p, q)
            assert r["hits"] == [] and r["no_drop"] == 0
            scans.append([sign, p, q, r["amax"], len(r["hits"])])
    # longer rows of the triangle: the mirrored least residue is a witness with the same counts
    tri = [(83, 431, 32, 51, 27814506633739),
           (23, 431, 99, 157, 9059221373020332038751622513569455976858950893)]
    tri_out = []
    for p, q, s, k, c in tri:
        assert k == kceil(s)
        ap, bp = witness(p, q, s, k, c, 1)
        am, bm = witness(p, q, s, k, c, -1)
        tri_out.append({"p": p, "q": q, "s": s, "k": k, "plus_a": ap, "minus_a": am, "minus_b": bm})
    assert tri_out[0]["plus_a"] == 2165466678383989
    # mod 4 necessity
    for sign, bad in ((1, 1), (-1, 3)):
        for x in range(5, 4000, 2):
            if x % 4 == bad:
                d = first_drop(x, sign)
                assert d[1:] == (2, 1, "10") and 4 * d[0] == 3 * x + sign
    # three-factor obstruction for 23, 83, 431 modulo 32
    short = {1: {"10": 1, "1100": 5, "11010": 23, "11100": 19}, -1: {"10": 1, "1100": 5, "11010": 23, "11100": 19}}
    obstruction = {}
    for sign in (1, -1):
        table = []
        for a in range(1, 32, 2):
            pick = None
            for r in (23, 83, 431):
                for w, C in short[sign].items():
                    cls = (-sign * C * pow(3 ** w.count("1"), -1, 2 ** len(w))) % 2 ** len(w)
                    if (r * a) % 2 ** len(w) == cls and C % r:
                        pick = [a, r, w, C]
            assert pick, (sign, a)
            table.append(pick)
        for a in range(1, 20001, 2):
            ok = False
            for r in (23, 83, 431):
                d = first_drop(r * a, sign)
                if d[1] + d[2] <= 8 and d[0] % r:
                    ok = True
            assert ok
        obstruction["+" if sign == 1 else "-"] = table
    # residues of the cofactor class for every template with s <= 23
    t23 = helper(exe, "templates", 23, 23, 83, 29, 109)
    residues = {}
    for x in t23["by_s"]:
        for p, q, c, m1, m2 in x["matches"]:
            U = 2 ** x["k"]
            am = (c * pow(3 ** x["s"], -1, U)) % U
            key = "%d,%d" % (p, q)
            residues.setdefault(key, Counter())[((U - am) % 32, am % 32)] += 1
    template_counts = {"%d,%d" % (p, q): [[x["s"], sum(1 for m in x["matches"] if m[0] == p)]
                                          for x in t23["by_s"] if any(m[0] == p for m in x["matches"])]
                       for p, q in ((23, 83), (29, 109))}
    assert template_counts["23,83"] == [[21, 3], [22, 12], [23, 19]]
    assert residues["23,83"] == Counter({(25, 7): 34})
    # classes of a mod 32 that avoid every first drop of at most five bits on both paths
    allowed = {}
    for sign in (1, -1):
        bad = set()
        for w in ("10", "1100", "11010", "11100"):
            cls = (-sign * offset(w) * pow(3 ** w.count("1"), -1, 2 ** len(w))) % 2 ** len(w)
            bad |= {x for x in range(32) if x % 2 ** len(w) == cls}
        allowed["+" if sign == 1 else "-"] = [a for a in range(1, 32, 2)
                                              if (23 * a) % 32 not in bad and (83 * a) % 32 not in bad]
    assert allowed == {"+": [25, 29], "-": [3, 7]}
    # prime-power cofactors a = l^e
    odd_primes = sieve(2000)[1:]
    for l in range(1, 16, 2):
        assert pow(l, 4, 16) == 1 and pow(l, 2, 8) == 1
    for l in odd_primes:
        for e in (4, 8, 12):               # 3x+1: 4 | e forces a = 1 mod 16, and 83a drops by 1100
            d = first_drop(83 * l ** e, 1)
            assert d[3] == "1100" and d[0] % 83
        for e in (2, 4, 6):                # 3x-1: e even forces 23a = 3 mod 4, a drop by 10
            d = first_drop(23 * l ** e, -1)
            assert d[3] == "10" and d[0] % 23
    for e in range(1, 400):                # 3x+1, a = 23^e: one of the two obstructions always applies
        a = pow(23, e, 16)
        assert a == 1 if e % 2 == 0 else (23 * a) % 4 == 1
    for e in range(1, 400):                # 3x-1, a = 83^e: only e = 5 mod 8 reaches an allowed class
        assert (pow(83, e, 32) in allowed["-"]) == (e % 8 == 5) and pow(83, e, 32) != 7
    U = 2 ** 34
    classes = []
    for c in (501439237, 548014405, 598346053):
        a0 = (c * pow(3 ** 21, -1, U)) % U
        assert a0 % 32 == 7 and (U - a0) % 16 == 9
        target = a0 * pow(23, -1, U) % U              # (23^2)^m = target
        g, m = 529, 0
        assert target % 16 == 1 and g % 32 == 17
        for bit in range(30):                         # lift the exponent one bit at a time
            if pow(g, m, 1 << (bit + 5)) != target % (1 << (bit + 5)):
                m += 1 << bit
        e = 1 + 2 * m
        assert pow(23, e, U) == a0 and 0 < e < 2 ** 31
        assert pow(23, e + 2 ** 31, U) == a0 and pow(23, e + 2 ** 30, U) != a0
        classes.append([c, a0, e])
    OUT["swaps"] = {
        "words_by_s": counts, "templates": {"%d,%d,s=%d" % k: v for k, v in sorted(expect.items())},
        "witnesses": wit,
        "least_minus_cofactor": {"23,83": least_minus[(23, 83)], "29,109": least_minus[(29, 109)]},
        "small_cofactor_scans_sign_p_q_amax_hits": scans,
        "triangle_rows": tri_out,
        "three_factor_obstruction_mod_32": obstruction,
        "templates_to_s_23_counts_by_s": template_counts,
        "template_classes_plus_a_mod_32_minus_a_mod_32": {k: sorted([list(r), n] for r, n in v.items())
                                                           for k, v in residues.items()},
        "classes_mod_32_avoiding_short_drops": allowed,
        "power_of_23_cofactor_minus": {"columns": ["c", "a mod 2^34", "least exponent e, period 2^31"],
                                       "rows": classes}}


# ------------------------------------------------------------------ other inventory rows
def check_other_rows():
    for x in range(5, 200000, 16):
        y, z = x, 3 * x - 2
        for _ in range(4):
            y, z = T(y, -1), T(z, -1)
        assert y == z and 16 * y == 27 * x - 23
    for x in range(11, 200000, 16):
        y, z = x, 3 * x + 2
        for _ in range(4):
            y, z = T(y, 1), T(z, 1)
        assert y == z and 16 * y == 27 * x + 23
    # gap-preserving line through 15p and 15q
    primes = sieve(40000)
    pset = set(primes)
    line = []
    for n in range(0, 600):
        p, q = 3 + 20 * n, 5 + 32 * n
        dp, dq = first_drop(15 * p, 1), first_drop(15 * q, 1)
        assert dp[3] == "10" and dq[3] == "11010" and 15 * p - dp[0] == 15 * q - dq[0] == 11 + 75 * n
        p, q = 17 + 20 * n, 27 + 32 * n
        dp, dq = first_drop(15 * p, -1), first_drop(15 * q, -1)
        assert dp[3] == "10" and dq[3] == "11010" and 15 * p - dp[0] == 15 * q - dq[0] == 64 + 75 * n
        if p in pset and q in pset and len(line) < 5:
            line.append([n, p, q, 64 + 75 * n])
    # cofactor 15: T^j(15p) = P(p)
    big = sieve(1400000)
    hits = {}
    for sign in (1, -1):
        found = []
        for p in big[2:9592]:                      # primes 5 <= p < 100000
            target = big[p - 1]
            y = 15 * p
            for j in range(1, 61):
                y = T(y, sign)
                if y == target:
                    found.append([p, target, j])
                    break
                if y == 1:
                    break
        hits["+" if sign == 1 else "-"] = found
    assert [23, 83, 10] in hits["+"]
    # the mirrored word 1011000101 from 15p needs p = 1001 mod 1024, so P(p) < 4p is impossible
    C = offset("1011000101")
    assert C == 1157 and (15 * 23 * 3645 + 15 * C) % 1024 == 0 and (-23) % 1024 == 1001
    # the single instances behind the square and the reset identity
    def iterate(x, c, n):
        for _ in range(n):
            x = T(x, c)
        return x
    assert iterate(23, 1, 5) == 20 and iterate(83, 1, 5) == 71 == big[20 - 1]
    assert iterate(23, -1, 5) == 55 and iterate(83, -1, 5) == 23 and big[55 - 1] == 257
    assert 3 ** 12 - 2 ** 19 == 23 * 311 and big[64 - 1] == 311
    assert first_drop(1245, 1)[0] == 1245 - 311 and first_drop(1245, -1)[0] == 700
    # merger family: x = 27 + 2^59 t, p = 3x + 2, y = 23 + 3^37 t and its negative
    for t in range(0, 4):
        x = 27 + 2 ** 59 * t
        assert iterate(3 * x + 2, 1, 59) == 23 + 3 ** 37 * t and iterate(x, 1, 4) == iterate(3 * x + 2, 1, 4)
    for t in range(1, 5):
        x = -27 + 2 ** 59 * t
        assert iterate(3 * x - 2, -1, 59) == 3 ** 37 * t - 23 and iterate(x, -1, 4) == iterate(3 * x - 2, -1, 4)
        assert 4 * (3 ** 37 * t - 23) > 3 * x - 2          # too small a ratio for a prime lookup
    # 15 p^32 and its mirror 113 p^32 (113 = -15 mod 128)
    power_rows = {}
    for sign, cof in ((1, 15), (-1, 15), (-1, 113)):
        d23, d83 = first_drop(cof * 23 ** 32, sign), first_drop(cof * 83 ** 32, sign)
        power_rows["%+d,%d" % (sign, cof)] = [d23[3], d83[3], d23[0] % 2, d83[0] % 2]
    assert power_rows == {"+1,15": ["1111000", "1111000", 0, 1], "-1,15": ["10", "10", 1, 1],
                          "-1,113": ["1111000", "1111000", 1, 0]}
    OUT["other_rows"] = {
        "five_steps_minus": {"T^5(23)": 55, "T^5(83)": 23, "P(55)": 257},
        "F_minus_1245": 700,
        "p_power_32_rows_sign_cofactor_to_words_and_landing_parities": power_rows,
        "merger_plus": "T^4(x)=T^4(3x+2)=(27x+23)/16 at x=11 mod 16",
        "merger_minus": "T^4(x)=T^4(3x-2)=(27x-23)/16 at x=5 mod 16",
        "gap_line_minus_first_prime_pairs_n_p_q_gap": line,
        "cofactor_15_hits_p_Pp_steps": hits}


# ------------------------------------------------------------------ 6. the 139 = P(2*17) curiosity
def check_curiosity():
    """Predeclared before any 3x+q cycle was examined.

    Population: primitive cycles (minimum coprime to q) of z -> (3z+q)/2^v on positive odd z,
    for odd q with 3 not dividing q and |q| <= 199, reached from starts z <= 20|q| + 2000.
    For a cycle with s odd steps, N halvings and minimum m put Delta = |2^N - 3^s|.
    H1: Delta = P(2m).   H2: m > 1, Delta is prime, Delta <= 3,000,000 and m divides pi(Delta).
    The instance (q, m, Delta) = (-1, 17, 139) satisfies both and is excluded from the trial count.
    The condition m > 1 in H2 was added after the first run, where m = 1 held vacuously four times.
    """
    primes = sieve(3000000)
    index = {p: i + 1 for i, p in enumerate(primes)}
    trials = evaluable = h1 = h2 = 0
    expected_h2 = Fraction(0)
    hit_list, cycles_seen = [], 0
    instance = False
    for aq in range(1, 200, 2):
        if aq % 3 == 0:
            continue
        for q in (aq, -aq):
            state = {}                       # value -> id of the start that first reached it
            minima = {}
            for z0 in range(1, 20 * aq + 2001, 2):
                if z0 in state:
                    continue
                path, y = [], z0
                while y > 0 and y not in state:
                    state[y] = z0
                    path.append(y)
                    w = 3 * y + q
                    if w <= 0:
                        y = 0
                        break
                    y = w >> ((w & -w).bit_length() - 1)
                if y > 0 and state[y] == z0:           # closed a new cycle inside this path
                    cyc = path[path.index(y):]
                    m = min(cyc)
                    s = len(cyc)
                    N = sum(((3 * v + q) & -(3 * v + q)).bit_length() - 1 for v in cyc)
                    minima[m] = (s, N)
            for m, (s, N) in sorted(minima.items()):
                if gcd(m, aq) != 1:
                    continue
                cycles_seen += 1
                delta = abs(2 ** N - 3 ** s)
                if (q, m, delta) == (-1, 17, 139):
                    instance = True
                    assert primes[2 * m - 1] == delta and index[delta] % m == 0
                    continue
                trials += 1
                is_h1 = 2 * m <= len(primes) and primes[2 * m - 1] == delta
                h1 += is_h1
                if delta in index and m > 1:           # m = 1 divides every index
                    evaluable += 1
                    expected_h2 += Fraction(1, m)
                    if index[delta] % m == 0:
                        h2 += 1
                        hit_list.append([q, m, s, N, delta, index[delta]])
                elif is_h1:
                    raise AssertionError
    assert instance
    OUT["curiosity_139"] = {
        "q_range": 199, "primitive_cycles_found": cycles_seen, "trials": trials,
        "H1_hits": h1, "trials_with_m_above_1_and_prime_delta_below_3e6": evaluable, "H2_hits": h2,
        "H2_expected_if_index_uniform_mod_m": float(expected_h2),
        "H2_hit_list_q_m_s_N_delta_index": hit_list}


def main():
    exe = build_helper()
    log("mirror lemma"); check_mirror_lemma()
    log("early drops"); check_early_drops()
    log("length 19"); check_length_19()
    log("cycles"); rows = check_cycles(exe)
    log("count theorem"); check_count_theorem(rows)
    log("debuts"); check_debuts(exe)
    log("swaps"); check_swaps(exe)
    log("other rows"); check_other_rows()
    log("curiosity"); check_curiosity()
    json.dump(OUT, sys.stdout, indent=1, sort_keys=True)
    print()


if __name__ == "__main__":
    main()
