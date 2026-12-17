#!/usr/bin/env python3
"""Checker for research/Index-derivative-census.md.

Notation.  P(n) is the n-th prime (P(1) = 2) and pi its inverse.  R(m) is the product of pi(q)
over the prime factors q of m with multiplicity (R(2) = 1, R(3) = 2).  For c = +1, -1 and n >= 2

    DT_c(n) = R(3 P(n) + c),   DT_c(1) = 1,   D2T_c(n) = R(R(3 P(P(n)) + c)).

What the checker does, in this order.

  1. Python reference (numpy, no helper): DT_c(n) for n <= 1 299 709 and D2T_c(n) for n <= 10^5 from a
     smallest-prime-factor table; a full census of the starts <= 10^5 (DT) and <= 10^4 (D2T); the
     finite parts of Theorems 1, 2, 3 and of Proposition 5 of the note; the numerical margins of the
     analytic parts.
  2. Small helper run (starts <= 10^6, prime bitmap only up to about 3.9 * 10^7, so that the on-demand
     sieve above the bitmap is used heavily).  Everything it prints is compared with the Python reference
     where the ranges overlap.
  3. Main helper run (starts <= 10^9 for DT, <= 10^8 for D2T, prime bitmap up to 7.2 * 10^10).  Its
     decades up to 10^6 are compared with the small run; the regression anchors of the task are asserted.
  4. The tables of the note are assembled and printed as one JSON object on stdout.

The helper experiments/index_derivative_census.cpp is compiled into a temporary directory with
    g++ -O2 -std=c++17
Nothing is written into the repository.  Progress and timings go to stderr; stdout is deterministic.

Usage:   python3 experiments/index_derivative_census.py > experiments/index_derivative_census_results.json
         python3 experiments/index_derivative_census.py --quick      (main run only to 10^7; about 20 seconds)
"""
import json
import math
import os
import resource
import shutil
import subprocess
import sys
import tempfile
import time

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
HELPER_SRC = os.path.join(HERE, "index_derivative_census.cpp")
QUICK = "--quick" in sys.argv[1:]

# ---------------------------------------------------------------------------------------------------
# Specification written before the data were computed.  Copied unchanged from the block written on
# 17 December 2026 after the census to 10^7 (both signs) and the timings of trial runs had been seen,
# and before any census output above 10^7 was inspected.
# ---------------------------------------------------------------------------------------------------
PREDECLARED = {
    "written": "after the census to 10^7 had been seen, before the output above 10^7 was inspected",
    "decade": "decade k is the set of starts n with 10^(k-1) < n <= 10^k",
    "S1_basin_shares": {
        "statistic": "share_k(C) = fraction of the starts of decade k whose orbit ends in the cycle C",
        "reported_for": "every cycle and every decade",
        "prediction": "for every cycle C with share_7(C) >= 0.01:  |share_9(C) - share_7(C)| <= 0.005",
    },
    "S2_entry_distribution": {
        "statistic": "E_k(e) = fraction of the starts of decade k whose entry is e, the entry being the first "
                     "orbit value <= 1000;  TV_k = (1/2) sum_e |E_k(e) - E_(k-1)(e)|",
        "reported_for": "k = 5 .. 9",
        "prediction": "TV_9 <= TV_8 <= TV_7  and  TV_9 <= 0.01",
    },
    "S3_longest_transient": {
        "statistic": "t_k = longest transient among the starts n <= 10^k;  line = least-squares line through "
                     "(k, t_k), k = 3 .. 7",
        "reported_for": "k = 1 .. 9",
        "prediction": "|t_k - line(k)| <= 4  for k = 8 and k = 9",
    },
    "S4_increases": {
        "statistic": "number of n in (10^7, 10^9] with DT_c(n) >= n and (3 P(n) + c)/2 composite",
        "prediction": "0 for both signs",
    },
    "S5_second_derivative": {
        "statistic": "increases of D2T_c by class: A (u prime, pi(u) prime), B (u prime, pi(u) = 3 * prime), "
                     "other, where u = (3 P(P(n)) + c)/2;  the classes were defined after the census to 10^7",
        "prediction": "no increase outside A and B and no fixed point for 10^7 < n <= 10^8;  "
                      "no cycle of D2T_c other than {1,2}, {5,6} (c = +1) and {1}, {4}, {12} (c = -1)",
    },
}

# A second block, written later.  When it was written the first full run had been inspected: the entry
# distribution, the in-degrees of the values <= 60 and the histograms of the in-degrees had been seen.  The
# in-degrees of the other values and the statistic itself had not been computed.
PREDECLARED_LATER = {
    "written": "after the first full run had been inspected, before this statistic was computed",
    "S6_entry_and_indegree": {
        "statistic": "Spearman rank correlation, over e = 1 .. 1000, between E_9(e) and the number of preimages w "
                     "of e with 1000 < w <= 10^9 (ties get average ranks)",
        "prediction": "at least 0.4 for both signs",
    },
}

# Everything that was changed or added after data had been looked at.
CHANGES_AFTER_DATA = [
    "The classes A and B of S5 were defined after the census of D2T to 10^7 (said in the block itself).",
    "The thresholds of S1, S2, S3 (0.005, 0.01, 4) were fixed in advance and were not adjusted; all five "
    "predictions held in the first full run and no statistic was replaced.",
    "After the first full run (10^9 and 10^8) the helper was extended to count all starts of class A and of "
    "class B, increasing or not, so that 'every start of class B increases' could be stated as a census.",
    "Theorem 3 (which starts of D2T increase) and Proposition 5 (where a further 2-cycle of DT could lie) were "
    "formulated after the census had been seen; their proofs do not use the census beyond the stated ranges.",
    "The summaries of the entry distribution (the fifteen commonest entries, the masses of the ten and of the "
    "hundred commonest) and the ratio TV_k / TV_(k-1) were chosen after the data had been seen; they are descriptive.",
    "The list of values without a preimage was extended from the first 40 to all values <= 1000 and the least "
    "preimage of every value <= 1000 was added; statistic S6 was added in a second block (see there).",
    "The count of distinct entries now counts only the numbers <= 1000; in the first full run it also counted a "
    "cycle that lies above 1000 as one entry.",
    "The test of the bounds (B1), (B2) was changed after reading the code, not after data: the lower bound is now "
    "tested just below every prime (its worst point on the real line), and the block-wise bounds use the "
    "logarithm at the correct end of each block.  No conclusion changed.",
    "The first full run used an earlier version of the helper; every number that both versions print is "
    "identical in the recorded output.",
]

SMALL = 1000            # the entry threshold of the task
NPY = 1299709           # = P(10^5): DT is tabulated in Python for n <= NPY
NPY_STAT = 10 ** 6      # Python statistics of DT for n <= 10^6
NPY_CENSUS = 10 ** 5    # Python census of DT for the starts <= 10^5
NPY_D2 = 10 ** 5        # D2T is tabulated in Python for n <= 10^5
NPY_D2_CENSUS = 10 ** 4
PY_LIMIT = 31000000     # table of smallest prime factors

SMALL_RUN = dict(N=10 ** 6, NS=10 ** 6, N2=10 ** 5, X1=32 * 10 ** 6, VIN=10 ** 6, DUMP=10 ** 6, DUMP2=10 ** 5,
                 T2PI=10 ** 9)
if QUICK:
    MAIN_RUN = dict(N=10 ** 7, NS=10 ** 7, N2=10 ** 6, X1=5 * 10 ** 8, VIN=10 ** 6, DUMP=10 ** 6, DUMP2=10 ** 5,
                    T2PI=10 ** 10)
else:
    MAIN_RUN = dict(N=10 ** 9, NS=10 ** 9, N2=10 ** 8, X1=72 * 10 ** 9, VIN=10 ** 7, DUMP=10 ** 6, DUMP2=10 ** 5,
                    T2PI=10 ** 11)

KNOWN_PI = {10 ** 3: 168, 10 ** 6: 78498, 10 ** 9: 50847534, 10 ** 10: 455052511, 10 ** 11: 4118054813}

KAPPA = 1.0 + math.log(1.5)
CPRIME = 16.0 * math.log(49.0) / 49.0      # the constant of Lemma U
B0 = 60184                                 # (B2) holds from here
A0 = 5393                                  # (B1) holds from here

N_CHECKS = 0


def check(cond, what):
    global N_CHECKS
    N_CHECKS += 1
    if not cond:
        raise AssertionError("CHECK FAILED: " + what)


def log(msg):
    sys.stderr.write("[checker %7.1fs] %s\n" % (time.time() - T_START, msg))
    sys.stderr.flush()


def rnd(x, d=6):
    return round(float(x), d)


def fmt(obj, indent=0, depth=0):
    """JSON with one line per entry down to the third level and compact lines below it."""
    pad = " " * indent
    if isinstance(obj, dict) and obj and depth < 3 and any(isinstance(v, (dict, list)) for v in obj.values()):
        items = [pad + " " + json.dumps(k) + ": " + fmt(v, indent + 1, depth + 1) for k, v in obj.items()]
        return "{\n" + ",\n".join(items) + "\n" + pad + "}"
    if isinstance(obj, list) and obj and depth < 3 and all(isinstance(v, (dict, str)) for v in obj):
        items = [pad + " " + fmt(v, indent + 1, depth + 1) for v in obj]
        return "[\n" + ",\n".join(items) + "\n" + pad + "]"
    return json.dumps(obj)


def spearman(x, y):
    """Spearman rank correlation with average ranks for ties."""
    def ranks(a):
        a = np.asarray(a, dtype=np.float64)
        order = np.argsort(a, kind="mergesort")
        sa = a[order]
        r = np.empty(len(a))
        i = 0
        while i < len(a):
            j = i
            while j + 1 < len(a) and sa[j + 1] == sa[i]:
                j += 1
            r[order[i:j + 1]] = 0.5 * (i + j) + 1.0
            i = j + 1
        return r
    rx = ranks(x)
    ry = ranks(y)
    rx -= rx.mean()
    ry -= ry.mean()
    return float((rx * ry).sum() / math.sqrt((rx * rx).sum() * (ry * ry).sum()))


def decade_of(n):
    k = 0
    top = 1
    while n > top:
        k += 1
        top *= 10
    return k


# ---------------------------------------------------------------------------------------------------
# 1. Python reference
# ---------------------------------------------------------------------------------------------------
def build_tables(limit):
    """Smallest prime factor, prime indicator, pi and R for every m <= limit."""
    spf = np.arange(limit + 1, dtype=np.uint32)
    root = int(math.isqrt(limit))
    small = [p for p in range(2, root + 1) if all(p % q for q in range(2, int(math.isqrt(p)) + 1))]
    for p in reversed(small):          # the smallest prime factor is written last
        spf[p * p::p] = p
    isp = spf == np.arange(limit + 1, dtype=np.uint32)
    isp[:2] = False
    pi = np.cumsum(isp, dtype=np.int32)
    primes = np.nonzero(isp)[0].astype(np.int64)
    R = np.ones(limit + 1, dtype=np.int32)
    a = 2
    while a <= limit:                  # R(m) = pi(q) R(m/q), q the smallest prime factor; m/q < a
        b = min(2 * a, limit + 1)
        q = spf[a:b].astype(np.int64)
        R[a:b] = pi[q] * R[np.arange(a, b, dtype=np.int64) // q]
        a = b
    return spf, isp, pi, primes, R


def largest_prime_factor(spf, m):
    b = 1
    while m > 1:
        b = int(spf[m])
        m //= b
    return b


def fnv(values, start=1469598103934665603):
    h = start
    mask = (1 << 64) - 1
    for v in values:
        h = ((h ^ v) * 1099511628211) & mask
    return "%016x" % h


def py_census(f, nstarts, is_dt):
    """Follow every start n <= nstarts of the map f (a list, f[n] defined on the range visited)."""
    L = len(f) - 1
    ndec = decade_of(nstarts) + 1
    cyc_min = [0] * (nstarts + 1)
    trans = [0] * (nstarts + 1)
    entry = [None] * (nstarts + 1)
    member = {}
    cycles = {}
    ent = [dict() for _ in range(ndec)]
    hist = [dict() for _ in range(ndec)]
    maxtr = [dict() for _ in range(ndec)]
    maxval = [[0, 0] for _ in range(ndec)]
    ratio = [[0, 0] for _ in range(ndec)]
    top_seen = 0
    for n in range(1, nstarts + 1):
        k = decade_of(n)
        path = [n]
        pos = {n: 0}
        x = n
        closed = None
        w = None
        while True:
            if x > L:
                raise AssertionError("Python reference: orbit leaves the table")
            y = f[x]
            if y < n:
                w = y
                break
            if y in pos:
                closed = pos[y]
                break
            pos[y] = len(path)
            path.append(y)
            x = y
        exc_max = max(path)
        top_seen = max(top_seen, exc_max)
        if closed is not None:
            mem = path[closed:]
            mn = min(mem)
            if mn not in cycles:
                i = mem.index(mn)
                cycles[mn] = {"min": mn, "members": mem[i:] + mem[:i], "found_from": n}
                for v in mem:
                    member[v] = mn
            cyc_min[n] = mn
            trans[n] = 0 if n in member else closed
            entry[n] = n if n <= SMALL else ("cycle", mn)
        else:
            cyc_min[n] = cyc_min[w]
            trans[n] = 0 if n in member else len(path) + trans[w]
            entry[n] = n if n <= SMALL else (w if w <= SMALL else entry[w])
        ent[k][entry[n]] = ent[k].get(entry[n], 0) + 1
        hist[k][trans[n]] = hist[k].get(trans[n], 0) + 1
        mt = maxtr[k].get(cyc_min[n])
        if mt is None or trans[n] > mt[0]:
            maxtr[k][cyc_min[n]] = [trans[n], n]
        if w is None or len(path) > 1:           # f(n) >= n
            if is_dt and n == 1:
                continue
            if exc_max > maxval[k][0]:
                maxval[k] = [exc_max, n]
            if (not is_dt) or exc_max > n:
                if ratio[k][1] == 0 or exc_max * ratio[k][1] > ratio[k][0] * n:
                    ratio[k] = [exc_max, n]
    return {"cycles": cycles, "cyc_min": cyc_min, "trans": trans, "entry": ent, "hist": hist, "maxtr": maxtr,
            "maxval": maxval, "ratio": ratio, "top_seen": top_seen}


def bisect_root(fun, lo, hi, it=200):
    """Root of an increasing function with fun(lo) < 0 < fun(hi)."""
    for _ in range(it):
        mid = 0.5 * (lo + hi)
        if fun(mid) < 0:
            lo = mid
        else:
            hi = mid
    return hi


def r_small(S):
    """R(S)/S and R(S) for a small integer S, by trial division."""
    primes = []
    m = S
    q = 2
    while q * q <= m:
        while m % q == 0:
            primes.append(q)
            m //= q
        q += 1
    if m > 1:
        primes.append(m)
    idx = {}
    cnt = 0
    for x in range(2, max(primes + [2]) + 1):
        if all(x % y for y in range(2, int(math.isqrt(x)) + 1)):
            cnt += 1
            idx[x] = cnt
    r = 1
    for q in primes:
        r *= idx[q]
    return r


def analytic_margins():
    """The numerical side of the analytic parts of Theorems 1, 2, 3 and of Proposition 5."""
    out = {}
    y0 = math.log(B0)

    # ---- Theorem 1, case 1: largest prime factor b >= 60184, s = u / b, y = ln b ----
    def g(s, rs, y):      # (1 - 1/(2 s b)) (y - 1.1) - 1.5 r(s) (ln s + y - kappa); must be >= 0
        return (1.0 - 1.0 / (2.0 * s * math.exp(y))) * (y - 1.1) - 1.5 * rs * (math.log(s) + y - KAPPA)

    m2 = g(2, 0.5, y0)
    m4 = g(4, 0.25, y0)
    m7 = g(7, 4.0 / 7.0, y0)
    check(m2 > 0 and m4 > 0 and m7 > 0, "Theorem 1 case 1, s = 2, 4, 7 at b = 60184")
    # each g(s, r, .) increases with y when 1.5 r < 1, so the sign at y0 settles all b >= 60184
    y5 = bisect_root(lambda y: g(5, 0.6, y), y0, 40.0)
    check(g(5, 0.6, y0) < 0 < g(5, 0.6, y5 + 1e-9), "Theorem 1 case 1, s = 5 threshold")
    b5 = math.exp(y5)

    def g8(y):            # s >= 8: r(s) <= 6/13 and r(s) ln s <= C'
        return (1.0 - 1.0 / (16.0 * math.exp(y))) * (y - 1.1) - 1.5 * CPRIME - (9.0 / 13.0) * (y - KAPPA)

    check(g8(y0) > 0, "Theorem 1 case 1, s >= 8 at b = 60184")
    out["case1"] = {"margin_s2_at_60184": rnd(m2), "margin_s4_at_60184": rnd(m4), "margin_s7_at_60184": rnd(m7),
                    "margin_s_ge_8_at_60184": rnd(g8(y0)), "s5_needs_ln_b_at_least": rnd(y5),
                    "s5_needs_b_at_least": int(math.ceil(b5)), "s5_needs_u_at_least": int(math.ceil(5 * b5))}
    out["_b5"] = b5
    return out


def theorem1_smooth_threshold(alpha):
    """Least U2 such that u^(1-alpha) < p'/(ln p' - 1), p' = (2u-1)/3, for every real u >= U2."""
    def G(lu):
        u = math.exp(lu)
        pp = (2.0 * u - 1.0) / 3.0
        return math.log(pp) - math.log(math.log(pp) - 1.0) - (1.0 - alpha) * lu

    # G increases as soon as ln p' > 1 + 1/alpha
    lu = bisect_root(G, 9.0, 40.0)
    check(G(9.0) < 0 < G(40.0) and math.log((2 * math.exp(9.0) - 1) / 3) > 1 + 1 / alpha, "Theorem 1 case 2 threshold")
    return math.exp(lu)


def python_reference():
    out = {}
    log("Python reference: tables up to %d" % PY_LIMIT)
    spf, isp, pi, primes, R = build_tables(PY_LIMIT)
    check(int(pi[10 ** 3]) == KNOWN_PI[10 ** 3] and int(pi[10 ** 6]) == KNOWN_PI[10 ** 6], "pi(10^3), pi(10^6) in Python")
    check(int(primes[10 ** 5 - 1]) == NPY and int(primes[10 ** 6 - 1]) == 15485863, "P(10^5), P(10^6) in Python")
    check(len(primes) >= NPY and 3 * int(primes[NPY - 1]) + 1 <= 2 * PY_LIMIT, "Python table covers n <= NPY")
    out["table_limit"] = PY_LIMIT
    out["pi_table_limit"] = int(pi[PY_LIMIT])

    # ---- DT and D2T ----
    P = primes[:NPY]
    dt = {}
    d2 = {}
    uarr = {}
    for c in (1, -1):
        u = (3 * P[1:] + c) // 2                       # n = 2 .. NPY
        v = np.empty(NPY + 1, dtype=np.int64)
        v[0] = 0
        v[1] = 1
        v[2:] = R[u]
        dt[c] = v
        ua = np.zeros(NPY + 1, dtype=np.int64)
        ua[2:] = u
        uarr[c] = ua
        k = P[:NPY_D2]                                 # P(m), m = 1 .. 10^5
        w = np.empty(NPY_D2 + 1, dtype=np.int64)
        w[0] = 0
        w[1:] = R[v[k]]
        d2[c] = w
    out["first12"] = {"DT+": [int(x) for x in dt[1][1:13]], "DT-": [int(x) for x in dt[-1][1:13]],
                      "D2T+": [int(x) for x in d2[1][1:13]], "D2T-": [int(x) for x in d2[-1][1:13]]}
    check(out["first12"]["DT+"] == [1, 3, 1, 5, 7, 3, 6, 10, 12, 5, 15, 4], "anchor: first twelve DT+")
    check(out["first12"]["DT-"] == [1, 1, 4, 3, 1, 8, 9, 4, 7, 14, 9, 15], "anchor: first twelve DT-")
    check(out["first12"]["D2T+"] == [2, 1, 4, 2, 6, 5, 2, 6, 8, 6, 14, 7], "anchor: first twelve D2T+")
    check(out["first12"]["D2T-"] == [1, 1, 1, 4, 4, 4, 3, 4, 5, 8, 2, 12], "anchor: first twelve D2T-")

    ref = {"dt": {}, "d2": {}}
    for c in (1, -1):
        name = "+1" if c == 1 else "-1"
        v = dt[c]
        ua = uarr[c]
        n = np.arange(NPY + 1, dtype=np.int64)
        r = {}
        r["hash"] = fnv(int(x) for x in v[2:NPY_STAT + 1])
        # statistics by decade, n <= 10^6
        bydec = []
        uprime = isp[ua]
        uprime[:2] = False
        for k in range(0, 7):
            lo = 1 if k == 0 else 10 ** (k - 1) + 1
            hi = 10 ** k
            sl = slice(lo, hi + 1)
            vv = v[sl]
            nn = n[sl]
            up = uprime[sl]
            inc = vv > nn
            bydec.append({"starts": int(hi - lo + 1), "inc": int(inc.sum()), "inU": int((inc & up).sum()),
                          "inc_not_U": int((inc & ~up).sum()), "fixed": int((vv == nn).sum()),
                          "ge_3n_over_2": int((2 * vv >= 3 * nn).sum()),
                          "sumlog": float(np.log(vv / nn).sum())})
        r["by_decade"] = bydec
        check(int((uprime[2:] & (v[2:] <= n[2:])).sum()) == 0, "u prime implies DT > n (n <= NPY)")
        # increases with u composite, over the whole Python range
        nonU = np.nonzero((v > n) & ~uprime & (n >= 2))[0]
        shapes = {}
        for a in nonU:
            uu = int(ua[a])
            s = uu // largest_prime_factor(spf, uu)
            cnt, _ = shapes.get(s, (0, 0))
            shapes[s] = (cnt + 1, int(a))
        r["nonU"] = {"count": int(len(nonU)), "largest_n": int(nonU[-1]),
                     "shapes": [[s, shapes[s][0], shapes[s][1]] for s in sorted(shapes)]}
        r["nonU_list_hash"] = fnv(int(a) for a in nonU)
        r["fixed_points"] = [int(a) for a in np.nonzero((v == n) & (n >= 2))[0]]
        r["ge32"] = [int(a) for a in np.nonzero((2 * v >= 3 * n) & (n >= 2))[0]]
        big = np.nonzero(n >= 3)[0]
        ratio = v[big] / n[big]
        j = int(np.argmax(ratio))
        r["max_ratio_n_ge_3_to_NPY"] = [int(v[big][j]), int(big[j])]
        r["preimages_of_1"] = [int(a) for a in np.nonzero(v == 1)[0] if a >= 1]
        r["preimages_of_2"] = [int(a) for a in np.nonzero(v == 2)[0]]
        r["preimages_of_3"] = [int(a) for a in np.nonzero(v == 3)[0]]
        # in-degree among n <= 10^6
        vv = v[1:NPY_STAT + 1]
        indeg = np.bincount(vv[vv <= NPY_STAT], minlength=NPY_STAT + 1)
        va = v[SMALL + 1:NPY_STAT + 1]
        above = np.bincount(va[va <= SMALL], minlength=SMALL + 1)
        least = [0] * (SMALL + 1)
        for a in np.nonzero(vv <= SMALL)[0][::-1]:
            least[int(vv[a])] = int(a) + 1
        ind = {"first": [int(x) for x in indeg[1:SMALL + 1]], "first_from_above": [int(x) for x in above[1:SMALL + 1]],
               "least_preimage": least[1:],
               "by_range": [], "no_preimage": [int(x) for x in np.nonzero(indeg[1:SMALL + 1] == 0)[0] + 1]}
        top = 100
        while top <= NPY_STAT:
            h = np.bincount(np.minimum(indeg[1:top + 1], 7), minlength=8)
            ind["by_range"].append({"top": top, "hist": [int(x) for x in h], "max": int(indeg[1:top + 1].max()),
                                    "argmax": int(np.argmax(indeg[1:top + 1])) + 1})
            top *= 10
        r["indegree"] = ind
        # census of the starts <= 10^5
        log("Python reference: census of DT%s to %d" % (name, NPY_CENSUS))
        cen = py_census([int(x) for x in v], NPY_CENSUS, True)
        check(cen["top_seen"] <= NPY, "Python census stays inside the table")
        r["census"] = cen
        ref["dt"][name] = r

        # ---- D2T ----
        w = d2[c]
        m = np.arange(NPY_D2 + 1, dtype=np.int64)
        r2 = {"hash": fnv(int(x) for x in w[1:])}
        k = np.zeros(NPY_D2 + 1, dtype=np.int64)
        k[1:] = P[:NPY_D2]
        dk = v[k]                                      # DT(P(m))
        up = uprime[k]
        up[0] = False
        if True:
            # P(1) = 2 is outside the table of u; D2T(1) is handled as the helper does: 3 P(P(1)) + c = 9 + c
            pass
        sd = np.zeros(NPY_D2 + 1, dtype=np.int64)
        for a in range(1, NPY_D2 + 1):
            if up[a] or w[a] > a:
                d = int(dk[a])
                sd[a] = d // largest_prime_factor(spf, d) if d > 1 else 1
        bydec2 = []
        shapes2 = {}
        notA = []
        notB = []
        for a in range(1, NPY_D2 + 1):
            if up[a] and sd[a] == 1 and w[a] <= a:
                notA.append(a)
            if up[a] and sd[a] == 3 and w[a] <= a:
                notB.append(a)
            if w[a] > a:
                uu = int(ua[k[a]])
                su = 1 if up[a] else uu // largest_prime_factor(spf, uu)
                cnt, _ = shapes2.get((su, int(sd[a])), (0, 0))
                shapes2[(su, int(sd[a]))] = (cnt + 1, a)
        for kk in range(0, 6):
            lo = 1 if kk == 0 else 10 ** (kk - 1) + 1
            hi = 10 ** kk
            sl = slice(lo, hi + 1)
            inc = w[sl] > m[sl]
            A = up[sl] & (sd[sl] == 1)
            B = up[sl] & (sd[sl] == 3)
            bydec2.append({"starts": int(hi - lo + 1), "inc": int(inc.sum()), "inc_A": int((inc & A).sum()),
                           "inc_B": int((inc & B).sum()), "class_A": int(A.sum()), "class_B": int(B.sum()),
                           "fixed": int((w[sl] == m[sl]).sum()), "sumlog": float(np.log(w[sl] / m[sl]).sum())})
        r2["by_decade"] = bydec2
        r2["shapes"] = [[s[0], s[1], shapes2[s][0], shapes2[s][1]] for s in sorted(shapes2)]
        r2["not_A"] = notA
        r2["not_B"] = notB
        r2["fixed_points"] = [int(a) for a in np.nonzero((w == m) & (m >= 1))[0]]
        r2["other_increases"] = []
        for a in range(1, NPY_D2 + 1):
            if w[a] > a and not (up[a] and sd[a] in (1, 3)):
                uu = int(ua[k[a]])
                r2["other_increases"].append([a, int(w[a]), 1 if up[a] else uu // largest_prime_factor(spf, uu), int(sd[a])])
        log("Python reference: census of D2T%s to %d" % (name, NPY_D2_CENSUS))
        cen2 = py_census([int(x) for x in w], NPY_D2_CENSUS, False)
        check(cen2["top_seen"] <= NPY_D2, "Python census of D2T stays inside the table")
        r2["census"] = cen2
        ref["d2"][name] = r2

    # n = 1 of D2T: the stream of the helper starts at P(P(1)) = 3, u = (9 + c)/2
    # (the Python table above took DT(P(1)) = DT(2) from the same formula, so nothing special is needed)

    # ---- finite parts of the theorems ----
    f1 = {}
    log("Python reference: Lemma U, Theorem 1")
    # constants over the primes q < 60184, q != 3
    q = primes[primes < B0]
    q = q[q != 3]
    kq = pi[q].astype(np.float64)
    al = np.log(q / kq) / np.log(q)
    cm = kq * np.log(q) / q
    alpha = float(al.min())
    f1["alpha"] = rnd(alpha, 12)
    f1["alpha_at"] = int(q[int(np.argmin(al))])
    f1["cmax"] = rnd(float(cm.max()), 12)
    f1["cmax_at"] = int(q[int(np.argmax(cm))])
    check(f1["cmax"] < CPRIME, "pi(q) ln q / q < C' for the primes q < 60184, q != 3")
    # Lemma U: R(v) ln v <= C' v, equality only at 49 (all v here; v = 3 k is allowed in Lemma U')
    best = (0.0, 0)
    second = 0.0
    step = 4000000
    for a in range(2, PY_LIMIT + 1, step):
        b = min(a + step, PY_LIMIT + 1)
        vv = np.arange(a, b, dtype=np.float64)
        h = R[a:b] * np.log(vv) / vv
        if a == 2:
            h49 = float(h[49 - 2])
            h[49 - 2] = 0.0
        j = int(np.argmax(h))
        second = max(second, float(h[j]))
    check(abs(h49 - CPRIME) < 1e-12 and second < CPRIME - 1e-3, "Lemma U' up to the table limit")
    f1["lemma_U"] = {"C_prime": rnd(CPRIME, 9), "attained_at": 49, "checked_up_to": PY_LIMIT,
                     "largest_other_value": rnd(second, 9)}
    # strong form: composite u coprime to 3 with R(u) >= pi((2u-1)/3)
    uu = np.arange(PY_LIMIT + 1, dtype=np.int64)
    comp = (~isp) & (uu % 3 != 0) & (uu >= 4)
    exc = np.nonzero(comp & (R >= pi[(2 * uu - 1) // 3]))[0]
    f1["strong_form"] = {"statement": "u composite, 3 does not divide u, R(u) >= pi((2u-1)/3)",
                         "count": int(len(exc)), "largest_u": int(exc[-1]), "checked_up_to": PY_LIMIT}
    am = analytic_margins()
    b5 = am.pop("_b5")
    U2 = theorem1_smooth_threshold(alpha)
    UA = int(math.ceil(max(5 * b5, U2)))
    f1["analytic"] = am
    f1["analytic"]["case2_needs_u_at_least"] = int(math.ceil(U2))
    f1["analytic"]["threshold_U_A"] = UA
    check(int(exc[-1]) < UA <= PY_LIMIT, "the Python table reaches the analytic threshold of Theorem 1")
    nA = int(pi[(2 * UA + 1) // 3])
    f1["analytic"]["n_covered_analytically_from"] = nA + 1
    check(nA < NPY, "the DT table covers every n below the analytic threshold")
    for c in (1, -1):
        name = "+1" if c == 1 else "-1"
        r = ref["dt"][name]
        f1["E" + name] = {"count": r["nonU"]["count"], "largest": r["nonU"]["largest_n"],
                          "fixed_points_n_ge_2": r["fixed_points"], "shapes": r["nonU"]["shapes"]}
    check(ref["dt"]["+1"]["nonU"]["count"] == 1731 and ref["dt"]["+1"]["nonU"]["largest_n"] == 43451, "anchor: E+ in Python")
    check(ref["dt"]["-1"]["nonU"]["count"] == 1737 and ref["dt"]["-1"]["nonU"]["largest_n"] == 43424, "anchor: E- in Python")
    check(ref["dt"]["+1"]["fixed_points"] == [210] and ref["dt"]["-1"]["fixed_points"] == [270, 41643], "fixed points in Python")
    out["theorem1"] = f1

    # ---- Theorem 2 ----
    t2 = {}
    for c in (1, -1):
        name = "+1" if c == 1 else "-1"
        r = ref["dt"][name]
        t2["n_with_2DT_ge_3n" + name] = r["ge32"]
        t2["largest_ratio_3_le_n_le_NPY" + name] = r["max_ratio_n_ge_3_to_NPY"]
    check(t2["n_with_2DT_ge_3n+1"] == [2] and t2["n_with_2DT_ge_3n-1"] == [], "Theorem 2, finite part")
    p0 = 40123   # for prime u >= 60184 one has p >= 40123
    t2["prime_u_margin_at_p_40123"] = rnd(math.log(1.5) + 1.0 - 1.1 - (math.log(p0) - 1.0) / (3.0 * p0))
    check(t2["prime_u_margin_at_p_40123"] > 0 and (3 * p0 - 1) // 2 >= B0, "Theorem 2, analytic part")
    t2["pi_40123"] = int(pi[p0])
    out["theorem2"] = t2

    # ---- Proposition 3 (small values) ----
    out["small_values"] = {
        "preimages_of_1_up_to_NPY": {"+1": ref["dt"]["+1"]["preimages_of_1"], "-1": ref["dt"]["-1"]["preimages_of_1"]},
        "preimages_of_2_up_to_NPY": {"+1": ref["dt"]["+1"]["preimages_of_2"], "-1": ref["dt"]["-1"]["preimages_of_2"]},
        "preimages_of_3_up_to_NPY": {"+1": ref["dt"]["+1"]["preimages_of_3"], "-1": ref["dt"]["-1"]["preimages_of_3"]},
    }
    check(ref["dt"]["+1"]["preimages_of_1"] == [1, 3], "DT+ = 1 only at 1 and 3")
    wag = [(2 ** j + 1) // 3 for j in (3, 5, 7, 11, 13, 17, 19, 23)]
    check(ref["dt"]["-1"]["preimages_of_1"] == [1] + [int(pi[x]) for x in wag] and all(bool(isp[x]) for x in wag),
          "DT- = 1 exactly at 1 and at the indices of the primes (2^j + 1)/3")
    check(ref["dt"]["+1"]["preimages_of_2"] == [] and ref["dt"]["-1"]["preimages_of_2"] == [], "DT never equals 2")

    # ---- R(d) <= pi(d) for d >= 2 except d = 35, 49 (not needed for the proofs; reported) ----
    dd = np.arange(PY_LIMIT + 1, dtype=np.int64)
    bad = np.nonzero((R > pi) & (dd >= 2))[0]
    out["R_above_pi"] = {"d_with_R_gt_pi": [int(x) for x in bad], "checked_up_to": PY_LIMIT}
    check([int(x) for x in bad] == [35, 49], "R(d) <= pi(d) except 35 and 49")

    # ---- Lemma 0: (D) of Index ladders implies (B1), (B2) at the primes P(k), k >= 688383 ----
    k0 = 688383
    l = math.log(k0)
    l2 = math.log(l)
    # (B2): q/k - ln q + 1.1 >= 0.1 - 1.1/l - (l2 - 2.1)/l^2; the last term is at most 0.5 e^(-5.2) for every l
    mB2 = 0.1 - 1.1 / l - 0.5 * math.exp(-5.2)
    check(all((math.log(x) - 2.1) / x ** 2 <= 0.5 * math.exp(-5.2) + 1e-15 for x in (l, 13.45, math.exp(2.6), 14.0, 20.0, 100.0)),
          "Lemma 0: the maximum of (ln l - 2.1)/l^2")
    # (B1): ln q - 1 - q/k >= (1/l) (1 - ((l2 - 1)^2 + 3) / (2 l)), positive for every l >= 2
    mB1 = (1.0 / l) * (1.0 - ((l2 - 1.0) ** 2 + 3.0) / (2.0 * l))
    check(mB2 > 0 and mB1 > 0 and l2 > 1.0, "Lemma 0 at k = 688383")
    out["lemma0"] = {"from_index": k0, "from_prime": int(primes[k0 - 1]), "B2_margin_at_least": rnd(mB2),
                     "B1_margin_at_least": rnd(mB1)}
    # the thresholds 60184 and 5393 on the real line, directly from the Python table
    check(int(pi[B0]) * (math.log(B0) - 1.1) <= B0 and int(pi[B0 - 1]) * (math.log(B0 - 1) - 1.1) > B0 - 1,
          "(B2) holds at x = 60184 and fails at x = 60183")
    check(bool(isp[A0]) and int(pi[A0]) * (math.log(A0) - 1.0) >= A0 and (int(pi[A0]) - 1) * (math.log(A0) - 1.0) < A0,
          "(B1) holds at x = 5393 and fails just below 5393")
    out["lemma0"]["pi_60184"] = int(pi[B0])
    out["lemma0"]["pi_5393"] = int(pi[A0])
    # ---- Theorem 3, numerical side ----
    out["theorem3"] = theorem3_margins()
    # ---- Proposition 5, numerical side ----
    out["proposition5"] = proposition5(alpha)
    del spf, isp, pi, primes, R
    return out, ref


def theorem3_margins():
    """Inequalities used for n > 10^8, i.e. L = ln P(n) >= ln 2038074743."""
    out = {}
    m0 = 2038074743            # P(10^8); compared with the helper table below
    L0 = math.log(m0)
    out["L0"] = rnd(L0)
    theta = math.log(4.0) / math.log(7.0)
    out["theta"] = rnd(theta)
    check(all(math.log(i + 1) / math.log(q) <= theta + 1e-15 for i, q in enumerate([2, 3, 5, 7, 11, 13, 17, 19])),
          "pi(q) <= q^theta for q <= 19")
    # (a) u prime, k = pi(u) = S b, S <= 20, S not in {1, 3}:  1.5 r(S) (L - 1) < L + ln 1.5 - 1.1 - ln S
    need_a = {}
    need_c = {}
    for S in range(2, 21):
        rs = r_small(S) / S
        if S != 3:
            a = 1.0 - 1.5 * rs
            check(a > 0, "Theorem 3 (a): 1.5 r(S) < 1 for S = %d" % S)
            need_a[S] = (math.log(S) - math.log(1.5) + 1.1 - 1.5 * rs) / a
        # (c) u composite, d = S' b' < m:  r(S') (L - 1) < L - 1.1 - ln S'
        need_c[S] = (math.log(S) + 1.1 - rs) / (1.0 - rs)
    out["a_needs_L_above"] = {str(S): rnd(x, 3) for S, x in need_a.items()}
    out["c_needs_L_above"] = {str(S): rnd(x, 3) for S, x in need_c.items()}
    check(max(need_a.values()) < L0 and max(need_c.values()) < L0, "Theorem 3 (a), (c) at L0")
    # (b) S >= 21 and b >= 23:  C'^2 * 1.5 (L - 1) < ln 21 (L - ln 21)   and the same with ln 23
    l21 = math.log(21.0)
    l23 = math.log(23.0)
    mb = min(l21 * (L0 - l21), l23 * (L0 - l23)) - 1.5 * CPRIME ** 2 * (L0 - 1.0)
    check(mb > 0 and l21 > 1.5 * CPRIME ** 2 and l23 > 1.5 * CPRIME ** 2, "Theorem 3 (b) at L0 and beyond")
    out["b_margin_at_L0"] = rnd(mb)
    # (d) u composite, d = S' b' with S' >= 21, b' >= 23
    md1 = l21 * (L0 - 3.0 - l21) - CPRIME ** 2 * (L0 - 1.0)      # d >= m / e^3
    md2 = (L0 - 3.0) - CPRIME * math.exp(-3.0) * (L0 - 1.0)      # d <  m / e^3
    check(md1 > 0 and md2 > 0 and l21 > CPRIME ** 2, "Theorem 3 (d) at L0 and beyond")
    out["d_margins_at_L0"] = [rnd(md1), rnd(md2)]
    # (e) 19-smooth:  (1.5 m)^theta < m / (L - 1)
    me = L0 - math.log(L0 - 1.0) - theta * (L0 + math.log(1.5))
    check(me > 0, "Theorem 3 (e) at L0")
    out["e_margin_at_L0"] = rnd(me)
    # class B:  0.593147 > eps (L - 1.1),  eps <= 0.505465 / (ln p - 0.594535) + 1/(3p),  ln p > L
    c1 = 1.1 + math.log(1.5) - 1.0
    eps = c1 / (L0 - (1.0 - math.log(1.5))) + 1.0 / (3.0 * m0)
    mB = (math.log(2.0) + 1.0 - 1.1) - eps * (L0 - 1.1)
    check(mB > 0, "Theorem 3, class B")
    out["class_B_margin_at_L0"] = rnd(mB)
    return out


def proposition5(alpha):
    """Windows for a 2-cycle {a < b} of DT_c with a > 10^9.  L = ln P(a) >= ln 22801763489."""
    out = {}
    p0 = 22801763489           # P(10^9); compared with the helper table below
    L0 = math.log(p0)
    out["L0"] = rnd(L0)
    eta = 5.0 / (9.0 * p0)
    # smooth case: (2.25 p + 1.25)^(1-alpha) < p / (ln p - 1)
    ms = L0 - math.log(L0 - 1.0) - (1.0 - alpha) * math.log(2.25 * p0 + 1.25)
    check(ms > 0, "Proposition 5, smooth case")
    out["smooth_margin_at_L0"] = rnd(ms)
    # S >= 25 is impossible.  With x = ln S, (I) and Lemma U give  f(x, L) <= 0  where
    #     f(x, L) = x (L + lam - 1.1 - 2 eta - x) - 2.25 C' (1 + eta) (L - 1),   lam = ln 2.25.
    # f is concave in x, so it is enough that f > 0 at x = ln 25 and at the largest possible x,
    # x2 = L + lam + eta - ln 60184; both values increase with L.
    lam = math.log(2.25)

    def f(x, L):
        return x * (L + lam - 1.1 - 2 * eta - x) - 2.25 * CPRIME * (1 + eta) * (L - 1.0)

    x1 = math.log(25.0)
    check(f(x1, L0) > 0 and x1 > 2.25 * CPRIME * (1 + eta), "Proposition 5: S >= 25 excluded at L0 and beyond (small end)")
    y0 = math.log(B0)
    check(f(L0 + lam + eta - y0, L0) > 0 and y0 - 1.1 - 3 * eta > 2.25 * CPRIME * (1 + eta),
          "Proposition 5: S >= 25 excluded (large end)")
    out["S_ge_25_margin_at_L0"] = rnd(f(x1, L0), 4)
    rows = []
    surv = []
    for S in range(2, 25):
        if S % 3 == 0:
            continue
        rho = 2.25 * r_small(S) / S
        # (I)  L + lam - 2 eta - ln S - 1.1 <= rho (1 + eta) (L - 1)    (upper bound for pi(q), lower for pi(p))
        # (II) rho (1 - eta) (L - 1.1) <= L + lam + eta - ln S - 1      (lower bound for pi(q), upper for pi(p))
        lo, hi = -math.inf, math.inf
        rI = rho * (1 + eta)
        cI = lam - math.log(S) - 1.1 + rI - 2 * eta    # (1 - rI) L <= -cI
        if rI < 1:
            hi = min(hi, -cI / (1 - rI))
        else:
            lo = max(lo, -cI / (1 - rI))
        rII = rho * (1 - eta)
        cII = lam - math.log(S) - 1.0 + 1.1 * rII + eta   # (1 - rII) L >= -cII
        if rII < 1:
            lo = max(lo, -cII / (1 - rII))
        else:
            hi = min(hi, -cII / (1 - rII))
        possible = hi >= max(lo, L0)
        rows.append([S, rnd(rho, 5), None if lo == -math.inf else rnd(lo, 3), None if hi == math.inf else rnd(hi, 3),
                     bool(possible)])
        if possible:
            surv.append(S)
    out["rows_S_rho_Lmin_Lmax_possible"] = rows
    out["surviving_S"] = surv
    check(surv == [17, 19], "Proposition 5: only S = 17 and S = 19 survive")
    return out


# ---------------------------------------------------------------------------------------------------
# 2, 3. Helper
# ---------------------------------------------------------------------------------------------------
def compile_helper(tmp):
    exe = os.path.join(tmp, "index_derivative_census_helper")
    cmd = ["g++", "-O2", "-std=c++17", "-o", exe, HELPER_SRC]
    log("compiling: " + " ".join(cmd))
    subprocess.run(cmd, check=True)
    return exe


def run_helper(exe, params):
    args = [exe] + ["%s=%d" % (k, v) for k, v in params.items()]
    log("running helper: " + " ".join(args[1:]))
    t0 = time.time()
    res = subprocess.run(args, stdout=subprocess.PIPE, check=True)
    log("helper finished in %.1f s" % (time.time() - t0))
    return json.loads(res.stdout.decode())


def code_key(code, cycles):
    return code if code <= SMALL else ("cycle", cycles[code - SMALL - 1]["min"])


def compare_census(tag, t, cen, ndec):
    """Helper census section t against the Python census cen, decades 0 .. ndec-1."""
    hc = {c["min"]: c for c in t["cycles"]}
    check(set(hc) == set(cen["cycles"]), tag + ": same cycles")
    for mn, c in cen["cycles"].items():
        check(hc[mn]["members"] == c["members"] and hc[mn]["found_from"] == c["found_from"], tag + ": cycle %d" % mn)
    for n in range(1, SMALL + 1):
        check(t["cycles"][t["basin_small"][n - 1]]["min"] == cen["cyc_min"][n], tag + ": basin of %d" % n)
    for k in range(ndec):
        he = {code_key(code, t["cycles"]): cnt for code, cnt in t["entry"][k]}
        check(he == cen["entry"][k], tag + ": entry distribution, decade %d" % k)
        hh = t["transient_hist"][k]
        ph = cen["hist"][k]
        check(len(hh) == max(ph) + 1 and all(hh[i] == ph.get(i, 0) for i in range(len(hh))), tag + ": transients, decade %d" % k)
        for i, c in enumerate(t["cycles"]):
            want = cen["maxtr"][k].get(c["min"], [0, 0])
            check(t["max_transient"][k][i] == want, tag + ": longest transient, decade %d, cycle %d" % (k, c["min"]))
        mv = t["max_value"][k]
        check([mv[0], mv[-1]] == cen["maxval"][k], tag + ": largest value, decade %d" % k)
        check(t["max_ratio"][k] == cen["ratio"][k], tag + ": largest ratio, decade %d" % k)


def compare_small_with_python(small, ref):
    for name in ("+1", "-1"):
        t = small["signs"][name]["dt"]
        r = ref["dt"][name]
        check(t["dump_hash"] == r["hash"], "DT%s: helper and Python agree on every value for 2 <= n <= 10^6 (hash)" % name)
        for k in range(7):
            a, b = t["by_decade"][k], r["by_decade"][k]
            for key in ("starts", "inc", "inU", "inc_not_U", "fixed", "ge_3n_over_2"):
                check(a[key] == b[key], "DT%s by decade %d: %s" % (name, k, key))
            check(abs(a["sumlog"] - b["sumlog"]) < 1e-6 * max(1.0, abs(b["sumlog"])), "DT%s by decade %d: sum of logs" % (name, k))
        check(t["nonU_increases"] == r["nonU"], "DT%s: increases with u composite" % name)
        check(t["fixed_points"] == r["fixed_points"] and t["n_with_2DT_ge_3n"] == r["ge32"], "DT%s: fixed points" % name)
        ind = t["indegree"]
        check(ind["first"] == r["indegree"]["first"] and ind["by_range"] == r["indegree"]["by_range"]
              and ind["first_from_above"] == r["indegree"]["first_from_above"]
              and ind["least_preimage"] == r["indegree"]["least_preimage"]
              and ind["no_preimage"] == r["indegree"]["no_preimage"], "DT%s: in-degrees among n <= 10^6" % name)
        compare_census("DT" + name, t, r["census"], 6)
        t2 = small["signs"][name]["d2"]
        r2 = ref["d2"][name]
        check(t2["dump_hash"] == r2["hash"], "D2T%s: helper and Python agree on every value for n <= 10^5 (hash)" % name)
        for k in range(6):
            a, b = t2["by_decade"][k], r2["by_decade"][k]
            for key in ("starts", "inc", "inc_A", "inc_B", "class_A", "class_B", "fixed"):
                check(a[key] == b[key], "D2T%s by decade %d: %s" % (name, k, key))
            check(abs(a["sumlog"] - b["sumlog"]) < 1e-6 * max(1.0, abs(b["sumlog"])), "D2T%s by decade %d: sum of logs" % (name, k))
        check(t2["increase_shapes"] == r2["shapes"], "D2T%s: classes of the increases" % name)
        check(t2["fixed_points"] == r2["fixed_points"], "D2T%s: fixed points" % name)
        check(t2["class_A_not_increasing"] == r2["not_A"] and t2["class_B_not_increasing"] == r2["not_B"],
              "D2T%s: classes A and B always increase (n <= 10^5)" % name)
        compare_census("D2T" + name, t2, r2["census"], 5)


def compare_runs(small, main):
    """The decades <= 10^6 (DT) and <= 10^5 (D2T) of the main run against the small run."""
    for name in ("+1", "-1"):
        for key, ndec in (("dt", 7), ("d2", 6)):
            a = small["signs"][name][key]
            b = main["signs"][name][key]
            tag = "small run = main run, %s%s: " % (key, name)
            check(a["first12"] == b["first12"] and a["dump_hash"] == b["dump_hash"], tag + "values")
            ca = {c["min"]: c for c in a["cycles"]}
            cb = {c["min"]: c for c in b["cycles"]}
            for mn in ca:
                check(mn in cb and ca[mn]["members"] == cb[mn]["members"] and ca[mn]["found_from"] == cb[mn]["found_from"],
                      tag + "cycle %d" % mn)
            ida = {c["id"]: c["min"] for c in a["cycles"]}
            idb = {c["id"]: c["min"] for c in b["cycles"]}
            check([ida[i] for i in a["basin_small"]] == [idb[i] for i in b["basin_small"]], tag + "basins of the small numbers")
            for k in range(ndec):
                x, y = dict(a["by_decade"][k]), dict(b["by_decade"][k])
                sx, sy = x.pop("sumlog"), y.pop("sumlog")
                check(x == y and abs(sx - sy) < 1e-9 * max(1.0, abs(sx)), tag + "by decade %d" % k)
                ea = {code_key(c, a["cycles"]): n for c, n in a["entry"][k]}
                eb = {code_key(c, b["cycles"]): n for c, n in b["entry"][k]}
                check(ea == eb, tag + "entries, decade %d" % k)
                check(a["transient_hist"][k] == b["transient_hist"][k], tag + "transients, decade %d" % k)
                for i, c in enumerate(a["cycles"]):
                    j = [d["id"] for d in b["cycles"] if d["min"] == c["min"]][0]
                    check(a["max_transient"][k][i] == b["max_transient"][k][j], tag + "longest transient, decade %d" % k)
                check(a["max_value"][k] == b["max_value"][k] and a["max_ratio"][k] == b["max_ratio"][k],
                      tag + "largest value and ratio, decade %d" % k)
            if key == "dt":
                check(a["nonU_increases"] == b["nonU_increases"] and a["fixed_points"] == b["fixed_points"], tag + "increases")
            else:
                for s in a["increase_shapes"]:
                    if s[:2] not in ([1, 1], [1, 3]):
                        check(s in b["increase_shapes"], tag + "class %s of the increases" % s[:2])


# ---------------------------------------------------------------------------------------------------
# 4. Tables
# ---------------------------------------------------------------------------------------------------
def basin_counts(t, k):
    """Starts of decade k by cycle."""
    cnt = [0] * len(t["cycles"])
    for code, n in t["entry"][k]:
        b = t["basin_small"][code - 1] if code <= SMALL else code - SMALL - 1
        cnt[b] += n
    return cnt


def census_tables(t, kmax, is_dt):
    out = {}
    ncyc = len(t["cycles"])
    per_dec = [basin_counts(t, k) for k in range(kmax + 1)]
    cum = []
    run = [0] * ncyc
    for k in range(kmax + 1):
        run = [run[i] + per_dec[k][i] for i in range(ncyc)]
        cum.append(list(run))
    cyc = []
    for i, c in enumerate(t["cycles"]):
        best = [0, 0]
        for k in range(kmax + 1):
            mt = t["max_transient"][k][i]
            if mt[1] and (best[1] == 0 or mt[0] > best[0]):
                best = list(mt)
        cyc.append({"members": c["members"], "least_start_reaching_it": c["found_from"],
                    "basin_among_starts_up_to_10^k": {str(k): cum[k][i] for k in range(3, kmax + 1)},
                    "share_by_decade": {str(k): rnd(per_dec[k][i] / sum(per_dec[k])) for k in range(3, kmax + 1)},
                    "longest_transient_and_least_start": best})
    out["cycles"] = cyc
    out["starts_followed"] = sum(cum[kmax])
    out["unresolved_starts"] = t["unresolved"]
    out["smallest_unresolved_start"] = t["unresolved_min"] if t["unresolved"] else None
    # longest transient, largest value, largest ratio: cumulative over the decades
    lt = {}
    lv = {}
    lr = {}
    bt = [0, 0]
    bv = None
    br = None
    for k in range(1, kmax + 1):
        for i in range(ncyc):
            mt = t["max_transient"][k][i]
            if mt[1] and mt[0] > bt[0]:
                bt = list(mt)
        lt[str(k)] = list(bt)
        mv = t["max_value"][k]
        if bv is None or mv[0] > bv[0]:
            bv = list(mv)
        lv[str(k)] = list(bv)
        mr = t["max_ratio"][k]
        if mr[1] and (br is None or mr[0] * br[1] > br[0] * mr[1]):
            br = list(mr)
        lr[str(k)] = [br[0], br[1], rnd(br[0] / br[1], 4)] if br else None
    out["longest_transient_among_starts_up_to_10^k"] = lt
    out["largest_value_among_starts_up_to_10^k"] = lv
    out["largest_ratio_among_starts_up_to_10^k"] = lr
    # transient distribution
    tr = {}
    for k in range(1, kmax + 1):
        h = t["transient_hist"][k]
        n = sum(h)
        mean = sum(i * x for i, x in enumerate(h)) / n
        var = sum((i - mean) ** 2 * x for i, x in enumerate(h)) / n
        tr[str(k)] = {"mean": rnd(mean, 4), "sd": rnd(math.sqrt(var), 4), "mode": h.index(max(h)), "max": len(h) - 1}
    out["transient_by_decade"] = tr
    out["transient_histogram_last_decade"] = t["transient_hist"][kmax]
    # shares by decade and entry distribution
    ent = [{code_key(c, t["cycles"]): n for c, n in t["entry"][k]} for k in range(kmax + 1)]
    tv = {}
    for k in range(4, kmax + 1):
        a, b = ent[k], ent[k - 1]
        ta, tb = sum(a.values()), sum(b.values())
        tv[str(k)] = rnd(0.5 * sum(abs(a.get(e, 0) / ta - b.get(e, 0) / tb) for e in set(a) | set(b)))
    last = ent[kmax]
    tl = sum(last.values())
    order = sorted(last.items(), key=lambda kv: (-kv[1], str(kv[0])))
    small_basin = [0] * ncyc
    for b in t["basin_small"]:
        small_basin[b] += 1
    weighted = [0] * ncyc
    above = 0
    for e, n in last.items():
        if isinstance(e, tuple):
            above += n
        else:
            weighted[t["basin_small"][e - 1]] += n
    out["entry"] = {
        "threshold": SMALL,
        "distinct_entries_up_to_1000_by_decade": {str(k): sum(1 for e in ent[k] if not isinstance(e, tuple))
                                                  for k in range(4, kmax + 1)},
        "total_variation_to_previous_decade": tv,
        "commonest_entries_last_decade": [[e, rnd(n / tl), t["cycles"][t["basin_small"][e - 1]]["members"][0]]
                                          for e, n in order[:15] if not isinstance(e, tuple)],
        "mass_of_the_10_commonest": rnd(sum(n for _, n in order[:10]) / tl),
        "mass_of_the_100_commonest": rnd(sum(n for _, n in order[:100]) / tl),
        "starts_whose_orbit_never_goes_below_1001_last_decade": above,
        "numbers_up_to_1000_by_cycle": small_basin,
        "share_of_numbers_up_to_1000_by_cycle": [rnd(x / SMALL, 4) for x in small_basin],
        "entry_weighted_share_last_decade_by_cycle": [rnd(x / tl) for x in weighted],
    }
    return out, per_dec, cum, ent


def build_results(main, small, pyout, ref):
    res = {}
    par = main["params"]
    N, N2 = par["N"], par["N2"]
    KD = decade_of(N)
    K2 = decade_of(N2)
    # ---- tables ----
    tab = main["table"]
    tb = {"bitmap_up_to": par["X1_effective"], "pi_bitmap": tab["pi_X1"]}
    for x, v in KNOWN_PI.items():
        key = "pi_%d" % x
        if key in tab:
            check(tab[key] == v, "table: pi(%d)" % x)
            tb[key] = tab[key]
    for run, nm in ((small, "small_run"), (main, "main_run")):
        t2 = run.get("tier2_pi")
        if t2:
            check(t2["pi"] == KNOWN_PI[t2["x"]], "pi(%d) through the on-demand sieve (%s)" % (t2["x"], nm))
            tb["pi_%d_through_on_demand_sieve_%s" % (t2["x"], nm)] = t2["pi"]
    check(tab["select_rank_bad"] == 0, "select and rank agree")
    tb["select_rank_sample"] = tab["select_rank_sample"]
    tb["P_N"] = tab["P_N"]
    tb["P_N2"] = tab["P_N2"]
    tb["largest_prime_index_of_the_stream"] = par["KS"]
    tb["largest_prime_of_the_stream"] = tab["P_KS"]
    tb["on_demand_sieve_reached"] = main["work"]["tier2_top"]
    tb["limit_for_on_demand_values"] = par["X2MAX"]
    res["tables"] = tb
    if not QUICK:
        check(tab["P_N"] == 22801763489 and tab["P_N2"] == 2038074743, "P(10^9), P(10^8)")
    # ---- the bounds (B1), (B2) ----
    du = main["dusart"]
    check(du["failing_blocks"] == 0 and du["min_U_margin"] > 0 and du["max_L_margin"] < 0, "the bounds (B1), (B2) on the table")
    check(du["last_prime_violating_U"] == 60169 and du["last_prime_with_L_failing_just_below"] == 5393,
          "the thresholds 60184 and 5393 of (B1), (B2) are the true ones")
    check(abs(du["alpha"] - pyout["theorem1"]["alpha"]) < 1e-9 and du["alpha_at"] == pyout["theorem1"]["alpha_at"]
          and abs(du["cmax"] - pyout["theorem1"]["cmax"]) < 1e-9 and du["cmax_at"] == pyout["theorem1"]["cmax_at"],
          "alpha and the maximum of pi(q) ln q / q: helper and Python agree")
    res["bounds_B1_B2"] = {
        "B1": "pi(x) >= x/(ln x - 1) for x >= 5393",
        "B2": "pi(x) <= x/(ln x - 1.1) for x >= 60184",
        "checked_for_every_real_x_up_to": du["block_top"],
        "one_by_one_up_to": du["exact_top"],
        "B2_least_value_of_q_over_k_minus_ln_q_plus_1.1_and_its_prime": [rnd(du["min_U_margin"]), du["argmin_U"]],
        "B1_largest_value_of_q_over_k-1_minus_ln_q_plus_1_and_its_prime": [rnd(du["max_L_margin"]), du["argmax_L"]],
        "blockwise_bounds_for_the_same_two_quantities": [rnd(du["block_min_U_margin"]), rnd(du["block_max_L_margin"])],
        "last_prime_at_which_B2_fails": du["last_prime_violating_U"],
        "last_prime_just_below_which_B1_fails": du["last_prime_with_L_failing_just_below"],
        "D_implies_B1_B2_at_primes": pyout["lemma0"],
    }
    res["theorem1"] = pyout["theorem1"]
    res["theorem2"] = pyout["theorem2"]
    res["theorem3"] = pyout["theorem3"]
    res["proposition5"] = pyout["proposition5"]
    res["small_values"] = pyout["small_values"]
    res["R_above_pi"] = pyout["R_above_pi"]

    res["DT"] = {}
    res["D2T"] = {}
    pred = {"S1": {}, "S2": {}, "S3": {}, "S4": {}, "S5": {}, "S6": {}}
    for name in ("+1", "-1"):
        t = main["signs"][name]["dt"]
        o, per_dec, cum, ent = census_tables(t, KD, True)
        check(t["unresolved"] == 0, "DT%s: no unresolved start" % name)
        bd = t["by_decade"]
        o["by_decade"] = {str(k): {"starts": bd[k]["starts"], "image_above_start": bd[k]["inc"], "in_U": bd[k]["inU"],
                                   "above_and_not_in_U": bd[k]["inc_not_U"], "fixed": bd[k]["fixed"],
                                   "share_above": rnd(bd[k]["inc"] / bd[k]["starts"]),
                                   "mean_ln_ratio": rnd(bd[k]["sumlog"] / bd[k]["starts"], 5)} for k in range(1, KD + 1)}
        tot_inc = sum(bd[k]["inc"] for k in range(KD + 1))
        tot_U = sum(bd[k]["inU"] for k in range(KD + 1))
        o["totals_2_to_N"] = {"image_above_start": tot_inc, "in_U": tot_U, "above_and_not_in_U": t["nonU_increases"]["count"],
                              "largest_n_above_and_not_in_U": t["nonU_increases"]["largest_n"],
                              "mean_ln_ratio": rnd(sum(bd[k]["sumlog"] for k in range(KD + 1)) / (N - 1), 5)}
        o["increases_with_u_composite_by_shape"] = t["nonU_increases"]["shapes"]
        o["fixed_points_n_ge_2"] = t["fixed_points"]
        o["n_with_2DT_ge_3n"] = t["n_with_2DT_ge_3n"]
        mr = t["max_ratio_n_ge_3"]
        o["largest_DT_over_n_for_3_le_n_le_N"] = [mr[0], mr[1], rnd(mr[0] / mr[1])]
        check(2 * mr[0] < 3 * mr[1], "DT%s(n) < 3n/2 for 3 <= n <= N" % name)
        ind = t["indegree"]
        lp = ind["least_preimage"]
        check([v + 1 for v in range(SMALL) if lp[v] == 0] == ind["no_preimage"]
              and all((lp[v] == 0) == (ind["first"][v] == 0) for v in range(SMALL)), "DT%s: least preimages and in-degrees agree" % name)
        o["indegree"] = {"preimages_counted_up_to": N, "values_up_to": ind["vmax"], "of_1_to_60": ind["first"][:60],
                         "by_range_hist_0_to_6_and_7plus": ind["by_range"],
                         "number_of_values_up_to_1000_without_preimage_up_to_10^k":
                             {str(k): sum(1 for x in lp if x == 0 or x > 10 ** k) for k in range(3, KD + 1)},
                         "values_up_to_1000_whose_least_preimage_is_above_10^%d_as_value_and_preimage" % (KD - 2):
                             [[v + 1, lp[v]] for v in range(SMALL) if lp[v] > 10 ** (KD - 2)],
                         "values_up_to_1000_without_preimage": ind["no_preimage"]}
        # the statistic of S6 for the last decade of this run (it is S6 itself when the last decade is 9)
        eK = [ent[KD].get(e, 0) for e in range(1, SMALL + 1)]
        rho = spearman(eK, ind["first_from_above"])
        o["entry"]["spearman_of_entry_frequency_and_number_of_preimages_above_1000_last_decade"] = rnd(rho, 4)
        o["entry"]["entries_of_the_last_decade_without_preimage_between_1001_and_N"] = \
            [e + 1 for e in range(SMALL) if eK[e] > 0 and ind["first_from_above"][e] == 0]
        o["work"] = {"on_demand_excursions": t["excursions"], "values_factored_by_the_slow_path": t["slow_path"]}
        res["DT"][name] = o

        # predictions S1 - S4
        if KD >= 9:
            s1 = []
            ok1 = True
            for i, c in enumerate(t["cycles"]):
                s7 = per_dec[7][i] / sum(per_dec[7])
                s9 = per_dec[9][i] / sum(per_dec[9])
                if s7 >= 0.01:
                    s1.append([c["members"][0], rnd(s7), rnd(s9), rnd(abs(s9 - s7))])
                    ok1 = ok1 and abs(s9 - s7) <= 0.005
            pred["S1"][name] = {"cycle_share7_share9_difference": s1, "holds": ok1}
            tv = o["entry"]["total_variation_to_previous_decade"]
            pred["S2"][name] = {"TV_5_to_9": [tv[str(k)] for k in range(5, 10)],
                                "ratio_TV_k_to_TV_k-1": [rnd(tv[str(k)] / tv[str(k - 1)], 3) for k in range(6, 10)],
                                "holds": tv["9"] <= tv["8"] <= tv["7"] and tv["9"] <= 0.01}
            tk = {k: o["longest_transient_among_starts_up_to_10^k"][str(k)][0] for k in range(1, 10)}
            xs = [3, 4, 5, 6, 7]
            mx = sum(xs) / 5.0
            my = sum(tk[k] for k in xs) / 5.0
            slope = sum((k - mx) * (tk[k] - my) for k in xs) / sum((k - mx) ** 2 for k in xs)
            line = {k: my + slope * (k - mx) for k in (8, 9)}
            pred["S3"][name] = {"t_1_to_9": [tk[k] for k in range(1, 10)], "slope": rnd(slope, 3),
                                "line_at_8_and_9": [rnd(line[8], 2), rnd(line[9], 2)],
                                "errors": [rnd(tk[8] - line[8], 2), rnd(tk[9] - line[9], 2)],
                                "holds": abs(tk[8] - line[8]) <= 4 and abs(tk[9] - line[9]) <= 4}
            n4 = sum(bd[k]["inc_not_U"] + bd[k]["fixed"] for k in (8, 9))
            pred["S4"][name] = {"count": n4, "holds": n4 == 0}
            pred["S6"][name] = {"spearman": rnd(rho, 4),
                                "values_up_to_1000_with_no_preimage_above_1000": sum(1 for x in ind["first_from_above"] if x == 0),
                                "holds": rho >= 0.4}

        # ---- D2T ----
        t2 = main["signs"][name]["d2"]
        o2, per2, cum2, ent2 = census_tables(t2, K2, False)
        check(t2["unresolved"] == 0, "D2T%s: no unresolved start" % name)
        b2 = t2["by_decade"]
        o2["by_decade"] = {str(k): {"starts": b2[k]["starts"], "image_above_start": b2[k]["inc"], "class_A": b2[k]["class_A"],
                                    "class_B": b2[k]["class_B"],
                                    "above_outside_A_and_B": b2[k]["inc"] - b2[k]["inc_A"] - b2[k]["inc_B"],
                                    "fixed": b2[k]["fixed"], "share_above": rnd(b2[k]["inc"] / b2[k]["starts"]),
                                    "mean_ln_ratio": rnd(b2[k]["sumlog"] / b2[k]["starts"], 5)} for k in range(1, K2 + 1)}
        check(all(b2[k]["class_A"] == b2[k]["inc_A"] and b2[k]["class_B"] == b2[k]["inc_B"] for k in range(K2 + 1))
              and t2["class_A_not_increasing"] == [] and t2["class_B_not_increasing"] == [],
              "D2T%s: every start of class A or B increases" % name)
        o2["totals_1_to_N2"] = {"image_above_start": sum(b2[k]["inc"] for k in range(K2 + 1)),
                                "class_A": sum(b2[k]["class_A"] for k in range(K2 + 1)),
                                "class_B": sum(b2[k]["class_B"] for k in range(K2 + 1)),
                                "mean_ln_ratio": rnd(sum(b2[k]["sumlog"] for k in range(K2 + 1)) / N2, 5)}
        o2["increases_by_class_su_sd_count_largest_n"] = t2["increase_shapes"]
        o2["increases_outside_A_and_B_n_value_su_sd"] = ref["d2"][name]["other_increases"]
        others = [s for s in t2["increase_shapes"] if s[:2] not in ([1, 1], [1, 3])]
        check(sum(s[2] for s in others) == len(ref["d2"][name]["other_increases"])
              and max(s[3] for s in others) == max(x[0] for x in ref["d2"][name]["other_increases"]),
              "D2T%s: the increases outside A and B all lie in the Python range" % name)
        o2["fixed_points"] = t2["fixed_points"]
        res["D2T"][name] = o2
        if K2 >= 8:
            n5 = b2[8]["inc"] - b2[8]["inc_A"] - b2[8]["inc_B"] + b2[8]["fixed"]
            want = [[1, 2], [5, 6]] if name == "+1" else [[1], [4], [12]]
            pred["S5"][name] = {"increases_outside_A_and_B_or_fixed_in_decade_8": n5,
                                "cycles": [c["members"] for c in t2["cycles"]],
                                "holds": n5 == 0 and [c["members"] for c in t2["cycles"]] == want}
    res["predictions"] = pred

    anchors(main, res)
    return res


def anchors(main, res):
    """Regression anchors of the task (census to 10^6 and 10^7) and, in the full run, the recorded headline numbers."""
    def cum_basins(t, k):
        tot = [0] * len(t["cycles"])
        for j in range(k + 1):
            c = basin_counts(t, j)
            tot = [a + b for a, b in zip(tot, c)]
        return {tuple(cy["members"]): tot[i] for i, cy in enumerate(t["cycles"])}

    def cum_transient(t, k):
        best = {}
        for i, cy in enumerate(t["cycles"]):
            b = [0, 0]
            for j in range(k + 1):
                mt = t["max_transient"][j][i]
                if mt[1] and (b[1] == 0 or mt[0] > b[0]):
                    b = list(mt)
            best[cy["members"][0]] = b
        return best

    def cum_maxval(t, k):
        return max(t["max_value"][j][0] for j in range(k + 1))

    P9 = (15, 20, 28, 36, 49, 55, 44, 30, 21)
    tp = main["signs"]["+1"]["dt"]
    tm = main["signs"]["-1"]["dt"]
    check(tp["first12"] == [1, 3, 1, 5, 7, 3, 6, 10, 12, 5, 15, 4], "anchor: first twelve DT+ (helper)")
    check(tm["first12"] == [1, 1, 4, 3, 1, 8, 9, 4, 7, 14, 9, 15], "anchor: first twelve DT- (helper)")
    check(cum_basins(tp, 6) == {(1,): 708406, P9: 244958, (27, 33): 16315, (210,): 30294, (4592, 6607): 27},
          "anchor: basins of DT+ at 10^6")
    check(cum_basins(tp, 7) == {(1,): 7086213, P9: 2443819, (27, 33): 162465, (210,): 307382, (4592, 6607): 121},
          "anchor: basins of DT+ at 10^7")
    check(cum_basins(tm, 7) == {(1,): 6047496, (3, 4): 1017643, (7, 9): 584775, (12, 15): 286375, (30, 36): 166264,
                                (57, 66, 72): 1821320, (270,): 75746, (41643,): 381}, "anchor: basins of DT- at 10^7")
    check(cum_maxval(tp, 7) == 62054841 and cum_maxval(tm, 7) == 96321075, "anchor: largest values at 10^7")
    check(cum_transient(tp, 7) == {1: [52, 9805380], 15: [39, 7007287], 27: [28, 3484138], 210: [31, 6557225],
                                   4592: [7, 5595531]}, "anchor: longest transients of DT+ at 10^7")
    check(cum_transient(tm, 7) == {1: [47, 8728144], 3: [32, 7080046], 7: [33, 4267413], 12: [25, 8607049],
                                   30: [24, 4678213], 57: [38, 5827122], 270: [21, 6042518], 41643: [8, 8088233]},
          "anchor: longest transients of DT- at 10^7")
    for t, inc, inU, nonU, big, mean in ((tp, 724626, 722895, 1731, 43451, -1.4229), (tm, 724572, 722835, 1737, 43424, -1.4233)):
        bd = t["by_decade"]
        check(sum(bd[k]["inc"] for k in range(8)) == inc and sum(bd[k]["inU"] for k in range(8)) == inU,
              "anchor: increases for 2 <= n <= 10^7")
        check(t["nonU_increases"]["count"] == nonU and t["nonU_increases"]["largest_n"] == big, "anchor: increases outside U")
        check(round(sum(bd[k]["sumlog"] for k in range(8)) / (10 ** 7 - 1), 4) == mean, "anchor: mean log to 10^7")
        check(round(sum(bd[k]["sumlog"] for k in range(7)) / (10 ** 6 - 1), 2) == -1.19, "anchor: mean log to 10^6")
    sh = {s[0]: s[1] for s in tp["nonU_increases"]["shapes"]}
    sm = {s[0]: s[1] for s in tm["nonU_increases"]["shapes"]}
    check((sh[5], sh[7], sm[5], sm[7]) == (1388, 313, 1393, 319), "anchor: shapes 5q and 7q")
    check(tp["fixed_points"] == [210] and tm["fixed_points"] == [270, 41643], "fixed points n >= 2 up to N")
    check(tp["n_with_2DT_ge_3n"] == [2] and tm["n_with_2DT_ge_3n"] == [], "2 DT(n) >= 3n only at n = 2, c = +1")
    # proved facts about the value 1 used as a test of the in-degree counts
    wag = [(2 ** j + 1) // 3 for j in (3, 5, 7, 11, 13, 17, 19, 23, 31, 43)]
    check(tp["indegree"]["first"][0] == 2, "in-degree of 1 for DT+ is 2")
    check(tm["indegree"]["first"][0] == 1 + sum(1 for x in wag if x <= main["table"]["P_N"]), "in-degree of 1 for DT-")
    check(tp["indegree"]["first"][1] == 0 and tm["indegree"]["first"][1] == 0, "2 has no preimage")

    dp = main["signs"]["+1"]["d2"]
    dm = main["signs"]["-1"]["d2"]
    check(dp["first12"] == [2, 1, 4, 2, 6, 5, 2, 6, 8, 6, 14, 7] and dm["first12"] == [1, 1, 1, 4, 4, 4, 3, 4, 5, 8, 2, 12],
          "anchor: first twelve D2T (helper)")
    check([c["members"] for c in dp["cycles"]] == [[1, 2], [5, 6]] and [c["members"] for c in dm["cycles"]] == [[1], [4], [12]],
          "anchor: cycles of D2T")
    if main["params"]["N2"] >= 10 ** 7:
        check(cum_basins(dp, 7) == {(1, 2): 5649143, (5, 6): 4350857}, "anchor: basins of D2T+ at 10^7")
        check(cum_basins(dm, 7) == {(1,): 2808981, (4,): 6347347, (12,): 843672}, "anchor: basins of D2T- at 10^7")
        check(sum(dp["by_decade"][k]["inc"] for k in range(8)) == 46265 and sum(dm["by_decade"][k]["inc"] for k in range(8)) == 46386,
              "anchor: increases of D2T to 10^7")
        check(cum_maxval(dp, 7) == 20754863 and cum_maxval(dm, 7) == 20751261, "anchor: largest values of D2T at 10^7")
        check(cum_transient(dp, 7) == {1: [13, 4849662], 5: [13, 3267002]}, "anchor: transients of D2T+ at 10^7")
        check(cum_transient(dm, 7) == {1: [14, 3751396], 4: [17, 9615607], 12: [11, 6738722]}, "anchor: transients of D2T- at 10^7")
        check(round(sum(dp["by_decade"][k]["sumlog"] for k in range(8)) / 10 ** 7, 4) == -4.5792
              and round(sum(dm["by_decade"][k]["sumlog"] for k in range(8)) / 10 ** 7, 4) == -4.5797, "anchor: mean log of D2T")
    if not QUICK:
        # the headline numbers of the note, so that a silent change of the helper cannot alter them
        check(cum_basins(tp, 9) == {(1,): 708433796, P9: 244420123, (27, 33): 16322993, (210,): 30815056, (4592, 6607): 8032},
              "recorded: basins of DT+ at 10^9")
        check(cum_basins(tm, 9) == {(1,): 605076558, (3, 4): 102086368, (7, 9): 58719287, (12, 15): 28553411,
                                    (30, 36): 16486700, (57, 66, 72): 181467089, (270,): 7575272, (41643,): 35315},
              "recorded: basins of DT- at 10^9")
        check(cum_basins(dp, 8) == {(1, 2): 56477060, (5, 6): 43522940}, "recorded: basins of D2T+ at 10^8")
        check(cum_basins(dm, 8) == {(1,): 28115094, (4,): 63420315, (12,): 8464591}, "recorded: basins of D2T- at 10^8")
        check(cum_maxval(tp, 9) == 14845242666 and cum_maxval(tm, 9) == 12063758901, "recorded: largest values at 10^9")


def main():
    tmp = tempfile.mkdtemp(prefix="index_derivative_census_")
    try:
        pyout, ref = python_reference()
        exe = compile_helper(tmp)
        small = run_helper(exe, SMALL_RUN)
        compare_small_with_python(small, ref)
        log("small helper run agrees with the Python reference")
        # drop the large Python lists before the main run
        for key in ("dt", "d2"):
            for name in ("+1", "-1"):
                ref[key][name].pop("census", None)
        main_out = run_helper(exe, MAIN_RUN)
        compare_runs(small, main_out)
        log("main helper run agrees with the small run on the common decades")
        res = build_results(main_out, small, pyout, ref)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    out = {
        "note": "research/Index-derivative-census.md",
        "date": "2026-12-17",
        "repository_read_at_commit": "e7616ee",
        "mode": "quick" if QUICK else "full",
        "parameters": {"main_run": MAIN_RUN, "small_run": SMALL_RUN,
                       "python_reference": {"DT_up_to": NPY, "DT_census_up_to": NPY_CENSUS, "D2T_up_to": NPY_D2,
                                            "D2T_census_up_to": NPY_D2_CENSUS, "table_limit": PY_LIMIT}},
        "predeclared": PREDECLARED,
        "predeclared_later": PREDECLARED_LATER,
        "changes_after_data": CHANGES_AFTER_DATA,
        "python_first12": pyout["first12"],
    }
    out.update(res)
    out["checks_passed"] = N_CHECKS
    out["all_checks_passed"] = True
    text = fmt(out)
    json.loads(text)                     # the output is valid JSON
    sys.stdout.write(text + "\n")
    ru_c = resource.getrusage(resource.RUSAGE_CHILDREN)
    ru_s = resource.getrusage(resource.RUSAGE_SELF)
    log("done: %d checks; wall %.1f s; cpu %.1f s; peak memory helper %.2f GB, checker %.2f GB" % (
        N_CHECKS, time.time() - T_START, ru_c.ru_utime + ru_c.ru_stime + ru_s.ru_utime + ru_s.ru_stime,
        ru_c.ru_maxrss / 1048576.0, ru_s.ru_maxrss / 1048576.0))


T_START = time.time()
if __name__ == "__main__":
    main()
