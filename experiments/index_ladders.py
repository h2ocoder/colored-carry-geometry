#!/usr/bin/env python3
"""Thresholds, regression checks and structure analysis for prime-index squares.

A square at (n, j, L, c) is  T_c^j(P^L(n)) = P^L(T_c^j(n)),  with P(k) the k-th prime,
T_c(x) = x/2 for even x and (3x+c)/2 for odd x.

    g++ -O2 -std=c++17 -o index_ladders index_ladders.cpp
    ./index_ladders > census.json                       (about 0.9 GB, one thread, 10 minutes)
    python3 index_ladders.py census.json > index_ladders_results.json

Standard library only.  The note is research/Index-ladders.md.
"""
import json
import sys
from array import array
from bisect import bisect_left
from collections import Counter, defaultdict
from decimal import Decimal as D, getcontext
from itertools import compress

getcontext().prec = 40
MARGIN = D("1e-12")
X0 = 688383                     # start of the range of the external bounds (D)


def T(x, c):
    return (3 * x + c) // 2 if x & 1 else x // 2


def iterate(x, j, c):
    for _ in range(j):
        x = T(x, c)
    return x


def odd_count(x, j, c):
    s = 0
    for _ in range(j):
        s += x & 1
        x = T(x, c)
    return s


def word(x, j, c):
    bits = []
    for _ in range(j):
        bits.append(x & 1)
        x = T(x, c)
    return "".join(map(str, bits))


def orbit(x, j, c):
    o = [x]
    for _ in range(j):
        o.append(T(o[-1], c))
    return o


def shared_tail(x1, j1, x2, j2, c):
    """Number of final steps on which the orbits x1 -> T^j1(x1) and x2 -> T^j2(x2) coincide (0 if only the endpoints agree)."""
    o1, o2 = orbit(x1, j1, c), orbit(x2, j2, c)
    assert o1[-1] == o2[-1]
    r = 0
    while r < min(j1, j2) and o1[-2 - r] == o2[-2 - r]:
        r += 1
    return r


def cycle_of(x, c):
    seen = []
    while x not in seen:
        seen.append(x)
        x = T(x, c)
    return set(seen[seen.index(x):])


CYCLES = {1: cycle_of(1, 1), -1: cycle_of(1, -1) | cycle_of(5, -1) | cycle_of(17, -1)}
assert CYCLES[1] == {1, 2}
assert CYCLES[-1] == {1, 5, 7, 10, 17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34}


# ---------------------------------------------------------------------------
# 1. Thresholds N_j: no square with n >= N_j.  Notation as in the note, section 3.
# ---------------------------------------------------------------------------
def u(x):
    l = x.ln()
    ll = l.ln()
    return l + ll - 1 + (ll - 2) / l


def e1(x):
    l = x.ln()
    return l + l.ln() - 1


def e2(x):
    l = x.ln()
    return l + l.ln()


def failures(j, N):
    """Cases of the proof that are NOT excluded for all n >= N.  Empty means: no square with n >= N."""
    N = D(N)
    kap = D(2) ** (j - 1) / 3
    if N < X0 or N <= kap:
        return ["range"]
    out = []
    t0 = kap / N
    lnN = N.ln()
    lnlnN = lnN.ln()
    # Case I: b > a.
    M = (D(3) / 2) ** j * (1 + t0)
    g = (2 - 3 * t0) * (lnN + lnlnN) - 3 * (1 - t0) - M.ln() * (1 + 1 / lnN)
    if not (2 - 3 * t0 > 0 and g > MARGIN and 3 * (1 - t0) * e1(N) > D("2.2") + MARGIN):
        out.append("I")
    # Case II: b < a, so a >= 2.  Split by a; mu_a increases with a.
    sig = 1 / (3 * (1 - t0))
    for a in range(2, j + 1):
        mu = D(3) ** a / D(2) ** j * (N - D(2) ** (j - a) * (1 - (D(2) / 3) ** a))
        ok = mu >= 2 and sig * (1 + 1 / lnN) <= 1
        if ok:
            ok = e1(mu) - sig * e2(N) > MARGIN
        if not ok:
            out.append("II a=%d" % a)
    # Case III: a = b >= 1, with the sharper constant kappa_a.
    for a in range(1, j + 1):
        rho = D(3) ** a / D(2) ** j
        ka = D(2) ** (j - a) * (1 - (D(2) / 3) ** a)
        if N <= ka:
            out.append("III a=%d" % a)
            continue
        t = ka / N
        lr = rho.ln()
        if rho < 1:
            ok_a = (rho * (1 + t) <= 1 and -lr > 1 + t * (1 + lnN + lnlnN) + MARGIN
                    and (1 - t) * e1(N) > D("2.2") + MARGIN)
            ok_b = rho * (N - ka) >= X0 and -lr > D("0.1") / lnN + t * (1 + u(N)) + MARGIN
            if not (ok_a or ok_b):
                out.append("III a=%d" % a)
        else:
            if not lr > D("0.1") / lnN + ka / (N - ka) * (1 + u(N)) + MARGIN:
                out.append("III a=%d" % a)
    return out


def threshold(j, cap=10 ** 18):
    lo = X0
    if not failures(j, lo):
        return lo
    hi = lo
    while failures(j, hi):
        hi *= 2
        if hi > cap:
            return None
    while hi - lo > 1:            # invariant: failures(lo) nonempty, failures(hi) empty
        mid = (lo + hi) // 2
        if failures(j, mid):
            lo = mid
        else:
            hi = mid
    return hi


def quantities(j, N):
    """The numbers that enter the case checks at (j, N), rounded to six places, for the note."""
    N = D(N)
    kap = D(2) ** (j - 1) / 3
    t0 = kap / N
    lnN = N.ln()
    lnlnN = lnN.ln()

    def q(x):
        return float(round(x, 6))

    M = (D(3) / 2) ** j * (1 + t0)
    res = {"N": int(N), "kappa": q(kap), "tau0": q(t0),
           "case_I": {"M": q(M),
                      "(2-3 tau0)(ln N+lnln N)-3(1-tau0)-ln M (1+1/ln N)":
                          q((2 - 3 * t0) * (lnN + lnlnN) - 3 * (1 - t0) - M.ln() * (1 + 1 / lnN)),
                      "3(1-tau0)e1(N)": q(3 * (1 - t0) * e1(N))}}
    if j >= 2:
        sig = 1 / (3 * (1 - t0))
        by_a = {}
        for a in range(2, j + 1):
            mu = D(3) ** a / D(2) ** j * (N - D(2) ** (j - a) * (1 - (D(2) / 3) ** a))
            by_a[str(a)] = {"mu_a": q(mu), "e1(mu_a)-sigma e2(N)": q(e1(mu) - sig * e2(N))}
        res["case_II"] = {"sigma": q(sig), "sigma(1+1/ln N)": q(sig * (1 + 1 / lnN)), "by_a": by_a}
    rows = {}
    for a in range(1, j + 1):
        rho = D(3) ** a / D(2) ** j
        ka = D(2) ** (j - a) * (1 - (D(2) / 3) ** a)
        t = ka / N
        lr = rho.ln()
        if rho < 1:
            rows[str(a)] = {"rho": q(rho), "kappa_a": q(ka), "-ln rho": q(-lr),
                            "A: rho(1+t)": q(rho * (1 + t)), "A: 1+t(1+ln N+lnln N)": q(1 + t * (1 + lnN + lnlnN)),
                            "A: (1-t)e1(N)": q((1 - t) * e1(N)),
                            "B: rho(N-kappa_a)": q(rho * (N - ka)),
                            "B: 0.1/ln N+t(1+u(N))": q(D("0.1") / lnN + t * (1 + u(N)))}
        else:
            rows[str(a)] = {"rho": q(rho), "kappa_a": q(ka), "ln rho": q(lr),
                            "0.1/ln N+kappa_a(1+u(N))/(N-kappa_a)": q(D("0.1") / lnN + ka / (N - ka) * (1 + u(N)))}
    res["case_III_by_a"] = rows
    return res


# ---------------------------------------------------------------------------
# 2. A small prime table for the independent re-check and for index lookups.
# ---------------------------------------------------------------------------
PY_LIMIT = 30_000_000
_s = bytearray([1]) * (PY_LIMIT + 1)
_s[0] = _s[1] = 0
for _i in range(2, int(PY_LIMIT ** 0.5) + 1):
    if _s[_i]:
        _s[_i * _i::_i] = bytearray(len(_s[_i * _i::_i]))
PRIMES = array("I", compress(range(PY_LIMIT + 1), _s))
del _s


def P(n):
    return PRIMES[n - 1]


def pi_exact(x):
    """Index of x if x is a prime within the table, else 0."""
    i = bisect_left(PRIMES, x)
    return i + 1 if i < len(PRIMES) and PRIMES[i] == x else 0


def python_census(c, nmax, J):
    """Independent L = 1 census with its own table.  Pairs whose index leaves the table are counted, not decided."""
    hits, outside = set(), 0
    for n in range(2, nmax + 1):
        x, y = n, P(n)
        for j in range(1, J + 1):
            x, y = T(x, c), T(y, c)
            if x <= len(PRIMES):
                if P(x) == y:
                    hits.add((j, n, x))
            else:
                outside += 1
    return hits, outside


def ladder(a, b, j, c, levels):
    """Rows [k, P^k(a), T^j(P^k(a)), P^k(b), equal] for k < levels (stops early if the table ends)."""
    rows = []
    for k in range(levels):
        if k:
            if a > len(PRIMES) or b > len(PRIMES):
                break
            a, b = P(a), P(b)
        v = iterate(a, j, c)
        rows.append([k, a, v, b, v == b])
    return rows


# ---------------------------------------------------------------------------
# 3. Output helper: rows stay on one line.
# ---------------------------------------------------------------------------
class Row(list):
    pass


def dump(obj):
    rows = []

    def strip(o):
        if isinstance(o, Row):
            rows.append(json.dumps(list(o), separators=(",", ":")))
            return "@@ROW%d@@" % (len(rows) - 1)
        if isinstance(o, dict):
            return {k: strip(v) for k, v in o.items()}
        if isinstance(o, (list, tuple)):
            return [strip(v) for v in o]
        return o

    text = json.dumps(strip(obj), indent=1)
    for i, r in enumerate(rows):
        text = text.replace('"@@ROW%d@@"' % i, r)
    return text + "\n"


# ---------------------------------------------------------------------------
# 4. Read the census and analyse it.
# ---------------------------------------------------------------------------
def main():
    census = json.load(open(sys.argv[1]))
    out = {"source_commit": "0ad3f3b", "table": census["table"], "bound_checks": census["bound_checks"]}
    bc = census["bound_checks"]
    assert bc["D_upper_violations"] == 0 and bc["D_lower_violations"] == 0
    assert bc["E1_violations_2_to_table"] == 0 and bc["E2_violations_6_to_table"] == 0
    assert all(not r["unresolved"] for r in census["census"]), "unresolved cases present"

    main_runs, ctrl_runs = {}, {}
    for r in census["census"]:
        if r["d"] == 0:
            key = (r["c"], r["L"])
            if key not in main_runs or r["n_max"] > main_runs[key]["n_max"]:
                main_runs[key] = r
    for r in census["census"]:
        if r["L"] == 1 and r is not main_runs[(r["c"], 1)]:
            ctrl_runs[(r["c"], r["d"])] = r
    NMAIN = main_runs[(1, 1)]["n_max"]
    J = main_runs[(1, 1)]["J"]

    def rows_of(r):
        """[j, n, m, P^L(n+d), P^L(m+d), a, b] for every hit of a run."""
        c = r["c"]
        res = []
        for j, n, m, pn, pm in r["hits"]:
            assert iterate(n, j, c) == m and iterate(pn, j, c) == pm
            res.append((j, n, m, pn, pm, odd_count(n, j, c), odd_count(pn, j, c)))
        return res

    # --- thresholds -------------------------------------------------------
    thr = {}
    for j in range(1, J + 1):
        thr[j] = threshold(j)
        assert thr[j] is not None and not failures(j, thr[j])
    JSTAR = 0
    while JSTAR + 1 in thr and thr[JSTAR + 1] <= NMAIN + 1:
        JSTAR += 1
    assert all(not failures(j, NMAIN + 1) for j in range(1, JSTAR + 1))
    JBAL = JSTAR                  # largest J such that only Case II (b < a) is open beyond the census for j <= J
    while JBAL + 1 in thr and all(f.startswith("II a=") for f in failures(JBAL + 1, NMAIN + 1)):
        JBAL += 1
    out["thresholds"] = {
        "meaning": "no square with L=1 and n >= N_j for either sign, given the external bounds (D)",
        "N_j": {str(j): thr[j] for j in thr},
        "census_bound": NMAIN,
        "J_star": JSTAR,
        "J_delta_at_most_0": JBAL,
        "J_delta_at_most_0_meaning": "for j up to this value no square with n > census_bound has b >= a (Cases I and III are excluded)",
        "cases_not_excluded_at_census_bound_plus_1": {str(j): failures(j, NMAIN + 1) for j in thr if j > JSTAR},
        "cases_not_excluded_at_N_j_minus_1": {str(j): failures(j, thr[j] - 1) for j in thr if j <= JSTAR},
        "quantities_for_j=5_at_N_5": quantities(5, thr[5]),
    }

    # --- hit tables -------------------------------------------------------
    summary, squares, allrows = {}, {}, {}
    for (c, L), r in sorted(main_runs.items(), key=lambda kv: (kv[0][1], -kv[0][0])):
        rows = rows_of(r)
        allrows[(c, L)] = rows
        nt = sorted((x for x in rows if x[2] not in CYCLES[c]), key=lambda x: (x[1], x[0]))
        te = [x for x in rows if x[2] in CYCLES[c]]
        key = "c=%+d,L=%d" % (c, L)
        by_delta = Counter(x[5] - x[6] for x in nt)
        by_delta_j = defaultdict(Counter)
        for x in nt:
            by_delta_j[x[5] - x[6]][x[0]] += 1
        term_sources = defaultdict(list)
        for x in te:
            term_sources[x[1]].append(x[0])
        summary[key] = {
            "n_range": [2, r["n_max"]], "j_range": [1, r["J"]], "pairs_examined": r["pairs"],
            "index_beyond_table_rejected_because_value_at_most_largest_tabulated_prime": r["beyond_table_at_most_largest_prime"],
            "index_beyond_table_rejected_by_bounds_D": r["beyond_table_excluded_by_D"],
            "index_beyond_table_rejected_because_value_composite": r["beyond_table_composite"],
            "unresolved": len(r["unresolved"]),
            "hits": len(rows),
            "terminal_hits": len(te), "terminal_sources": len(term_sources),
            "largest_terminal_source": max(term_sources) if term_sources else None,
            "nonterminal_hits": len(nt), "nonterminal_sources": len({x[1] for x in nt}),
            "nonterminal_hits_by_delta": {str(k): v for k, v in sorted(by_delta.items())},
            "nonterminal_sources_range_by_delta":
                {str(k): [min(x[1] for x in nt if x[5] - x[6] == k), max(x[1] for x in nt if x[5] - x[6] == k)]
                 for k in sorted(by_delta)},
            "nonterminal_landing_range_by_delta":
                {str(k): [min(x[2] for x in nt if x[5] - x[6] == k), max(x[2] for x in nt if x[5] - x[6] == k)]
                 for k in sorted(by_delta)},
            "nonterminal_hits_by_delta_and_j":
                {str(k): Row([[j, v] for j, v in sorted(by_delta_j[k].items())]) for k in sorted(by_delta)},
            "size_ratio_F(n)/(3^delta F(m))_range_by_delta":
                {str(k): [round(min((x[3] / x[1]) / (3 ** k * x[4] / x[2]) for x in nt if x[5] - x[6] == k), 4),
                          round(max((x[3] / x[1]) / (3 ** k * x[4] / x[2]) for x in nt if x[5] - x[6] == k), 4)]
                 for k in sorted(by_delta)} if L == 1 else None,
        }
        squares[key] = {
            "nonterminal": [Row(x) for x in nt],
            "terminal_sources [n, first j, number of j]": [Row([n, min(js), len(js)]) for n, js in sorted(term_sources.items())],
        }
        if c == -1 and L == 1:
            squares[key]["terminal_with_m_on_the_5_or_17_cycle"] = [Row(x) for x in sorted(te, key=lambda x: (x[1], x[0])) if x[2] != 1]
    out["record_format"] = "[j, n, m = T^j(n), P^L(n), P^L(m) = T^j(P^L(n)), a = odd steps from n, b = odd steps from P^L(n)]; delta = a - b"
    out["census_summary"] = summary

    # --- complete proved lists for j <= J_star, L = 1 --------------------------
    proved = {"j_range": [1, JSTAR]}
    for c in (1, -1):
        by_j = defaultdict(list)
        for x in allrows[(c, 1)]:
            if x[0] <= JSTAR:
                by_j[x[0]].append(Row([x[1], x[2], x[3], x[4], x[5], x[6]]))
        proved["c=%+d" % c] = {str(j): sorted(by_j[j]) for j in range(1, JSTAR + 1)}
    proved["record_format"] = "[n, m, P(n), P(m), a, b], terminal squares included"
    proved["delta_at_most_0"] = {"j_range": [1, JBAL], "record_format": "[j, n, m, P(n), P(m), a, b] with a <= b"}
    for c in (1, -1):
        le0 = sorted((x for x in allrows[(c, 1)] if x[0] <= JBAL and x[5] <= x[6]), key=lambda x: (x[1], x[0]))
        proved["delta_at_most_0"]["c=%+d" % c] = {
            "nonterminal": [Row(x) for x in le0 if x[2] not in CYCLES[c]],
            "terminal_count": sum(1 for x in le0 if x[2] in CYCLES[c]),
            "terminal_with_m_not_1": [Row(x) for x in le0 if x[2] in CYCLES[c] and x[2] != 1],
            "terminal_sources": sorted({x[1] for x in le0 if x[2] in CYCLES[c]}),
        }
    out["complete_lists_L1"] = proved

    # --- regression -------------------------------------------------------
    plus, minus = allrows[(1, 1)], allrows[(-1, 1)]
    j5 = sorted(x[1] for x in plus if x[0] == 5)
    assert j5 == [3, 23, 97], j5
    assert [iterate(97, t, 1) for t in range(6)] == [97, 146, 73, 110, 55, 83]
    assert [iterate(509, t, 1) for t in range(6)] == [509, 764, 382, 191, 287, 431]
    assert P(97) == 509 and P(83) == 431 and P(23) == 83 and P(20) == 71 and P(25) == 97
    # Q2 regression inputs 23, 20, 27: 27 joins the orbit of 83 but is not itself a square source
    assert iterate(23, 5, 1) == 20 and iterate(27, 5, 1) == 71 == iterate(83, 5, 1)
    assert P(27) == 103 and iterate(103, 5, 1) == 263 and P(71) == 353
    nt12 = sorted((x[0], x[1]) for x in plus if x[0] <= 12 and x[2] not in CYCLES[1])
    assert nt12 == [(3, 107), (5, 23), (5, 97), (7, 29), (7, 37), (8, 123), (10, 25)], nt12
    balanced_plus = sorted((x[0], x[1], x[2]) for x in plus if x[2] not in CYCLES[1] and x[5] == x[6])
    assert sorted(n for j, n, m in balanced_plus if m == 20) == [23, 25, 29]
    if JBAL >= 29:
        assert [(x[0], x[1]) for x in proved["delta_at_most_0"]["c=+1"]["nonterminal"] if x[0] <= 29] == \
            [(5, 23), (10, 25), (7, 29), (7, 37), (5, 97), (3, 107), (8, 123), (29, 501)]
    mset = {(x[0], x[1]): x[2] for x in minus}
    assert all(k in mset for k in [(3, 50), (3, 109), (3, 226), (12, 2220), (14, 12138)])
    assert mset[(14, 12138)] == 20 and mset[(3, 50)] == 55 and 55 in CYCLES[-1]
    lad = [Row(e) for e in ladder(25, 23, 5, 1, 5)]
    assert [e[4] for e in lad] == [False, True, True, False, False]
    lad2 = [Row(e) for e in ladder(2554, 10, 35, 1, 4)]
    assert [e[1] for e in lad2] == [2554, 22871, 260461, 3656251]
    assert [e[4] for e in lad2] == [True, True, True, False]
    assert [odd_count(e[1], 35, 1) for e in lad2[:3]] == [17, 16, 15]
    out["regression"] = {
        "five_step_squares_c=+1": j5, "nonterminal_j_at_most_12_c=+1 [j, n]": [Row(x) for x in nt12],
        "q2_inputs": {"T^5(23)": 20, "T^5(83)": 71, "T^5(27)": 71, "T^5(P(27))": 263, "P(T^5(27))": 353},
        "ladder_25_to_23_under_T^5 [level k, P^k(25), T^5 of it, P^k(23), equal]": lad,
        "ladder_2554_to_10_under_T^35 [level k, P^k(2554), T^35 of it, P^k(10), equal]": lad2}

    # --- independent re-check ----------------------------------------------
    recheck = {}
    NCHK = 30000
    for c in (1, -1):
        hits, outside = python_census(c, NCHK, J)
        cpp = {(x[0], x[1], x[2]) for x in allrows[(c, 1)] if x[1] <= NCHK}
        assert hits == {h for h in cpp if h[2] <= len(PRIMES)} and all(h[2] <= len(PRIMES) for h in cpp)
        recheck["c=%+d" % c] = {"n_range": [2, NCHK], "j_range": [1, J], "hits": len(hits),
                               "pairs_with_index_outside_the_python_table": outside, "agrees_with_cpp": True}
    out["independent_python_recheck_L1"] = recheck

    # --- structure: balanced squares, hubs, chains, ladders, compositions ------------
    structure = {}
    for c in (1, -1):
        rows1, rows2 = allrows[(c, 1)], allrows[(c, 2)]
        nt1 = [x for x in rows1 if x[2] not in CYCLES[c]]
        key1 = {(x[1], x[0]): x for x in rows1}
        key2 = {(x[1], x[0]): x for x in rows2}
        bal = sorted((x for x in rows1 if x[5] == x[6] and x[2] != 1), key=lambda x: (x[1], x[0]))
        bal_sources = {x[1] for x in bal}
        hubs = defaultdict(list)
        for x in nt1:
            hubs[x[2]].append(x)
        top = sorted(hubs.items(), key=lambda kv: (-len(kv[1]), kv[0]))[:12]
        bal_by_link = defaultdict(list)
        for x in bal:
            bal_by_link[x[2]].append(x)
        merges = []
        for m, v in sorted(bal_by_link.items()):
            for i in range(len(v)):
                for k in range(i + 1, len(v)):
                    x1, x2 = v[i], v[k]
                    merges.append(Row([m, x1[1], x1[0], x2[1], x2[0],
                                       shared_tail(x1[1], x1[0], x2[1], x2[0], c),
                                       shared_tail(x1[3], x1[0], x2[3], x2[0], c)]))

        def classes(v, r):
            return len({(x[0] - r if x[0] < r else -1, iterate(x[1], max(x[0] - r, 0), c), iterate(x[3], max(x[0] - r, 0), c))
                        for x in v})

        composed_nt, composed_te = [], 0
        for x in rows1:
            j, n = x[0], x[1]
            v = n
            for t in range(1, j):
                v = T(v, c)
                if (n, t) in key1 and (v, j - t) in key1:
                    if x[2] in CYCLES[c]:
                        composed_te += 1
                    else:
                        composed_nt.append(Row([j, n, t, v, x[2]]))
                    break
        both_prime = []
        for x in nt1:
            ia, ib = pi_exact(x[1]), pi_exact(x[2])
            if ia and ib:
                both_prime.append(Row([x[0], x[1], x[2], ia, ib, iterate(ia, x[0], c) == ib, x[5] - x[6]]))
        odd_bal = [x for x in bal if x[1] & 1]
        prime_bal = sorted({x[1] for x in bal if pi_exact(x[1])})
        structure["c=%+d" % c] = {
            "balanced_squares (delta = 0, m != 1)": [Row(list(x) + [word(x[1], x[0], c), word(x[3], x[0], c)]) for x in bal],
            "balanced_landing_links_with_two_or_more_sources [m, P(m), sources]":
                [Row([m, v[0][4], sorted({x[1] for x in v if x[5] == x[6]})]) for m, v in sorted(hubs.items())
                 if len({x[1] for x in v if x[5] == x[6]}) >= 2],
            "balanced_pairs_on_one_link [m, n1, j1, n2, j2, final steps shared by the index orbits, by the prime-side orbits]":
                merges,
            "nonterminal_landing_links_most_hits [m, P(m), hits, distinct sources, distinct j, distinct pairs (index value, prime-side value) 1, 5, 10 steps before landing]":
                [Row([m, v[0][4], len(v), len({x[1] for x in v}), len({x[0] for x in v}),
                      classes(v, 1), classes(v, 5), classes(v, 10)]) for m, v in top],
            "distinct_nonterminal_landing_links": len(hubs),
            "squares_landing_on_P(n')_for_a_balanced_source_n' [j, n, m, n']":
                [Row([x[0], x[1], x[2], pi_exact(x[2])]) for x in nt1 if pi_exact(x[2]) in bal_sources],
            "squares_with_n_and_m_both_prime [j, n, m, index of n, index of m, level below also holds, delta]": both_prime,
            "squares_at_(n,j)_and_at_(P(n),j) (three consecutive levels)":
                [Row([j, n]) for (n, j), x in sorted(key1.items()) if (x[3], j) in key1],
            "pairs_(n,j)_that_are_squares_for_L=1_and_L=2 (levels 0,1,2)":
                [Row([j, n, key1[(n, j)][2]]) for (n, j) in sorted(key1) if (n, j) in key2],
            "nonterminal_squares_that_are_compositions_of_two_squares [j, n, first split t, T^t(n), m]":
                composed_nt,
            "terminal_squares_that_are_compositions_of_two_squares": composed_te,
            "ladders_from_the_three_level_pairs [level k, P^k(n), T^j of it, P^k(m), equal]":
                {"n=%d,j=%d" % (n, j): [Row(e) for e in ladder(n, key1[(n, j)][2], j, c, 4)]
                 for (n, j) in sorted(key1) if (n, j) in key2},
            "balanced_odd_sources": len(odd_bal),
            "balanced_odd_sources_with_n_congruent_P(n)_mod_4": sum(1 for x in odd_bal if (x[1] - x[3]) % 4 == 0),
            "balanced_prime_sources": prime_bal,
            "balanced_prime_sources_with_p_congruent_P(p)_mod_4": [p for p in prime_bal if (p - P(p)) % 4 == 0],
        }
    # proportional-landing durations h(p) copied from research/Drop-factor-triangle.md, section 4
    hdur = {11: 60, 13: 65, 19: 57, 23: 55, 29: 52, 31: 73, 37: 65, 43: 88, 47: 109, 53: 78, 67: 70,
            83: 83, 89: 91, 97: 138, 103: 83, 107: 83, 113: 86}
    sq = [p for p in structure["c=+1"]["balanced_prime_sources"] if p in hdur]
    anysrc = sorted({x[1] for x in allrows[(1, 1)] if x[2] not in CYCLES[1]} & set(hdur))
    order = sorted(hdur.values())
    structure["proportional_landing_comparison"] = {
        "h_from_Drop-factor-triangle_section_4": Row([[p, hdur[p]] for p in sorted(hdur)]),
        "balanced_square_sources_among_these_primes": sq,
        "their_h": [hdur[p] for p in sq],
        "position_of_their_h_among_17_sorted_values (1 = shortest, ties share the first position)":
            [order.index(hdur[p]) + 1 for p in sq],
        "sources_of_any_nonterminal_square_among_these_primes": anysrc,
    }
    out["structure"] = structure

    # --- controls ---------------------------------------------------------
    controls = {}
    for c in (1, -1):
        table = {}
        for d in range(-6, 7):
            r = ctrl_runs[(c, d)]
            rows = rows_of(r)
            nt = [x for x in rows if x[2] not in CYCLES[c]]
            bal = [x for x in nt if x[5] == x[6]]
            table[str(d)] = {
                "n_max": r["n_max"], "undefined_pairs": r["undefined"], "hits": len(rows),
                "nonterminal_hits": len(nt),
                "nonterminal_hits_by_delta": {str(k): v for k, v in sorted(Counter(x[5] - x[6] for x in nt).items())},
                "balanced_nonterminal_hits": len(bal),
                "balanced_nonterminal_sources": sorted({x[1] for x in bal}),
                "balanced_nonterminal_hits_with_j_at_most_12": sum(1 for x in bal if x[0] <= 12),
                "nonterminal_hits_with_j_at_most_20": sum(1 for x in nt if x[0] <= 20),
            }
        controls["c=%+d" % c] = table
    out["controls_translated_lookup"] = {
        "definition": "T^j(P(n+d)) = P(T^j(n)+d); terminal means T^j(n) lies on a cycle; a, b count odd steps from n and P(n+d)",
        **controls}
    out["squares"] = squares

    sys.stdout.write(dump(out))


if __name__ == "__main__":
    main()
