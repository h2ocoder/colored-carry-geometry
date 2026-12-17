#!/usr/bin/env python3
"""Checker for research/Index-derivative-family.md.

The family D_{a,b}(n) = R(a P(n) + b): P(n) is the n-th prime, R is completely multiplicative with
R(P(n)) = n (so R(2) = 1, R(3) = 2).  The checker

  * compiles experiments/index_derivative_family.cpp into a temporary directory and runs it once
    (tables below 1.6e10: prime bitmap, censuses, random models, drift statistics, fibre counts);
  * recomputes a small range in Python independently of the helper and asserts agreement;
  * asserts the regression anchors of research/Index-derivative-tower.md;
  * evaluates the drift predictions of the note (sections 3 and 4) and the comparisons that were written
    down before any computation (PREDECLARED below);
  * prints one JSON document on stdout (recorded as index_derivative_family_results.json) and progress
    on stderr.

Run:  python3 experiments/index_derivative_family.py > experiments/index_derivative_family_results.json
Standard library and numpy only.  One core, 8 to 11 minutes depending on the load of the machine; the helper
peaks at 1.2 GB and the Python process at 1.1 GB (one after the other, not at the same time).
Development options (they do not change stdout): --save-raw FILE keeps the helper's raw output,
--reuse-raw FILE reads it back instead of running the helper, --oeis DIR runs the literature search of
section 10 on a local copy of the OEIS data and prints the result on stderr.
"""
import json
import math
import os
import resource
import subprocess
import sys
import tempfile
import time

import numpy as np

SOURCE_COMMIT = "e7616ee"
HERE = os.path.dirname(os.path.abspath(__file__))
HELPER_SRC = os.path.join(HERE, "index_derivative_family.cpp")

LIM = 16_000_000_000                 # the helper's tables hold every prime below this
BIG = [(1, 1), (1, -1), (1, 2), (1, -2), (2, 1), (2, -1), (3, 1), (3, -1), (3, 5), (3, -5), (3, 7), (3, -7),
       (5, 1), (5, -1)]              # start bound 10^7
SMALL = [(4, 1), (4, -1), (6, 1), (6, -1), (7, 1), (7, -1), (9, 1), (9, -1), (11, 1), (11, -1), (13, 1),
         (13, -1)]                   # start bound 10^6
EXTRA = [(15, 1), (17, 1), (19, 1), (21, 1), (8, 1)]   # drift only
FAMILY = BIG + SMALL
MODEL_I = [(3, 1), (3, -1), (5, 1), (5, -1)]
NSEED_S, NSEED_I = 40, 40
G2_SEED = 20261217
N_BIG, N_SMALL, N_MODEL = 10_000_000, 1_000_000, 1_000_000
STEP7, STEP8 = 4, 32                 # sampling steps of the drift in the decades (10^6,10^7] and (10^7,10^8]
PY_SIEVE = 1 << 29                   # Python's own prime table
PY_VALUES = 30000                    # D(n) recomputed in Python for n up to this, every map
PY_CENSUS = 2000                     # census recomputed in Python for starts up to this, every map
C2 = 0.6601618158468696              # twin prime constant prod_{q>2} q(q-2)/(q-1)^2
Y_B = 1 << 13                        # model B: local densities up to here, cofactor sum beyond
Y_B2 = 1 << 16                       # the same with another cut, as a check
# exact scans of one cofactor shape (a, k, largest j); for b = +1 and -1.  The last five are scanned to the
# end of the prime table; (2, 11), (2, 13), (5, 62) are the scans of PREDECLARED_SCANS.
SHAPE_SCANS = [(3, 10, 50_000_000), (3, 14, 50_000_000), (5, 12, 50_000_000), (2, 9, 50_000_000),
               (5, 42, 500_000_000), (5, 46, 500_000_000), (5, 62, 500_000_000), (2, 11, 500_000_000),
               (2, 13, 500_000_000)]

PREDECLARED = """\
PREDECLARED (written 17 Dec 2026 before any census, model run or drift measurement of mine; the only data seen
is the pilot table in the brief and the tower note).

Family (fixed): a in {1,2,3,4,5,6,7,9,11,13} with b=+-1; (3,+-5); (3,+-7); (1,+-2).  26 maps.
Convention: D(n) = R(a P(n) + b) for all n >= 1 with a P(n)+b >= 1; if 2a+b < 1 (only (1,-2),(3,-7)) put D(1)=1.
Tower convention (D(1)=1) is run in addition for (3,+-1) only, for the regression anchors.

Start bound: 10^7 for the maps the pilot resolved completely or nearly: (1,+-1),(1,+-2),(2,+-1),(3,+-1),(3,+-5),(3,+-7),(5,+-1).
             10^6 for (4,+-1),(6,+-1),(7,+-1),(9,+-1),(11,+-1),(13,+-1).
Unresolved: a start whose orbit reaches an n with P(n) beyond the prime table, or with a prime factor of a P(n)+b beyond it.
Never cut silently; report the count and the least unresolved start.

G1 comparison: by decade of n (10^(k-1), 10^k], k=1..7 (n>=2), mean of ln(D(n)/n) measured against
  predicted = mean ln(m/n) [exact] - predicted mean L(m), where predicted mean L(m) comes from local densities
  q/(q-1)^2 for primes q not dividing ab, with a cut-off fixed by the exact identity sum e ln q = ln m
  (log-mass conservation).  Report measured - predicted for every map and decade.  No tuning constant.
  A refinement of the top of the tail by cofactors (two-prime heuristic) may be added; if so both are reported.

G3 statistics per map (resolved starts only for shares): K = number of cycles reached; s_max = share of largest
  basin; H = Shannon entropy (bits) of basin shares; longest transient; share of n with D(n)>n; largest value
  visited; unresolved count.
G3 rule: comparison set C = the other maps run to 10^7 with no unresolved start.  3x+-1 is called
  "distinguishable by S" (S in {K, s_max, H, longest transient}) only if BOTH S(3,+1) and S(3,-1) lie strictly
  outside [min_C S, max_C S] on the same side.  Also report the family table sorted by measured mean drift.

G4 models (random maps; seeds 1..n_seeds; hash = splitmix64 of (seed, n, counter)):
  S ("shuffled index"): f(n) = D(n'), n' = round(n * 2^(u/2)), u uniform in (-1,1); n'>=1.
  I ("sieved integer"): f(n) = R(a y + b), y = round(P(n) * 2^(u/2)) redrawn until y>=2 and (y in {2,3,5,7,11,13}
     or gcd(y,30030)=1).
  Same census rules and tables as the real map, starts <= 10^6.
  Maps: model S for the 14 maps with start bound 10^7; model I for (3,+-1),(5,+-1).
  Statistics: primary K, s_max, H; secondary mean transient, longest transient.
  Reading: the real value is "inside" when at least 2.5% of seeds are <= it and at least 2.5% are >= it.
  With many comparisons about 5% are expected outside by chance; report the count.

G5: expected fixed points per decade from the fibre count with window factor 2 (|ln(m'/(aP(n)+b))| <= ln 2),
  weight kappa(m') a / (M_n (2 - 1/2)); compare with the fixed points found, per map and summed over the family.

ADDED BEFORE ANY COMPUTATION (same sitting):
G1 extra, drift only, no census: (a,+1) for a in {15,17,19,21} and (8,+1), to test the predicted sign change
  (critical multiplier).  For the six multipliers with start bound 10^6 the decade (10^6,10^7] of the drift is
  measured on every fourth n.
G2: comparator x(n) = odd integer 2*floor(t/2)+1 with t = P(n) * 2^(u/2), u uniform in (-1,1), one per n <= 10^7,
  seed 20261217; statistic = mean of ln(R(3x+c)/(2R(x))) by decade of n, against mean of ln(DT_c(n)/n) - ln 2.
G5 theory (worked out on paper before any computation): for large n a fixed point needs a P(n)+b = k q with q a
  large prime and k from a finite list; each k has at most one "crossing scale"; expected number per shape
  C_k / |1/ln p - R(k) a /(k ln q)| / (ln p ln q).  To be compared with the fixed points found.
"""

PREDECLARED_SCANS = """\
PREDECLARED SHAPE SCANS (written 17 Dec 2026 after the family results were seen, before these scans were run).
Out of sample (beyond every census bound):
  (2,+-1), k=11 (R=5, k - aR = 1): smooth crossing n ~ 2.0e7, heuristic expected number 1.47 for each sign.
  (5,+-1), k=62 (R=11, k - aR = 7): smooth crossing n ~ 6.3e8, at the end of the table; expected 0.26 each.
  (2,+-1), k=13 (R=6, k - aR = 1): smooth crossing n ~ 4e9, beyond the table: no fixed point expected in the
     scanned range, and the index difference pi((k P(j) - b)/a) - R(k) j should keep one sign there.
In sample: (2,+-1), k=9 (the six fixed points 161928..176780 of (2,+1) have this shape).
"""

CHANGES_AFTER_DATA = [
    "Table limit. The first runs used prime tables below 2.2e9 and 6.4e9; they left many unresolved starts for "
    "a >= 9, so the limit was raised to 1.6e10 (the largest that keeps the run near 1.3 GB and 9 minutes). "
    "Start bounds were not changed.",
    "G1 decade 8. The decade 10^7 < n <= 10^8, sampled on every 32nd n, was added after the first full run. "
    "The predeclared block names decades 1..7 only.",
    "G1 model A. The second-order term (half the curvature of the cut-off curve times the variance of ln m "
    "inside the decade) was in the first version. The continuation of the curve beyond the prime table (needed "
    "only for (6,+-1) in decade 8) was added after the first full run stopped there.",
    "G1 model B. This is the 'refinement by cofactors' the block allows; its form was fixed after seeing data. "
    "The first version took the density of primes near q as 1/ln q and missed the log-mass identity by +0.036 "
    "(cut 2^10) and +0.010 (cut 2^13) for every map; the density was replaced by (1 - 1/(2 sqrt q))/ln q, "
    "which closes the identity to about -0.0007. The cut 2^13 was chosen after cut 2^10 left residuals of "
    "-0.0015 to -0.0022; cut 2^16 is reported as a check. Both models were developed while looking at "
    "decades 4 to 8 of eleven of the maps.",
    "G1 extra maps. Their decade 8 is not measured: prime factors of a P(n) + 1 would pass the table.",
    "G3. A second table with every map at starts <= 10^6 was added (not in the block) so that all 26 maps "
    "can be read on one scale; the predeclared rule is evaluated as written.",
    "G4 seeds. The block fixes no number of seeds ('seeds 1..n_seeds'). A development run used 100 seeds "
    "(model S) and 40 (model I); the recorded run uses 40 and 40 to keep the run time down. With 40 seeds the "
    "predeclared reading 'inside' means: between the least and the largest seed value. An intermediate "
    "version used 20 seeds for model I; there the number of cycles of (3,+1) read 'outside' (real 5, seeds 6 "
    "to 13), with 40 seeds the range is 5 to 14 and it reads 'inside'. That one reading depends on the seed "
    "count.",
    "G4 diagnostic added after seeing that the real maps have fewer cycles than model S: cycles are split "
    "by least member <= 10^4 and > 10^4.",
    "G5. The near-return estimator (the same count read from the image side) and the narrower window "
    "ln 1.1 were added after the fibre count turned out to exceed the fixed points found. The shape scans, "
    "the table of the shapes of the fixed points found, and the closed form c(k)/|k - a R(k)| (the "
    "predeclared expression evaluated at the crossing with pi(x) = x/(ln x - 1)) were added after seeing data.",
    "G5 theorems. The finiteness statement for cycles of a given length and the complete list of fixed "
    "points for a = 3 (section 9) were proved after the data had been seen; the predeclared block has only "
    "the heuristic picture of shapes.",
    "G5 comparison of the two heuristics in decade 7 (window count against shape count against fixed points "
    "found, the ten maps with a >= 2 and census to 10^7) and the dispersion statistic were added after "
    "seeing data.",
    "G5 out-of-sample scans. After the family results were seen, a second block (PREDECLARED_SCANS) was "
    "written before the scans of the shapes k = 11 and 13 for (2,+-1) and k = 62 for (5,+-1) were run.",
    "G5 index paths. The count of the j at which the index difference of a shape is exactly 0 (index_paths) "
    "was added after seeing that the fixed points of one shape come in groups.",
    "G5 theorem for a = 3. It was first written for b = +-1 and fixed points only; the statement about "
    "increases, the maps (3,+-5) and (3,+-7), and the helper's count of increases without a prime half were "
    "added afterwards.",
    "G2. The cut-off model for a general odd integer (fields cut_off_model_*) and the limit of the step were "
    "added after the measured step had been seen; the predeclared statistic is the measured mean.",
    "G1. The mean over 2 <= n <= 10^7 predicted by the two models (mean_over_2_to_1e7) was added last, to "
    "set the models against the anchor of the tower note.",
    "Run time. A full run of an earlier command list took 651 s on a loaded machine. To shorten it the scans "
    "of the shapes k = 22, 26, 34, 38, 46 of (3,+-1) were removed and the in-sample scans were cut at "
    "j = 5e7 instead of the end of the table. The removed and shortened scans had found the fixed points "
    "210 (k = 26) and 270 (k = 46), which the census has, and nothing beyond the census bound.",
]


def log(*args):
    print("[%7.1fs]" % (time.time() - T0), *args, file=sys.stderr, flush=True)


T0 = time.time()


def sig(x, n=6):
    """Round floats to n significant digits, recursively; the printed document must not depend on noise."""
    if isinstance(x, float):
        if x != x or x in (float("inf"), float("-inf")):
            return None
        return float("%.*g" % (n, x))
    if isinstance(x, (np.floating,)):
        return sig(float(x), n)
    if isinstance(x, (np.integer,)):
        return int(x)
    if isinstance(x, dict):
        return {k: sig(v, n) for k, v in x.items()}
    if isinstance(x, (list, tuple)):
        return [sig(v, n) for v in x]
    return x


def key(a, b):
    return "(%d,%+d)" % (a, b)


# -----------------------------------------------------------------------------------------------------
# the helper
# -----------------------------------------------------------------------------------------------------
def build_commands():
    c = [(("wgrid",), "wgrid")]
    for a, b in [(3, 1), (3, -1)]:
        c += [(("tower_table", a, b), "table %d %d %d 1" % (a, b, N_BIG)),
              (("tower_values", a, b), "values 1 %d" % PY_VALUES),
              (("tower_census", a, b), "census %d" % N_BIG)]
    for a, b in BIG:
        c += [(("table", a, b), "table %d %d %d 0" % (a, b, N_BIG)),
              (("values", a, b), "values 1 %d" % PY_VALUES),
              (("census", a, b), "census %d" % N_BIG),
              (("census6", a, b), "census %d" % N_MODEL),
              (("census_small", a, b), "census %d" % PY_CENSUS),
              (("modelS", a, b), "model S %d 1 %d" % (N_MODEL, NSEED_S))]
        if (a, b) in MODEL_I:
            c.append((("modelI", a, b), "model I %d 1 %d" % (N_MODEL, NSEED_I)))
        c.append((("drift8", a, b), "drift %d %d 10000000 100000000 %d" % (a, b, STEP8)))
    for a, b in SMALL:
        c += [(("table", a, b), "table %d %d %d 0" % (a, b, N_SMALL)),
              (("values", a, b), "values 1 %d" % PY_VALUES),
              (("census", a, b), "census %d" % N_SMALL),
              (("census_small", a, b), "census %d" % PY_CENSUS),
              (("drift7", a, b), "drift %d %d 1000000 10000000 %d" % (a, b, STEP7)),
              (("drift8", a, b), "drift %d %d 10000000 100000000 %d" % (a, b, STEP8))]
    for a, b in EXTRA:
        c += [(("table", a, b), "table %d %d %d 0" % (a, b, N_SMALL)),
              (("values", a, b), "values 1 %d" % PY_VALUES),
              (("drift7", a, b), "drift %d %d 1000000 10000000 %d" % (a, b, STEP7))]
    c.append((("g2",), "g2 %d %d" % (N_BIG, G2_SEED)))
    c.append((("fibre",), "fibre %d 693 " % N_SMALL + " ".join("%d %d" % ab for ab in FAMILY)))
    for a, b, n in [(3, 1, 210), (3, -1, 270), (3, -1, 41643)]:
        c.append((("fibre1", a, b, n), "fibre1 %d %d %d 693" % (a, b, n)))
    for a, k, jmax in SHAPE_SCANS:
        for b in (1, -1):
            c.append((("shape", a, b, k), "shape %d %d %d %d" % (a, b, k, jmax)))
    c.append((("nodes8",), "lookup prime " + " ".join(str(n) for n in gauss_nodes(8)[0])))
    c.append((("pi_checks",), "lookup pi 1000000 179424673 1000000000 10000000000"))
    c.append((("R_checks",), "lookup R 7 10 35 49 1024 3874 5198 1503770"))
    return c


def gauss_nodes(k, nodes=16):
    """Gauss-Legendre nodes (as integers n) and weights for the mean over 10^(k-1) < n <= 10^k."""
    lo, hi = 10 ** (k - 1), 10 ** k
    xs, ws = np.polynomial.legendre.leggauss(nodes)
    ns = [int(round(0.5 * (hi - lo) * x + 0.5 * (hi + lo))) for x in xs]
    return ns, [float(w) / 2 for w in ws]


def run_helper(cmds, save_raw=None, reuse_raw=None):
    if reuse_raw:
        raw = open(reuse_raw).read()
        info = {"reused": True}
    else:
        with tempfile.TemporaryDirectory(prefix="index_derivative_family_") as tmp:
            exe = os.path.join(tmp, "helper")
            subprocess.run(["g++", "-O2", "-std=c++17", "-o", exe, HELPER_SRC], check=True)
            log("helper compiled; running %d commands (tables below %.1e)" % (len(cmds), LIM))
            p = subprocess.run([exe, str(LIM)], input="\n".join(c for _, c in cmds) + "\n",
                               stdout=subprocess.PIPE, text=True, check=True)
            raw = p.stdout
        ru = resource.getrusage(resource.RUSAGE_CHILDREN)
        info = {"reused": False, "helper_peak_gb": ru.ru_maxrss / 1048576.0}
        if save_raw:
            open(save_raw, "w").write(raw)
    lines = raw.splitlines()
    assert len(lines) == len(cmds) + 1, (len(lines), len(cmds))
    init = json.loads(lines[0])
    assert init["cmd"] == "init" and init["LIM"] == LIM
    res = {}
    for (tag, _), line in zip(cmds, lines[1:]):
        res[tag] = json.loads(line)
    return init, res, info


# -----------------------------------------------------------------------------------------------------
# Python's own tables (independent of the helper)
# -----------------------------------------------------------------------------------------------------
def py_primes(n):
    sv = np.ones(n // 2, dtype=bool)          # sv[i] <-> 2 i + 1
    sv[0] = False
    for i in range(3, int(n ** 0.5) + 2, 2):
        if sv[i >> 1]:
            sv[(i * i) >> 1::i] = False
    return np.concatenate((np.array([2], dtype=np.int64), 2 * np.flatnonzero(sv).astype(np.int64) + 1))


def py_r_table(m_max, pr):
    """R(m) for m <= m_max by a multiplicative sieve (the helper uses trial division instead)."""
    r = np.ones(m_max + 1, dtype=np.int64)
    top = int(np.searchsorted(pr, m_max, side="right"))
    for i in range(1, top):                   # pr[i] is the (i+1)-th prime
        q = int(pr[i])
        qe = q
        while qe <= m_max:
            r[qe::qe] *= i + 1
            qe *= q
    return r


class PyMap:
    """D_{a,b} in Python: table look-ups below the R table, trial division above it."""

    def __init__(self, pr, rtab):
        self.pr = pr
        self.rtab = rtab
        self.npr = len(pr)
        self.small = [int(q) for q in pr[: int(np.searchsorted(pr, 70000))]]
        self.top = int(pr[-1])

    def R(self, m):
        if m < len(self.rtab):
            return int(self.rtab[m])
        r = 1
        while m % 2 == 0:
            m //= 2
        for i in range(1, len(self.small)):
            q = self.small[i]
            if q * q > m:
                break
            while m % q == 0:
                m //= q
                r *= i + 1
        if m > 1:
            if m > self.top:
                return None                   # beyond Python's table
            j = int(np.searchsorted(self.pr, m))
            if int(self.pr[j]) != m:
                return None                   # a composite cofactor above 70000^2 cannot occur below 4.9e9
            r *= j + 1
        return r

    def D(self, a, b, n, tower=False):
        if n > self.npr:
            return None
        m = a * int(self.pr[n - 1]) + b
        if n == 1 and (tower or m < 1):
            return 1
        return self.R(m)

    def census(self, a, b, ns):
        """Cycle reached by every start <= ns; returns {least member: [length, basin]} and the unresolved count."""
        lab = {}
        cyc = {}
        unres = 0
        for s in range(1, ns + 1):
            path, pos, cur = [], {}, s
            while True:
                if cur in lab:
                    res = lab[cur]
                    break
                if cur in pos:
                    c = path[pos[cur]:]
                    res = min(c)
                    cyc[res] = [len(c), 0]
                    break
                pos[cur] = len(path)
                path.append(cur)
                cur = self.D(a, b, cur)
                if cur is None:
                    res = None
                    break
            for x in path:
                lab[x] = res
            if res is None:
                unres += 1
            else:
                cyc[res][1] += 1
        return cyc, unres


# -----------------------------------------------------------------------------------------------------
# cross-checks of the helper against Python, and the regression anchors
# -----------------------------------------------------------------------------------------------------
def cross_checks(res, pm):
    out = {}
    pr, rtab = pm.pr, pm.rtab
    # (1) D(n) for n <= PY_VALUES, every map, both conventions for (3,+-1)
    nval = 0
    todo = [(("values", a, b), a, b, False) for a, b in FAMILY + EXTRA]
    todo += [(("tower_values", a, b), a, b, True) for a, b in [(3, 1), (3, -1)]]
    for tag, a, b, tower in todo:
        m = a * pr[:PY_VALUES] + b
        mine = rtab[np.maximum(m, 1)].tolist()
        if tower or m[0] < 1:
            mine[0] = 1
        assert res[tag]["v"] == mine, ("values differ", tag)
        nval += PY_VALUES
    out["values_compared"] = nval
    # (2) the census of starts <= PY_CENSUS, every family map
    full, partial = 0, 0
    for a, b in FAMILY:
        cyc, unres = pm.census(a, b, PY_CENSUS)
        h = res[("census_small", a, b)]
        hc = {c["min"]: [c["len"], c["basin"]] for c in h["cycles"]}
        if unres == 0:
            assert h["unres"] == 0 and hc == cyc, ("census differs", a, b)
            full += 1
        else:                                # Python's table is smaller: what it resolves must agree
            assert unres >= h["unres"]
            for mn, (ln_, basin) in cyc.items():
                assert mn in hc and hc[mn][0] == ln_ and hc[mn][1] >= basin, ("census differs", a, b, mn)
            partial += 1
    out["small_census_maps_equal"] = full
    out["small_census_maps_python_table_too_small"] = partial
    # (3) every cycle of the main census, re-walked in Python
    ver, notver, points = 0, 0, 0
    for a, b in FAMILY:
        for c in res[("census", a, b)]["cycles"]:
            n, seq = c["min"], []
            for _ in range(c["len"]):
                seq.append(n)
                n = pm.D(a, b, n)
                if n is None:
                    break
            if n is None:
                notver += 1
                continue
            assert n == c["min"] and len(set(seq)) == c["len"] and seq[:60] == c["members"], ("cycle", a, b, c["min"])
            ver += 1
            points += c["len"]
    out["cycles_rewalked_in_python"] = ver
    out["cycle_points_rewalked"] = points
    out["cycles_beyond_python_table"] = notver
    # (3b) every fixed point reported by a shape scan, where Python's table reaches
    hits = beyond = 0
    for tag in sorted(t for t in res if t[0] == "shape"):
        r = res[tag]
        for n in r["hits"]:
            d = pm.D(r["a"], r["b"], n)
            if d is None:
                beyond += 1
            else:
                assert d == n, ("shape hit is not a fixed point", tag, n)
                hits += 1
    out["shape_scan_fixed_points_confirmed_in_python"] = hits
    out["shape_scan_fixed_points_beyond_python_table"] = beyond
    # (4) R(m) <= pi(m): the exceptions and the cases of equality at composite m, m < len(rtab)
    isp = np.zeros(len(rtab), dtype=np.int64)
    isp[pr[pr < len(rtab)]] = 1
    pim = np.cumsum(isp)
    exc = np.flatnonzero(rtab > pim)
    exc = [int(x) for x in exc if x >= 2]
    assert exc == [35, 49], exc
    eq = np.flatnonzero((rtab == pim) & (isp == 0))
    eq = [int(x) for x in eq if x >= 2]
    out["R_le_pi_checked_below"] = len(rtab)
    out["R_gt_pi_exceptions"] = exc
    out["R_eq_pi_composite"] = eq
    # (5) spot values
    assert res[("pi_checks",)]["v"] == [78498, 10000000, 50847534, 455052511]
    assert res[("R_checks",)]["v"] == [4, 3, 12, 16, 1, 210, 270, 41643]
    return out


def decade_stats(res, a, b):
    """Per-decade drift statistics: the table (every n) and the sampled decades."""
    out = {}
    for d in res[("table", a, b)]["decades"]:
        out[d["k"]] = dict(d, step=1)
    for tag in ("drift7", "drift8"):
        if (tag, a, b) in res:
            r = res[(tag, a, b)]
            for d in r["decades"]:
                assert d["k"] not in out
                out[d["k"]] = dict(d, step=r["step"])
    return out


def anchors(res):
    first = {1: [1, 3, 1, 5, 7, 3, 6, 10, 12, 5, 15, 4], -1: [1, 1, 4, 3, 1, 8, 9, 4, 7, 14, 9, 15]}
    basins = {1: {1: 7086213, 15: 2443819, 27: 162465, 210: 307382, 4592: 121},
              -1: {1: 6047496, 3: 1017643, 7: 584775, 12: 286375, 30: 166264, 57: 1821320, 270: 75746,
                   41643: 381}}
    members = {1: {1: [1], 15: [15, 20, 28, 36, 49, 55, 44, 30, 21], 27: [27, 33], 210: [210], 4592: [4592, 6607]},
               -1: {1: [1], 3: [3, 4], 7: [7, 9], 12: [12, 15], 30: [30, 36], 57: [57, 66, 72], 270: [270],
                    41643: [41643]}}
    up = {1: 724626, -1: 724572}
    mean = {1: -1.4229, -1: -1.4233}
    out = {}
    for c in (1, -1):
        t, cen = res[("tower_table", 3, c)], res[("tower_census", 3, c)]
        assert res[("tower_values", 3, c)]["v"][:12] == first[c]
        got = {x["min"]: x["basin"] for x in cen["cycles"]}
        assert got == basins[c], got
        for x in cen["cycles"]:
            assert sorted(x["members"]) == sorted(members[c][x["min"]])
        assert cen["unres"] == 0 and sum(got.values()) == N_BIG
        n_up = sum(d["up"] for d in t["decades"])
        cnt = sum(d["cnt"] for d in t["decades"])
        mx = sum(d["sx"] for d in t["decades"]) / cnt
        assert cnt == N_BIG - 1 and n_up == up[c], (cnt, n_up)
        assert round(mx, 4) == mean[c], mx
        out["DT%+d" % c] = {"first_12": first[c], "basins": {str(k): v for k, v in got.items()},
                            "count_up_2_to_1e7": n_up, "mean_ln_ratio_2_to_1e7": round(mx, 4),
                            "longest_transient": cen["longest"], "longest_transient_start": cen["longest_start"],
                            "largest_value": cen["max_any"]}
    return out


# -----------------------------------------------------------------------------------------------------
# prime sums and the two drift models (sections 3 and 4 of the note)
# -----------------------------------------------------------------------------------------------------
SMALL_P = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]


def w_small(q):
    return math.log(q / (SMALL_P.index(q) + 1))


def primes_of(n):
    return [q for q in SMALL_P if n % q == 0]


def excluded(a, b):
    ex = primes_of(a * abs(b))
    t = a * abs(b)
    for q in ex:
        while t % q == 0:
            t //= q
    assert t == 1
    return ex


def e_w(a, b):
    """sum over q | ab of w(q) q/(q-1)^2: the local mean of L that the map does not pay."""
    return sum(w_small(q) * q / (q - 1) ** 2 for q in excluded(a, b))


def e_mass(a, b):
    return sum(math.log(q) * q / (q - 1) ** 2 for q in excluded(a, b))


class PrimeSums:
    """S1(z) = sum_{q <= z} w(q) q/(q-1)^2, S2(z) = sum_{q <= z} ln q * q/(q-1)^2 and pi(z) on z = 2^(j/8).

    Up to the table limit the values come from the helper (checked against Python below 2^28).  Beyond it the
    curve is continued with d pi = (1 - 1/(2 sqrt t)) dt / ln t (prime number theorem with the Riemann term);
    only model A for (6,+-1) in decade 8 and the extrapolations of section 5 use the continuation.
    """

    def __init__(self, wg, jmax=8 * 400):
        arr = np.array(wg["grid"], dtype=float)
        j = arr[:, 0]
        z = np.where(j >= 0, 2.0 ** (j / 8.0), float(wg["top"]))
        self.j_of = {int(jj): i for i, jj in enumerate(j)}
        self.S3t, self.S4t = arr[:, 4].copy(), arr[:, 5].copy()   # sum w(q)/(q-1), sum ln q/(q-1): integers
        pi, s1, s2 = list(arr[:, 1]), list(arr[:, 2]), list(arr[:, 3])
        zs = list(z)
        self.n_table = len(zs)
        u, p, a1, a2 = math.log(zs[-1]), pi[-1], s1[-1], s2[-1]
        jn = int(math.floor(8 * math.log2(zs[-1]))) + 1
        sub = 16
        while jn <= jmax:
            u1 = jn * math.log(2.0) / 8
            du = (u1 - u) / sub
            for i in range(sub):
                um = u + (i + 0.5) * du
                # d pi = (1 - 1/(2 sqrt t)) t du / u ; the sums take d pi / t
                dens = (1.0 - 0.5 * math.exp(-0.5 * um)) / um * du      # = d pi / t
                dp = dens * math.exp(um)
                wm = um - math.log(p + 0.5 * dp)
                a1 += wm * dens
                a2 += um * dens
                p += dp
            u = u1
            zs.append(math.exp(u1)); pi.append(p); s1.append(a1); s2.append(a2)
            jn += 1
        self.lnz = np.log(np.array(zs))
        self.pi = np.array(pi)
        self.lnpi = np.log(self.pi)
        self.S1 = np.array(s1)
        self.S2 = np.array(s2)

    def at(self, arr, z):
        return float(np.interp(math.log(z), self.lnz, arr))

    def w(self, q):
        lq = np.log(q)
        return lq - np.interp(lq, self.lnz, self.lnpi)

    def curve(self, a, b):
        """The cut-off curve of the map: (log-mass, local mean of L) as the cut z grows; primes | ab removed."""
        mass, s1 = self.S2.copy(), self.S1.copy()
        for q in excluded(a, b):
            sel = self.lnz >= math.log(q) - 1e-12
            mass[sel] -= math.log(q) * q / (q - 1) ** 2
            s1[sel] -= w_small(q) * q / (q - 1) ** 2
        keep = np.concatenate(([True], np.diff(mass) > 1e-12))
        return mass[keep], s1[keep], self.lnz[keep]

    def model_a(self, a, b, mu, var):
        """Mean of L predicted with the sharp cut-off: Lambda(mu) + Lambda''(mu) var / 2; also ln z*."""
        mass, s1, lnz = self.curve(a, b)
        f = lambda t: float(np.interp(t, mass, s1))
        h = 0.25
        d2 = (f(mu + h) - 2 * f(mu) + f(mu - h)) / h ** 2
        return f(mu) + 0.5 * d2 * var, float(np.interp(mu, mass, lnz))


def cofactor_h(kmax, pr):
    """h(k) = prod over odd primes l | k of (l-1)/(l-2), k <= kmax."""
    h = np.ones(kmax + 1)
    for q in pr[1:int(np.searchsorted(pr, kmax, side="right"))]:
        q = int(q)
        h[q::q] *= (q - 1.0) / (q - 2.0)
    return h


def model_b(ps, hk, a, b, y, p_nodes, weights):
    """Mean of L: local densities for q <= y, and for q > y the sum over cofactors k = m/q of
    (c(k)/k) (1 - 1/(2 sqrt q)) w(q)/ln q, c(k) the Bateman-Horn constant of the pair (p, (a p + b)/k).
    Returns (mean L, predicted log-mass minus mean ln m)."""
    ex = excluded(a, b)
    jy = ps.j_of[8 * int(round(math.log2(y)))]
    s_y = ps.S1[jy] - sum(w_small(q) * q / (q - 1) ** 2 for q in ex)
    m_y = ps.S2[jy] - sum(math.log(q) * q / (q - 1) ** 2 for q in ex)
    kmax = int((a * max(p_nodes) + b) / y) + 1
    c = hk[:kmax + 1].copy()
    for q in ex:
        c[q::q] = 0.0                         # k is prime to a b
    if (a * b) % 2:
        c[1::2] = 0.0                         # a b odd: m is even, so k is even
    c[0] = 0.0
    fab = 2 * C2
    for q in ex:
        if q > 2:
            fab *= (q - 1.0) / (q - 2.0)
    kk = np.flatnonzero(c)
    ck = fab * c[kk] / kk
    kkf = kk.astype(float)
    L = mass = lnm = 0.0
    for p, wt in zip(p_nodes, weights):
        M = float(a * p + b)
        n_sel = int(np.searchsorted(kkf, M / y, side="left"))      # q = M/k > y
        q = M / kkf[:n_sel]
        lq = np.log(q)
        dens = ck[:n_sel] * (1.0 - 0.5 / np.sqrt(q))
        g = 1.0 - np.interp(lq, ps.lnz, ps.lnpi) / lq               # w(q)/ln q
        L += wt * (s_y + float(np.sum(dens * g)))
        mass += wt * (m_y + float(np.sum(dens)))
        lnm += wt * math.log(M)
    return L, mass - lnm


def mean_se(d):
    c = d["cnt"]
    mx = d["sx"] / c
    return mx, math.sqrt(max(d["sxx"] / c - mx * mx, 0.0) / c)


def g1(res, ps, pr, hk, p_nodes8, py_s1):
    """Section 4.3: measured mean of ln(D(n)/n) by decade against models A and B, every map."""
    out = {}
    nodes = {}
    for k in range(3, 9):
        ns, ws = gauss_nodes(k)
        nodes[k] = ([int(pr[n - 1]) for n in ns] if k <= 7 else list(p_nodes8), ws, ns)
    maps = {}
    worst = {"A": {}, "B": {}}
    for a, b in FAMILY + EXTRA:
        st = decade_stats(res, a, b)
        rows = []
        for k in sorted(st):
            d = st[k]
            c = d["cnt"]
            assert d["unres"] == 0, ("unresolved factor in the drift statistics", a, b, k)
            mx, se = mean_se(d)
            mlm, mL, mu = d["slm"] / c, d["sL"] / c, d["slnm"] / c
            var = d["slnm2"] / c - mu * mu
            assert abs(mx - (mlm - mL)) < 1e-9          # the identity ln(D/n) = ln(m/n) - L(m)
            la, lnz = ps.model_a(a, b, mu, var)
            row = {"decade": k, "step": d["step"], "count": c, "mean": mx, "se": se, "share_up": d["up"] / c,
                   "mean_ln_m_over_n": mlm, "mean_L": mL, "A_pred": mlm - la, "A_resid": mx - (mlm - la),
                   "A_cut_ln_z": lnz, "A_cut_beyond_table": bool(lnz > math.log(LIM))}
            if (a, b) in FAMILY:
                worst["A"][k] = max(worst["A"].get(k, 0.0), abs(row["A_resid"]))
            if k >= 6:
                lb, gap = model_b(ps, hk, a, b, Y_B, nodes[k][0], nodes[k][1])
                row.update({"B_pred": mlm - lb, "B_resid": mx - (mlm - lb), "B_mass_gap": gap})
                if (a, b) in FAMILY:
                    worst["B"][k] = max(worst["B"].get(k, 0.0), abs(row["B_resid"]))
                if k >= 7:
                    lb2, gap2 = model_b(ps, hk, a, b, Y_B2, nodes[k][0], nodes[k][1])
                    row.update({"B2_resid": mx - (mlm - lb2), "B2_mass_gap": gap2})
            rows.append(row)
        maps[key(a, b)] = rows
        log("G1 %s done" % key(a, b))
    out["by_map"] = maps
    # the anchor of the tower note, mean over 2 <= n <= 10^7, as the models give it
    anchor = {}
    for b in (1, -1):
        rows = [r for r in maps[key(3, b)] if r["decade"] <= 7]
        tot = sum(r["count"] for r in rows)
        assert tot == N_BIG - 1
        anchor[key(3, b)] = {
            "measured": sum(r["count"] * r["mean"] for r in rows) / tot,
            "model_A": sum(r["count"] * r["A_pred"] for r in rows) / tot,
            "model_B_in_decades_6_7_measured_below": sum(r["count"] * r.get("B_pred", r["mean"]) for r in rows) / tot}
    out["mean_over_2_to_1e7"] = anchor
    out["largest_abs_residual_family_A"] = {str(k): v for k, v in sorted(worst["A"].items())}
    out["largest_abs_residual_family_B"] = {str(k): v for k, v in sorted(worst["B"].items())}
    for k in (6, 7, 8):
        assert worst["B"][k] < 0.004 and worst["A"][k] < 0.012, (k, worst["A"][k], worst["B"][k])

    # where the mean of L comes from: prime ranges, decade 7, measured against the local densities
    edges = [2, 3, 5, 7, 11, 1e2, 1e3, 1e4, 1e5, 1e6, 1e7, 1e8, 1e9, 1e10, 1e11]
    ranges = {}
    for a, b in [(3, 1), (3, -1), (5, 1), (2, 1), (13, 1)]:
        d = decade_stats(res, a, b)[7]
        ex = excluded(a, b)
        rows = []
        for i in range(12):
            lo, hi = edges[i], edges[i + 1]
            if hi <= 1e8:
                loc = py_s1(hi) - py_s1(lo)
            else:
                loc = ps.at(ps.S1, hi) - ps.at(ps.S1, lo)
            loc -= sum(w_small(q) * q / (q - 1) ** 2 for q in ex if lo <= q < hi)
            rows.append({"from": lo, "to": hi, "measured": d["wsum"][i] / d["cnt"], "local_density": loc,
                         "measured_log_mass": d["mass"][i] / d["cnt"]})
        ranges[key(a, b)] = rows
    out["prime_ranges_decade_7"] = ranges

    # constants of the asymptotic form
    kap, c2m = {}, {}
    for e in (16, 20, 24, 28, 32):
        i = ps.j_of[8 * e]
        u = ps.lnz[i]
        kap["2^%d" % e] = ps.S1[i] - 0.5 * math.log(u) ** 2 - 1 / u - 0.75 / u ** 2
        c2m["2^%d" % e] = ps.S2[i] - u
    i = ps.n_table - 1
    u = ps.lnz[i]
    kappa = ps.S1[i] - 0.5 * math.log(u) ** 2 - 1 / u - 0.75 / u ** 2
    cmass = ps.S2[i] - u
    kap["table_top"], c2m["table_top"] = kappa, cmass
    out["kappa_estimates"] = kap
    out["mass_constant_estimates"] = c2m

    # the shape of the drift curve: measured decade means against three closed forms, map by map
    def closed_form(a, b, lnp, wp):
        u = math.log(a) + lnp - cmass + e_mass(a, b)
        return math.log(a) + wp - (0.5 * math.log(u) ** 2 + kappa + 1 / u + 0.75 / u ** 2) + e_w(a, b)

    shape = {}
    for a, b in [(3, 1), (3, -1), (5, 1), (1, 1), (2, 1), (13, 1)]:
        st = decade_stats(res, a, b)
        rows = []
        for k in range(3, 9):
            pn, ws, ns = nodes[k]
            pilot = sum(w * (math.log(a) + math.log(math.log(n)) - 0.5 * math.log(math.log(n)) ** 2)
                        for n, w in zip(ns, ws))
            f0 = sum(w * (math.log(a) + math.log(p / n) - 0.5 * math.log(math.log(p)) ** 2 - kappa + e_w(a, b))
                     for p, n, w in zip(pn, ns, ws))
            f1 = sum(w * closed_form(a, b, math.log(p), math.log(p / n)) for p, n, w in zip(pn, ns, ws))
            mx = mean_se(st[k])[0]
            rows.append({"decade": k, "measured": mx, "minus_pilot_guess": mx - pilot,
                         "minus_leading_form": mx - f0, "minus_closed_form": mx - f1})
        shape[key(a, b)] = rows
    out["curve_shape"] = shape
    out["closed_form"] = closed_form
    out["kappa"], out["mass_constant"] = kappa, cmass
    return out


def lnp_of_n(lnn):
    """ln P(n) from ln n by p / pi(p) = ln p - 1 - 1/ln p - 3/ln^2 p (asymptotic series), for large n."""
    u = lnn + math.log(lnn)
    for _ in range(200):
        u = lnn + math.log(u - 1 - 1 / u - 3 / u ** 2)
    return u


def critical(res, g1out, ps, pr, p_nodes8):
    """Section 5: where the sign of the mean drift changes."""
    out = {}
    cf = g1out["closed_form"]
    meas = []
    for a, b in sorted(FAMILY + EXTRA):
        st = decade_stats(res, a, b)
        row = {"map": key(a, b), "e_w": e_w(a, b)}
        for k in (5, 6, 7, 8):
            if k in st:
                row["decade_%d" % k] = mean_se(st[k])[0]
        meas.append(row)
    out["measured"] = meas
    # model A for multipliers that were not measured, decade 7 (mean over the decade by Gauss nodes)
    ns, ws = gauss_nodes(7)
    pn = [int(pr[n - 1]) for n in ns]
    mu0 = sum(w * math.log(p) for p, w in zip(pn, ws))
    var0 = sum(w * math.log(p) ** 2 for p, w in zip(pn, ws)) - mu0 ** 2
    w0 = sum(w * math.log(p / n) for p, n, w in zip(pn, ns, ws))
    pred = []
    for a in list(range(2, 34)):
        la, _ = ps.model_a(a, 1, math.log(a) + mu0, var0)
        pred.append({"a": a, "model_A_decade_7": math.log(a) + w0 - la})
    out["model_A_decade_7_b_plus_1"] = pred
    out["least_odd_a_with_positive_predicted_drift_decade_7"] = min(
        r["a"] for r in pred if r["a"] % 2 and r["a"] > 1 and r["model_A_decade_7"] > 0)
    out["least_even_a_with_positive_predicted_drift_decade_7"] = min(
        r["a"] for r in pred if r["a"] % 2 == 0 and r["model_A_decade_7"] > 0)
    # the closed form at n = 10^k: sign changes with the scale
    scales = [7, 8, 10, 15, 20, 30, 50, 100, 200, 500, 1000, 3000, 10000]
    table = []
    for a, b in [(3, 1), (4, 1), (5, 1), (6, 1), (7, 1), (9, 1), (11, 1), (13, 1), (15, 1), (17, 1), (19, 1),
                 (21, 1), (8, 1), (12, 1), (30, 1), (210, 1)]:
        row = {"map": key(a, b)}
        last_pos = None
        for k in scales:
            lnn = k * math.log(10)
            lnp = lnp_of_n(lnn)
            v = cf(a, b, lnp, lnp - lnn)
            row["1e%d" % k] = v
        # the largest k (in steps of 0.01) at which the closed form is still positive, if any above 7
        kk = 7.0
        while kk < 20000:
            lnn = kk * math.log(10)
            lnp = lnp_of_n(lnn)
            if cf(a, b, lnp, lnp - lnn) > 0:
                last_pos = kk
            kk = kk * 1.002 + 0.001
        row["log10_n_where_drift_turns_negative"] = last_pos
        table.append(row)
    out["closed_form_by_scale"] = table
    return out


def g2(res, ps):
    """Section 6: the same step from a general odd integer of the size of P(n)."""
    r = res[("g2",)]
    rows = []
    for d in r["decades"]:
        k, c = d["k"], d["cnt"]
        if c == 0:
            continue
        row = {"decade": k, "count": c}
        for sgn, nm in ((1, "plus"), (-1, "minus")):
            m = d["s_" + nm] / c
            se = math.sqrt(max(d["ss_" + nm] / c - m * m, 0.0) / c)
            t = decade_stats(res, 3, sgn)[k]
            tc = t["cnt"]
            row[nm] = {"odd_x_step": m, "odd_x_step_se": se, "mean_L_3x": d["sL_" + nm] / c,
                       "prime_step": t["sx"] / tc - math.log(2), "mean_L_3p": t["sL"] / tc}
        row["mean_L_x"] = d["sLx"] / c
        row["mean_w_p"] = d["swp"] / c
        row["mean_ln_x"] = d["slnx"] / c
        rows.append(row)
    # the same sharp cut-off for integers: x odd has E v_q = 1/(q-1) for odd q; 3x + c has E v_2 = 2, no 3
    m_int, s_int = ps.S4t - math.log(2), ps.S3t - math.log(2)
    m_3x = ps.S4t + math.log(2) - math.log(3) / 2
    s_3x = ps.S3t + math.log(2) - w_small(3) / 2
    k1, k3 = np.concatenate(([True], np.diff(m_int) > 1e-12)), np.concatenate(([True], np.diff(m_3x) > 1e-12))
    for row in rows:
        mu = row["mean_ln_x"]
        lx = float(np.interp(mu, m_int[k1], s_int[k1]))
        l3 = float(np.interp(mu + math.log(3), m_3x[k3], s_3x[k3]))
        row["cut_off_model_L_x"] = lx
        row["cut_off_model_L_3x"] = l3
        row["cut_off_model_odd_x_step"] = math.log(1.5) - l3 + lx
    limit = 1.5 * math.log(1.5) - 2 * math.log(2)
    return {"rows": rows, "limit_of_the_odd_x_step": limit}


def census_row(res, a, b, tag):
    cen = res[(tag, a, b)]
    ns = cen["NS"]
    st = decade_stats(res, a, b)
    ks = [k for k in st if 10 ** k <= ns]
    cnt = sum(st[k]["cnt"] for k in ks)
    assert cnt == ns - 1
    return {"map": key(a, b), "starts": ns, "cycles": cen["ncyc"], "unresolved": cen["unres"],
            "least_unresolved": cen["least_unres"] if cen["unres"] else None,
            "s_max": cen["smax"], "entropy_bits": cen["entropy"], "longest_transient": cen["longest"],
            "longest_transient_start": cen["longest_start"], "mean_transient": cen["mean_trans"],
            "share_up": sum(st[k]["up"] for k in ks) / cnt, "mean_drift": sum(st[k]["sx"] for k in ks) / cnt,
            "largest_value_on_resolved_orbits": cen["max_resolved"], "largest_value_met": cen["max_any"],
            "fixed_points": [c["min"] for c in cen["cycles"] if c["len"] == 1],
            "cycle_lengths": sorted(c["len"] for c in cen["cycles"]),
            "cycles_list": [{"length": c["len"], "least": c["min"], "largest": c["max"], "basin": c["basin"],
                             "longest_transient": c["longest"], "members": c["members"][:12]}
                            for c in cen["cycles"]]}


def g3(res):
    """Section 7: the census of the family and the predeclared rule."""
    out = {}
    rows = [census_row(res, a, b, "census") for a, b in FAMILY]
    out["predeclared_bounds_sorted_by_drift"] = sorted(rows, key=lambda r: r["mean_drift"])
    six = [census_row(res, a, b, "census6" if (a, b) in BIG else "census") for a, b in FAMILY]
    for r in six:
        del r["cycles_list"]
    out["all_maps_starts_1e6_sorted_by_drift"] = sorted(six, key=lambda r: r["mean_drift"])
    by = {r["map"]: r for r in rows}
    comp = [key(a, b) for a, b in BIG if a != 3 or abs(b) != 1]
    comp = [m for m in comp if by[m]["unresolved"] == 0]
    rule = {"comparison_set": comp}
    for stat in ("cycles", "s_max", "entropy_bits", "longest_transient"):
        vals = [by[m][stat] for m in comp]
        lo, hi = min(vals), max(vals)
        x, y = by[key(3, 1)][stat], by[key(3, -1)][stat]
        rule[stat] = {"3x+1": x, "3x-1": y, "min_C": lo, "max_C": hi,
                      "distinguishable": bool((x < lo and y < lo) or (x > hi and y > hi))}
    out["predeclared_rule"] = rule
    # the same rule without the a = 1 maps, whose behaviour is forced (section 2): not predeclared
    comp2 = [m for m in comp if not m.startswith("(1,")]
    rule2 = {"comparison_set": comp2}
    for stat in ("cycles", "s_max", "entropy_bits", "longest_transient"):
        vals = [by[m][stat] for m in comp2]
        lo, hi = min(vals), max(vals)
        x, y = by[key(3, 1)][stat], by[key(3, -1)][stat]
        rule2[stat] = {"min_C": lo, "max_C": hi,
                       "distinguishable": bool((x < lo and y < lo) or (x > hi and y > hi))}
    out["rule_without_a_equal_1_not_predeclared"] = rule2
    return out


def g4(res):
    """Section 8: the random models against the real maps, starts <= 10^6."""
    out = {"seeds_S": NSEED_S, "seeds_I": NSEED_I}
    stats = [("ncyc", "cycles"), ("smax", "s_max"), ("entropy", "entropy_bits"), ("mean_trans", "mean_transient"),
             ("longest", "longest_transient")]
    primary = ("cycles", "s_max", "entropy_bits")
    tally = {"S": [0, 0], "I": [0, 0], "S_secondary": [0, 0], "I_secondary": [0, 0],
             "S_without_a_equal_1": [0, 0]}
    rows = []
    for kind, maps in (("S", BIG), ("I", MODEL_I)):
        for a, b in maps:
            real = res[("census6", a, b)]
            runs = res[("model" + kind, a, b)]["runs"]
            n = len(runs)
            need = max(1, math.ceil(0.025 * n))
            row = {"model": kind, "map": key(a, b), "seeds": n,
                   "seeds_with_unresolved_starts": sum(1 for r in runs if r["unres"] > 0),
                   "largest_unresolved_count": max(r["unres"] for r in runs)}
            for f, name in stats:
                vals = sorted(r[f] for r in runs)
                rv = real[f]
                le = sum(1 for v in vals if v <= rv)
                ge = sum(1 for v in vals if v >= rv)
                inside = le >= need and ge >= need
                row[name] = {"real": rv, "model_min": vals[0], "model_median": vals[n // 2], "model_max": vals[-1],
                             "model_mean": sum(vals) / n, "seeds_le_real": le, "seeds_ge_real": ge,
                             "inside": bool(inside)}
                t = tally[kind if name in primary else kind + "_secondary"]
                t[0] += 1
                t[1] += 0 if inside else 1
                if kind == "S" and a != 1 and name in primary:
                    tally["S_without_a_equal_1"][0] += 1
                    tally["S_without_a_equal_1"][1] += 0 if inside else 1
            st = decade_stats(res, a, b)
            cnt = sum(st[k]["cnt"] for k in range(1, 7))
            row["mean_drift_real"] = sum(st[k]["sx"] for k in range(1, 7)) / cnt
            row["mean_drift_model"] = sum(r["mean_x"] for r in runs) / n
            row["share_up_real"] = sum(st[k]["up"] for k in range(1, 7)) / cnt
            row["share_up_model"] = sum(r["share_up"] for r in runs) / n
            # diagnostic added after seeing the data: cycles with least member <= 10^4 and above
            rn = sum(1 for c in real["cycles"] if c["min"] <= 10000)
            row["cycles_least_member_le_1e4"] = {"real": rn, "model_mean": sum(
                sum(1 for m in r["cycle_min"] if m <= 10000) for r in runs) / n}
            row["cycles_least_member_gt_1e4"] = {"real": real["ncyc"] - rn, "model_mean": sum(
                sum(1 for m in r["cycle_min"] if m > 10000) for r in runs) / n}
            rows.append(row)
    out["rows"] = rows
    out["comparisons_and_outside"] = {k: {"comparisons": v[0], "outside": v[1]} for k, v in tally.items()}
    return out


def smooth_crossing(a, k, rho):
    """ln p at which rho * pi(a p / k) = pi(p) when pi(x) = x/(ln x - 1); None when there is none."""
    if k == rho * a:
        return None
    v = 1.0 + math.log(k / a) * k / (k - rho * a)
    return v if v > 0 else None


def g5(res, ps, pm, hk):
    """Section 9: fixed points expected and found."""
    out = {}
    fib = res[("fibre",)]
    fm = {(m["a"], m["b"]): m for m in fib["maps"]}
    out["window"] = "ln 2"
    out["factorisations_listed_by_decade"] = fib["factorisations"][:6]
    rows, tot_exp, tot_found, tot_near = [], [0.0] * 6, [0] * 6, [0.0] * 6
    for a, b in FAMILY:
        st = decade_stats(res, a, b)
        exp = fm[(a, b)]["expected"][:6]
        found = [st[k]["eq"] for k in range(1, 7)]
        near1 = [st[k]["e1"] * st[k]["step"] for k in sorted(st)]
        near2 = [st[k]["e2"] * st[k]["step"] for k in sorted(st)]
        rows.append({"map": key(a, b), "fibre_expected_by_decade": exp, "fibre_members_in_window": fm[(a, b)]["members"][:6],
                     "found_by_decade": found + [st[k]["eq"] for k in sorted(st) if k == 7 and st[k]["step"] == 1],
                     "near_return_expected_window_ln2": near1, "near_return_expected_window_ln1.1": near2,
                     "fibre_expected_total_to_1e6": sum(exp), "found_total_to_1e6": sum(found)})
        if a != 1:
            for i in range(6):
                tot_exp[i] += exp[i]
                tot_found[i] += found[i]
                tot_near[i] += near1[i]
    out["by_map"] = rows
    disp = sum((r["found_total_to_1e6"] - r["fibre_expected_total_to_1e6"]) ** 2 / r["fibre_expected_total_to_1e6"]
               for r in rows if not r["map"].startswith("(1,"))
    out["family_without_a_equal_1"] = {"fibre_expected_by_decade": tot_exp, "found_by_decade": tot_found,
                                        "near_return_expected_by_decade": tot_near,
                                        "fibre_expected_total": sum(tot_exp), "found_total": sum(tot_found),
                                        "maps": sum(1 for r in rows if not r["map"].startswith("(1,")),
                                        "pearson_dispersion_of_map_totals": disp}
    out["single_n"] = []
    for (a, b, n) in [(3, 1, 210), (3, -1, 270), (3, -1, 41643)]:
        r = res[("fibre1", a, b, n)]
        out["single_n"].append({"map": key(a, b), "n": n, "M": r["M"], "admissible_fibre_members_in_window": r["members"],
                                "expected": r["expected"], "members": [x["m"] for x in r["list"] if x]})

    # shapes: m = k q with q the largest prime factor.  For every fixed point found: its shape.
    def c_of(a, b, k):
        if math.gcd(k, a * abs(b)) != 1 or (k * a * b) % 2:
            return 0.0
        f = 2 * C2 * hk[k]
        for q in excluded(a, b):
            if q > 2:
                f *= (q - 1.0) / (q - 2.0)
        return f

    def n_of_lnp(v):
        return math.exp(v) / (v - 1.0)

    fps = []
    for a, b in FAMILY:
        for c in res[("census", a, b)]["cycles"]:
            if c["len"] != 1 or c["min"] == 1:
                continue
            n = c["min"]
            p = int(pm.pr[n - 1])
            m = a * p + b
            t, q = m, 1
            for s in pm.small:
                if s * s > t:
                    break
                while t % s == 0:
                    t //= s
                    q = s
            if t > 1:
                q = t
            k = m // q
            rho = pm.R(k)
            assert rho * pm.R(q) == n
            v = smooth_crossing(a, k, rho)
            fps.append({"map": key(a, b), "n": n, "m": m, "k": k, "q": q, "R_k": rho,
                        "q_above_sqrt_m": bool(q * q > m), "k_minus_a_R_k": k - a * rho,
                        "expected_for_shape": (c_of(a, b, k) / abs(k - a * rho)) if k != a * rho else None,
                        "smooth_crossing_n": n_of_lnp(v) if v and v > 1.5 else None})
    out["fixed_points_found_and_their_shapes"] = fps

    # all shapes k <= 10^6 with a crossing at which q > k (q is then the largest prime factor by far)
    kmax = 1_000_000
    ks = np.arange(kmax + 1)
    shp = []
    for a, b in FAMILY:
        if a == 1:
            continue
        rho = pm.rtab[: kmax + 1].astype(float)
        adm = np.ones(kmax + 1, dtype=bool)
        adm[:2] = False
        if a % 2 == 1 and b % 2:
            adm[1::2] = False
            adm[1] = False
        else:
            adm[1] = True                      # k = 1: m itself prime
        for q in excluded(a, b):
            adm[q::q] = False
        fab = 2 * C2
        for q in excluded(a, b):
            if q > 2:
                fab *= (q - 1.0) / (q - 2.0)
        den = ks - a * rho
        ok = adm & (den != 0)
        with np.errstate(divide="ignore", invalid="ignore"):
            lnp = 1.0 + np.log(np.maximum(ks, 1) / a) * ks / den
            lnq = lnp - np.log(np.maximum(ks, 1) / a)
            ek = fab * hk[: kmax + 1] / np.abs(den)
        ok &= (lnp > 2.0) & (lnq > np.log(np.maximum(ks, 2)))
        idx = np.flatnonzero(ok)
        lnn = lnp[idx] - np.log(lnp[idx] - 1.0)
        dec = np.ceil(lnn / math.log(10)).astype(int)
        byd = [float(np.sum(ek[idx][dec == d])) for d in range(1, 9)]
        far = [(float(lnn[i] / math.log(10)), int(idx[i]), float(ek[idx[i]])) for i in range(len(idx)) if dec[i] > 8]
        far.sort()
        found_big_q = [0] * 8
        for f in fps:
            if f["map"] == key(a, b) and f["q_above_sqrt_m"]:
                found_big_q[len(str(f["n"] - 1)) - 1 if f["n"] > 1 else 0] += 1
        shp.append({"map": key(a, b), "expected_by_decade_of_crossing": byd, "found_with_q_above_sqrt_m_by_decade": found_big_q,
                    "expected_beyond_1e8": sum(x[2] for x in far), "shapes_beyond_1e8": [
                        {"k": x[1], "log10_n_of_crossing": x[0], "expected": x[2]} for x in far][:12],
                    "number_of_shapes_beyond_1e8": len(far)})
    out["shapes_with_k_up_to_1e6"] = shp
    # decade 7 (10^6 < n <= 10^7), the ten maps with a >= 2 and census to 10^7: the two heuristics and the count
    ten = [key(a, b) for a, b in BIG if a != 1]
    bym = {r["map"]: r for r in rows}
    bys = {r["map"]: r for r in shp}
    out["decade_7_ten_maps"] = {
        "maps": ten,
        "found": sum(bym[m]["found_by_decade"][6] for m in ten),
        "window_expected": sum(bym[m]["near_return_expected_window_ln2"][6] for m in ten),
        "shape_expected": sum(bys[m]["expected_by_decade_of_crossing"][6] for m in ten)}
    out["decades_1_to_6_all_22_maps"] = {
        "found": sum(tot_found), "found_with_q_above_sqrt_m": sum(sum(r["found_with_q_above_sqrt_m_by_decade"][:6]) for r in shp),
        "window_expected": sum(tot_exp),
        "shape_expected": sum(sum(r["expected_by_decade_of_crossing"][:6]) for r in shp)}
    # the index difference Delta(j) = pi((k P(j) - b)/a) - R(k) j of a shape, in Python: how often it is 0
    paths = []
    for a, b, k, jmax in [(3, 1, 10, 100_000), (3, -1, 10, 100_000), (3, 1, 14, 100_000), (3, -1, 14, 100_000),
                          (2, 1, 9, 400_000), (2, -1, 9, 400_000), (2, 1, 11, 5_000_000), (2, -1, 11, 5_000_000)]:
        rho = pm.R(k)
        qj = pm.pr[:jmax]
        t = (k * qj - b) // a
        assert int(t[-1]) < int(pm.pr[-1])
        dl = np.searchsorted(pm.pr, t, side="right") - rho * np.arange(1, jmax + 1)
        zeros = np.flatnonzero(dl == 0) + 1
        near = [int(np.count_nonzero(dl == lv)) for lv in range(-20, 21)]
        v = smooth_crossing(a, k, rho)
        lq = v - math.log(k / a)
        paths.append({"map": key(a, b), "k": k, "j_up_to": jmax, "visits_to_0": len(zeros),
                      "first_and_last_j_at_0": [int(zeros[0]), int(zeros[-1])] if len(zeros) else None,
                      "mean_visits_levels_-20_to_20": sum(near) / 41.0,
                      "smooth_visits_per_level": (lq - 1) * v / (rho * abs(math.log(k / a))),
                      "chance_both_prime_at_crossing": c_of(a, b, k) / (a * v),
                      "last_j_with_negative_difference": int(np.flatnonzero(dl < 0)[-1]) + 1})
    out["index_paths"] = paths
    out["shape_scans"] = []
    for tag in sorted(t for t in res if t[0] == "shape"):
        r = res[tag]
        v = smooth_crossing(r["a"], r["k"], r["rho"])
        out["shape_scans"].append({"map": key(r["a"], r["b"]), "k": r["k"], "R_k": r["rho"], "fixed_points": r["hits"],
                                   "predeclared_out_of_sample": bool((r["a"], r["k"]) in ((2, 11), (2, 13), (5, 62))),
                                   "j_scanned": r["scanned_j"], "n_scanned": r["scanned_j"] * r["rho"],
                                   "both_prime": r["t_prime"], "first_j_index_above": r["first_j_with_pi_above"],
                                   "last_j_index_below": r["last_j_with_pi_below"],
                                   "expected": c_of(r["a"], r["b"], r["k"]) / abs(r["k"] - r["a"] * r["rho"]),
                                   "smooth_crossing_n": n_of_lnp(v) if v and v > 1.5 else None})
    return out


def fixed_point_theorem(res, pm):
    """Section 9.4: the finite parts of the proof that for b in {+-1, +-5, +-7} and n > 10^7 the map D_{3,b}
    has D(n) > n exactly when (3 P(n) + b)/2 is prime, and D(n) < n otherwise (so no fixed point).
    External input: Dusart's bounds  x/(ln x - 1) < pi(x) for x >= 5393  and  pi(x) < x/(ln x - 1.1) for
    x >= 60184.  Every inequality the proof uses is asserted here."""
    pr = pm.pr
    out = {}
    # the two quoted bounds, on Python's table (worst cases: just below a prime, and at a prime); in blocks
    for lo in range(0, len(pr), 2_000_000):
        qb = pr[lo:lo + 2_000_000].astype(float)
        ib = np.arange(lo + 1, lo + 1 + len(qb), dtype=float)
        lb = np.log(qb)
        sel = qb > 5393
        assert bool(np.all((ib[sel] - 1) >= qb[sel] / (lb[sel] - 1.0)))
        sel = qb >= 60184
        assert bool(np.all(ib[sel] <= qb[sel] / (lb[sel] - 1.1)))
    out["dusart_bounds_checked_below"] = int(pr[-1])
    q = pr[:10_000].astype(float)                     # the primes up to 104729; only q <= 60184 is used below
    assert q[-1] > 60184
    lnq = np.log(q)
    w = np.log(q / np.arange(1, len(q) + 1, dtype=float))
    n0 = 10 ** 7
    p_min = int(pr[n0])                               # P(10^7 + 1)
    m_min = 3 * p_min - 7
    u0 = math.log(m_min)
    lam, c3 = 1.09862, 1.09861
    assert lam > math.log(3 + 7 / p_min) and math.log((m_min + 7) / 3.0) < u0 - c3
    F = lambda u: lam + math.log(u - 1 - c3)          # a fixed point has L(m) < F(ln m)
    i0 = int(np.searchsorted(pr, 60184, side="right"))            # pi(60184)
    mu0 = float(np.min(w[:i0] / lnq[:i0]))                         # least w(q)/ln q, q <= 60184
    u1 = 2 * math.log(60184.0)
    # step 2: m has a prime factor above sqrt(m)
    assert mu0 * u0 > F(u0) and mu0 > 1 / (u0 - 1 - c3)            # u mu0 - F(u) is increasing
    assert (u1 / 2 - 1.1) ** 2 > math.exp(lam) * (u1 - 1 - c3) and u1 / 2 - 1.1 > math.exp(lam)
    assert math.log(11 - 1.1) > 11 / (11 - 1.1) and math.log(60184.0) > 11   # ln(t-1.1)/t decreases for t >= 11
    # step 3: the cofactor k = m/q
    r_min = int(math.isqrt(m_min))
    i1 = int(np.searchsorted(pr, r_min, side="right"))
    w0 = float(np.min(w[i1:i0]))                                   # least w(q), sqrt(m_min) < q <= 60184
    lmax1 = lam + math.log(2) + math.log(1 + (2.2 - 1 - c3) / (u0 - 2.2))
    lmax2 = lam + math.log(u1 - 1 - c3) - w0
    lmax = max(lmax1, lmax2)
    # primes that can divide k: w(q) <= lmax - ln 2
    cap = lmax - math.log(2)
    i199 = int(np.searchsorted(pr, 199, side="right"))
    assert float(np.min(w[i199:i0])) > cap and math.log(math.log(60184.0) - 1.1) > cap
    small = [(int(pr[i]), float(w[i])) for i in range(2, i199) if w[i] <= cap]   # primes >= 5
    out.update({"census_bound": n0, "least_m": m_min, "least_ln_m": u0, "pi_60184": i0,
                "least_w_over_ln_q_up_to_60184": mu0, "least_w_between_sqrt_m_and_60184": w0,
                "bound_on_L_of_cofactor": lmax, "primes_allowed_in_cofactor": [2] + [s[0] for s in small]})
    lnp_min = math.log(p_min)
    maps = {}
    for b in (1, -1, 5, -5, 7, -7):
        ks = []

        def rec(i, k, lk):
            ks.append(k)
            for j in range(i, len(small)):
                s, ws = small[j]
                if abs(b) % s == 0:
                    continue
                if lk + ws < lmax:
                    rec(j, k * s, lk + ws)

        e = 1
        while e * math.log(2) < lmax:
            rec(0, 2 ** e, e * math.log(2))
            e += 1
        ks.sort()
        worst, rows, rising = 0.0, [], []
        for k in ks:
            rho = pm.R(k)
            assert rho * i0 < n0                                   # q < 60184 cannot give n > 10^7
            assert k != 3 * rho
            if k < 3 * rho:
                rising.append(k)
            if k > 3 * rho:
                th = 3.0 * rho / k * (1 + 2e-8)
                assert th < 1
                t_k = (1.1 + math.log(k / 3.0) - th) / (1 - th)
            else:
                th = 3.0 * rho / k * (1 - 2e-8)
                assert th > 1
                t_k = (1.1 * th - 1 - math.log(k / 3.0)) / (th - 1)
            assert t_k < lnp_min, ("shape not excluded", b, k, t_k)
            worst = max(worst, t_k)
            rows.append([k, rho, t_k])
        assert rising == [2]                                       # only m = 2 q gives D(n) > n
        cen, tab = res[("census", 3, b)], res[("table", 3, b)]
        assert cen["NS"] == n0 and cen["unres"] == 0
        fixed = [c["min"] for c in cen["cycles"] if c["len"] == 1]
        maps[key(3, b)] = {"cofactors": len(ks), "largest_cofactor": ks[-1], "largest_threshold_ln_p": worst,
                           "ln_P_of_census_bound": lnp_min, "three_largest_thresholds": sorted(
                               rows, key=lambda r: -r[2])[:3], "fixed_points_all": fixed,
                           "census_increases_without_half_prime": tab["up_other"],
                           "last_increase_without_half_prime": tab["up_other_last"]}
    assert maps[key(3, 1)]["census_increases_without_half_prime"] == 1731      # tower note, section 7.2
    assert maps[key(3, 1)]["last_increase_without_half_prime"] == 43451
    assert maps[key(3, -1)]["census_increases_without_half_prime"] == 1737
    assert maps[key(3, -1)]["last_increase_without_half_prime"] == 43424
    out["maps"] = maps
    return out


def finiteness_constants(pm):
    """Section 9.3: the numerical constants in the proof that D_{a,b} has finitely many cycles of each length.
    External input: Rosser and Schoenfeld,  pi(x) < 1.25506 x/ln x for x > 1  and  pi(x) > x/ln x for
    x >= 17.  Both are checked here at the primes of Python's table, and the two lemmas on a range."""
    pr = pm.pr
    c1 = math.log(1.25506)
    worst, worst_q = None, None
    for lo in range(0, len(pr), 2_000_000):
        qb = pr[lo:lo + 2_000_000].astype(float)
        ib = np.arange(lo + 1, lo + 1 + len(qb), dtype=float)
        lb = np.log(qb)
        g = np.log(qb / ib) - np.log(lb)                           # w(q) - ln ln q
        j = int(np.argmin(g))
        if worst is None or float(g[j]) < worst:
            worst, worst_q = float(g[j]), int(qb[j])
        sel = qb >= 17
        assert bool(np.all(ib[sel] > qb[sel] / lb[sel]))           # w(q) < ln ln q at primes q >= 17
    assert worst_q == 113 and -c1 < worst < -c1 + 1e-5             # w(q) >= ln ln q - c1, equality near 113
    q = pr[:10_000].astype(float)
    w = np.log(q / np.arange(1, len(q) + 1, dtype=float))
    om = w / np.log(q)
    j = int(np.argmin(w))
    assert int(pr[j]) == 3 and abs(float(w[j]) - math.log(1.5)) < 1e-12
    assert math.log(math.log(17.0)) - c1 > math.log(1.5)           # so w(q) >= ln(3/2) for every prime
    i31 = int(np.searchsorted(pr, 31, side="right"))
    j = int(np.argmin(om[:i31]))
    assert int(pr[j]) == 7
    assert math.log(math.log(31.0)) > 1 + c1                       # (ln t - c1)/t decreases for t >= ln 31
    assert (math.log(math.log(31.0)) - c1) / math.log(31.0) > float(om[j])
    # Lemma A: L(m) >= ln ln m - c0 with c0 = c1 + ln(4/3); here on the range of Python's R table
    c0 = c1 + math.log(4.0 / 3.0)
    assert all((r - 1) * math.log(1.5) - math.log(r) >= math.log(0.75) - 1e-12 for r in range(1, 60))
    assert 59 * math.log(1.5) - math.log(60.0) > 0 and math.log(1.5) > 1 / 60.0   # increasing from r = 3 on
    m = np.arange(2, len(pm.rtab), dtype=float)
    val = np.log(m / pm.rtab[2:]) - np.log(np.log(m))
    jm = int(np.argmin(val))
    assert float(val[jm]) >= -c0
    return {"rosser_schoenfeld_checked_at_primes_below": int(pr[-1]),
            "least_w_minus_lnln": worst, "at_prime": worst_q, "c1": c1,
            "least_w": math.log(1.5), "least_w_over_ln_q_up_to_31": float(om[j]),
            "lemma_A_constant_c0": c0, "least_L_minus_lnln_m": float(val[jm]), "at_m": jm + 2,
            "lemma_A_checked_up_to": len(pm.rtab) - 1, "lemma_B_constant": math.log(2) + c1}


def a_equal_1(res, pm):
    """Section 2: the four maps with a = 1 (forced by R(m) <= pi(m))."""
    out = {}
    n_top = 500_000
    assert int(pm.pr[n_top - 1]) + 2 < len(pm.rtab)
    n = np.arange(1, n_top + 1)
    for b in (1, -1, 2, -2):
        m = pm.pr[:n_top] + b
        d = pm.rtab[np.maximum(m, 1)].copy()
        if m[0] < 1:
            d[0] = 1
        diff = d - n
        st = decade_stats(res, 1, b)
        cen = res[("census", 1, b)]
        out[key(1, b)] = {
            "python_n_up_to": n_top, "largest_D_minus_n": int(diff[1:].max()),
            "n_ge_2_with_D_gt_n": int((diff[1:] > 0).sum()), "n_ge_2_with_D_eq_n": [int(x) for x in n[1:][diff[1:] == 0]][:40],
            "helper_count_D_gt_n_2_to_1e7": sum(st[k]["up"] for k in range(1, 8)),
            "helper_count_D_eq_n_2_to_1e7": sum(st[k]["eq"] for k in range(1, 8)),
            "cycles": [{"least": c["min"], "length": c["len"], "basin": c["basin"], "members": c["members"][:12]}
                       for c in cen["cycles"]]}
    assert out[key(1, 1)]["helper_count_D_gt_n_2_to_1e7"] == 0 and out[key(1, 1)]["helper_count_D_eq_n_2_to_1e7"] == 0
    assert out[key(1, -1)]["helper_count_D_gt_n_2_to_1e7"] == 0 and out[key(1, -1)]["helper_count_D_eq_n_2_to_1e7"] == 0
    assert out[key(1, -2)]["helper_count_D_gt_n_2_to_1e7"] == 0 and out[key(1, -2)]["n_ge_2_with_D_eq_n"] == [12]
    assert out[key(1, 2)]["largest_D_minus_n"] == 1
    return out


def grid_check(ps, pr):
    """The helper's prime sums against Python's, at the grid points below 2^28; returns Python's S1."""
    q = pr[: int(np.searchsorted(pr, 1 << 28))].astype(float)
    idx = np.arange(1, len(q) + 1, dtype=float)
    wq = np.log(q / idx)
    dq = q / (q - 1) ** 2
    cs1 = np.concatenate(([0.0], np.cumsum(wq * dq)))
    cs2 = np.concatenate(([0.0], np.cumsum(np.log(q) * dq)))
    worst1 = worst2 = 0.0
    n = 0
    for j, i in ps.j_of.items():
        if j < 0 or j > 8 * 28:
            continue
        z = 2.0 ** (j / 8.0)
        c = int(np.searchsorted(q, z, side="right"))
        assert int(ps.pi[i]) == c, ("prime count differs", j)
        worst1 = max(worst1, abs(ps.S1[i] - cs1[c]))
        worst2 = max(worst2, abs(ps.S2[i] - cs2[c]))
        n += 1
    assert worst1 < 1e-6 and worst2 < 1e-6, (worst1, worst2)   # the helper enters blocks of primes at midpoints

    def py_s1(z):                              # sum over primes q < z
        return float(cs1[int(np.searchsorted(q, z, side="left"))])
    return {"grid_points_compared": n, "largest_difference_S1": worst1, "largest_difference_S2": worst2}, py_s1


def small_values(a, b, n_terms, tower=False):
    """First values of D_{a,b} with a tiny sieve (used by the OEIS search only)."""
    lim = 4000
    pr = [p for p in range(2, lim) if all(p % r for r in range(2, int(p ** 0.5) + 1))]
    ix = {p: i + 1 for i, p in enumerate(pr)}
    out = []
    for n in range(1, n_terms + 1):
        m = a * pr[n - 1] + b
        if n == 1 and (tower or m < 1):
            out.append(1)
            continue
        r = 1
        for p in pr:
            while m % p == 0:
                m //= p
                r *= ix[p]
        assert m == 1
        out.append(r)
    return out


def oeis_search(root):
    """Section 10.  Searches the data lines (%S, %T, %U) of a local copy of the OEIS for the first terms of the
    maps of the family.  The text of the copy is treated as data.  Result on stderr."""
    targets = {}
    for a, b in FAMILY:
        v = small_values(a, b, 14)
        targets["D%s from n=1" % key(a, b)] = v[:12]
        targets["D%s from n=2" % key(a, b)] = v[1:12]
    targets["DT+ (D(1)=1)"] = small_values(3, 1, 12, True)
    targets["DT- (D(1)=1)"] = small_values(3, -1, 12, True)
    targets["D2T+ (tower note)"] = [2, 1, 4, 2, 6, 5, 2, 6, 8, 6, 14, 7]
    targets["D2T- (tower note)"] = [1, 1, 1, 4, 4, 4, 3, 4, 5, 8, 2, 12]
    targets["R itself (positive control)"] = [1, 1, 2, 1, 3, 2, 4, 1, 4, 3, 5, 2]
    pats = {k: "," + ",".join(str(x) for x in v) + "," for k, v in targets.items()}
    hits = {k: [] for k in pats}
    names = {}
    mentions = []
    nfiles = nciting = 0
    seqdir = os.path.join(root, "seq")
    for sub in sorted(os.listdir(seqdir)):
        d = os.path.join(seqdir, sub)
        if not os.path.isdir(d):
            continue
        for fn in sorted(os.listdir(d)):
            if not fn.endswith(".seq"):
                continue
            nfiles += 1
            with open(os.path.join(d, fn), encoding="utf-8", errors="replace") as f:
                txt = f.read()
            data, name = [], ""
            for line in txt.splitlines():
                if line[:2] in ("%S", "%T", "%U"):
                    data.append(line[11:].strip())
                elif line[:2] == "%N":
                    name = line[11:].strip()
            s = "," + "".join(data).strip(",") + ","
            an = fn[:-4]
            for k, p in pats.items():
                if p in s:
                    hits[k].append(an)
                    names[an] = name
            if an == "A003963":
                names[an] = name
            if "A003963" in txt:
                nciting += 1
            low = name.lower()
            if "a003963" in low and "prime" in low and ("3*" in low or "3 *" in low or "3p" in low):
                mentions.append((an, name))
    assert "A003963" in hits["R itself (positive control)"]
    res = {"files_read": nfiles, "A003963_name": names.get("A003963"), "files_mentioning_A003963": nciting,
           "targets": {k: ",".join(str(x) for x in v) for k, v in targets.items()},
           "hits": {k: [(an, names[an]) for an in v] for k, v in hits.items()},
           "names_with_A003963_and_3_prime": mentions}
    print(json.dumps(res, indent=1), file=sys.stderr)


def main():
    args = sys.argv[1:]
    opt = {}
    while args:
        a = args.pop(0)
        if a in ("--save-raw", "--reuse-raw", "--oeis") and args:
            opt[a] = args.pop(0)
        else:
            sys.exit("unknown argument " + a)
    if "--oeis" in opt:
        oeis_search(opt["--oeis"])
        return
    cmds = build_commands()
    init, res, info = run_helper(cmds, opt.get("--save-raw"), opt.get("--reuse-raw"))
    log("helper done", info)
    pr = py_primes(PY_SIEVE)
    rtab = py_r_table(7_400_000, pr)
    pm = PyMap(pr, rtab)
    log("Python tables: %d primes below 2^29, R below %d" % (len(pr), len(rtab)))
    checks = cross_checks(res, pm)
    log("cross-checks passed", checks["cycles_rewalked_in_python"], "cycles re-walked")
    anch = anchors(res)
    log("regression anchors passed")
    ps = PrimeSums(res[("wgrid",)])
    gchk, py_s1 = grid_check(ps, pr)
    checks["prime_sums"] = gchk
    p_nodes8 = res[("nodes8",)]["v"]
    hk = cofactor_h(max(int((13 * max(p_nodes8) + 1) / Y_B) + 2, 1_000_000), pr)
    one = a_equal_1(res, pm)
    r1 = g1(res, ps, pr, hk, p_nodes8, py_s1)
    cf = r1.pop("closed_form")
    r1["closed_form"] = ("ln a + w(p) - [ (ln u)^2/2 + kappa + 1/u + 3/(4u^2) ] + e_w(a,b), "
                         "u = ln a + ln p - mass_constant + e_mass(a,b)")
    r1c = dict(r1, closed_form=cf)
    crit = critical(res, r1c, ps, pr, p_nodes8)
    log("G1 and critical multiplier done")
    r2 = g2(res, ps)
    r3 = g3(res)
    r4 = g4(res)
    r5 = g5(res, ps, pm, hk)
    thm = fixed_point_theorem(res, pm)
    fin = finiteness_constants(pm)
    log("G2..G5 done; finite parts of the fixed point theorem verified")
    doc = {
        "note": "research/Index-derivative-family.md",
        "source_commit_read": SOURCE_COMMIT,
        "convention": "D(n) = R(a P(n) + b) for every n >= 1 with a P(n) + b >= 1; D(1) = 1 when 2a + b < 1 "
                      "(only (1,-2) and (3,-7)).  The tower note's convention D(1) = 1 is used for the anchors only.",
        "predeclared": PREDECLARED.splitlines(),
        "predeclared_scans": PREDECLARED_SCANS.splitlines(),
        "changes_after_data": CHANGES_AFTER_DATA,
        "parameters": {"table_limit": LIM, "primes_in_table": init["NPR"], "start_bound_big": N_BIG,
                       "start_bound_small": N_SMALL, "maps_big": [key(*m) for m in BIG],
                       "maps_small": [key(*m) for m in SMALL], "maps_drift_only": [key(*m) for m in EXTRA],
                       "drift_step_decade_7_small_maps": STEP7, "drift_step_decade_8": STEP8,
                       "model_b_cut": Y_B, "model_b_second_cut": Y_B2, "python_sieve": PY_SIEVE,
                       "python_values": PY_VALUES, "python_census": PY_CENSUS, "g2_seed": G2_SEED},
        "cross_checks": checks,
        "anchors": anch,
        "a_equal_1": one,
        "G1_drift": r1,
        "G1_critical_multiplier": crit,
        "G2_general_odd_integer": r2,
        "G3_census": r3,
        "G4_random_models": r4,
        "G5_fixed_points": r5,
        "finiteness_theorem_constants": fin,
        "fixed_point_theorem_a_equal_3": thm,
    }
    print(json.dumps(sig(doc), indent=1))
    ru = resource.getrusage(resource.RUSAGE_SELF)
    log("done; Python peak %.2f GB" % (ru.ru_maxrss / 1048576.0), info)


if __name__ == "__main__":
    main()
