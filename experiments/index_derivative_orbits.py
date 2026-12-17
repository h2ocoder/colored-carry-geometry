#!/usr/bin/env python3
"""Checker for research/Index-derivative-orbits.md.

    python3 experiments/index_derivative_orbits.py > experiments/index_derivative_orbits_results.json

Recomputes every number quoted in the note and asserts the regressions.  Needs Python 3.8+, numpy and
g++ with C++17.  The census helper index_derivative_orbits.cpp is compiled into a temporary directory,
run once on a small range and once on the full range; this script recomputes the small range in Python
without the helper and asserts agreement, checks part of the full range with its own numpy sieve, and
then evaluates the tests.  One core; the running time and memory are stated in the note.  The output
contains no timings, so two runs give identical bytes.

    python3 experiments/index_derivative_orbits.py --reuse DIR   development only: keep or reuse the helper
                                                                 output in DIR instead of a temporary directory

Notation.  P(k) is the k-th prime, P(1) = 2; pi(p) the index of the prime p.  R(n) is the product of the
indices of the prime factors of n with multiplicity (R(2) = 1, R(3) = 2, R(P(k)) = k).  T_c(x) = x/2 for
even x and (3x+c)/2 for odd x; U_c(x) is the odd part of 3x+c for odd x.  DT_c(n) = R(T_c(P(n))), which is
R(3P(n)+c) for n >= 2, and DT_c(1) = 1.  g(x) = ln(x / R(x)).
"""
import bisect
import json
import math
import os
import resource
import shutil
import subprocess
import sys
import tempfile
import time
from fractions import Fraction

import numpy as np

# ---------------------------------------------------------------------------------------------
# PREDECLARED TESTS.  The text below was written on 17 December 2026 before any of these statistics
# had been computed on any range (file time 12:36 UTC; the first run of the helper followed it).  It is
# reproduced verbatim.  The helper index_derivative_orbits.cpp and this script implement exactly
# this.  Every later change is listed in CHANGES_AFTER_FIRST_RUN below and in the note.
# ---------------------------------------------------------------------------------------------
PREDECLARED = r"""
PREDECLARED TESTS, Track H.  Written 17 December 2026 before any of these statistics was computed on any range.
(At the time of writing, the only things computed are: nothing.  Hand examples used while designing: the orbit of 83,
the cycles of DT_c listed in Index-derivative-tower.md.)

Notation.  c = +1 or -1.  U = U_c odd-to-odd map.  For n >= 2, p = P(n).
  lam(n) = U-coupling length = largest k >= 0 with U^i(p) prime for all 0 <= i <= k.
  y(n) = U^{lam+1}(p)  (not prime: 1 or composite).   m(n) = R(y) = DT^{lam+1}(n).
  a^(d)_i = DT^i(m + d), i >= 1.   b_j = R(U^j(y)), j >= 1.   d = 0 is the true derivative orbit:
  DT^{lam+1+i}(n) = a^(0)_i and R(U^{lam+1+j}(p)) = b_j.
  Population Pi(N): 2 <= n <= N with y composite and m >= 33 (so that every m + d below is >= 3).
  Like-for-like translations D3 = {+-3, +-6, ..., +-30} (20 values).  Other translations Do = {+-1,+-2,+-4,+-5,+-7,+-8,+-10,+-11}.

TEST A (agreement at the first step that is not forced).  N = 10^7.
  E_d = #{n in Pi : a^(d)_1 = b_1}.
TEST B' (the real orbit passes through the prime the derivative orbit jumps to).  N = 10^7.
  J_d = #{n in Pi : P(m+d) is one of U^j(y), 1 <= j <= 24}.
TEST B (meeting again).  N = 10^6.
  M_d = #{n in Pi : a^(d)_1 != b_1 and a^(d)_i = b_j >= 2 for some 1 <= i <= 6, 1 <= j <= 24}.
  Reported as well: the same by decade of n, and the variant in which U^j(y) is required to be prime.
READING for A, B', B, each sign separately: the true lookup d = 0 is "not distinguished" when its count lies between
  the least and the greatest of the 20 counts for d in D3 (inclusive); "excess" when it is above all 20; "deficit"
  when below all 20.  An excess or deficit is reported as a finding only if it occurs for both signs.  The counts for
  Do are reported but do not enter the reading.

TEST C (fates).  Range 31 <= n <= 10^7 - 30.
  Real class kappa(n): for c = +1 the first value <= 23 on the T_+ orbit of P(n); for c = -1 the least element of the
  cycle of T_- that the orbit of P(n) enters.  Derivative class beta(n): the cycle of DT_c that n falls into.
  Any class (of either kind) with fewer than 10^4 members in the range is merged into one class "other" of its kind.
  X2_d = Pearson chi-square of the contingency table of (beta(n + d), kappa(n)).
  READING: as above, by the position of X2_0 among the 20 values X2_d, d in D3.

TEST D (earlier structures and basins).  Lists S: (i) return indices <= 10^7 of sign c (33 and 23);
  (ii) nonterminal square sources n <= 10^7, j <= 40 of sign c, from index_ladders_results.json.
  Comparison set of s in S: C(s) = {s + 6j : 1 <= |j| <= 100} intersected with [2, 10^7], minus S.
  Primary statistic: K = #{s in S : s lies in the basin of the fixed point 1 of DT_c}.
  Null: independent Bernoulli(p_s), p_s = share of C(s) in that basin.  Exact Poisson-binomial distribution;
  two-sided p = sum of P(k) over k with P(k) <= P(K observed).
  Secondary (reported, uncorrected): the same exact p-value for every other basin, for "lam >= 1", and the mean
  transient against 10^5 seeded draws of one comparison index per s (numpy RandomState(20261217)).
  Power: for shifts of every p_s by -0.3, -0.2, -0.1, +0.1, +0.2, +0.3 (clipped to [0,1]) the exact probability that
  the primary two-sided test rejects at 5%.
  READING: "no difference shown" when p >= 0.05; the note states the power next to it.

TEST E1 (exact densities along orbits of primes).  7 <= n <= 10^7 (P(n) >= 17), i = 1..12, q in {5,7,11,13}:
  F_{q,i} = #{n : q | U^i(P(n))} against (number of n) * delta_{q,i}, delta the density from the Markov chain
  x -> (3x+c) 2^{-v} on Z/q started uniform on the units.  Reported: z = (F - N delta)/sqrt(N delta (1-delta)),
  the largest |z| of the 48 per sign.  No decision rule; the density statement is a theorem and the z-scores measure
  the finite-range error.
TEST E2 (index deficit g = ln(x/R(x)) along orbits against residue-matched translates).
  Sample: n = 100k, 1 <= k <= 10^5.  Steps i = 0..16, x_i = U^i(P(n)).  Translates x_i + 6t, t in {-2,-1,1,2}.
  A tuple (x_i and its four translates) is dropped, and counted, when x_i < 1000 or when any of the five numbers
  has a prime factor above 2^32 (no exact index).  D_i = mean over tuples of g(x_i) - (mean of the four g(x_i + 6t)),
  with standard error from the tuple differences.  Also: share of x_i prime against share of translates prime;
  mean number of prime factors with multiplicity.
  Prediction for D_i, i >= 1 (heuristic): Delta_i = sum over prime powers q^e <= 2000, q >= 5, of
  ln(q/pi(q)) * (delta_{q^e,i} - q^{-e}).
  READING: the orbit is "like a residue-matched random integer" in the bulk when the mean of D_i over 6 <= i <= 16
  is within 3 standard errors of 0 (standard error from per-orbit means of the differences over those steps).
"""

CHANGES_AFTER_FIRST_RUN = [
    "Nothing in the predeclared text was changed.  Tests A, B', B, C, D, E1 and E2 are computed and read as written.  "
    "The items below were added or decided after results had been seen; each is marked 'post hoc' wherever it is "
    "reported.",
    "E2, added reference.  The first run showed that the translates x_i + 6t are not a sample of generic integers: at "
    "step 0 they are the neighbours p +- 6, p +- 12 of a prime, and at later steps they are shifts of an affine image "
    "of a prime, whose divisibility by a small prime q is not 1/q.  Added: for every x_i < 2^32 the exact mean of g "
    "over ALL integers prime to 6 in the same size bin [2^a (8+r)/8, 2^a (9+r)/8) (a divisor sum, no sampling) and "
    "the exact share of primes in that bin.  The predeclared translate statistic is reported unchanged beside it "
    "('gen' fields).  The reading rule is applied to both.",
    "E2, the prediction Delta_i.  It is reported as predeclared.  It turned out about twice too large in absolute "
    "value.  The note explains why (a sum over prime powers below 2000 ignores that an extra small factor leaves a "
    "smaller cofactor); the corrected sum Delta'_i = sum of (h(q) - kappa ln q)(delta - q^-e), h(q) = ln(q/pi(q)) "
    "(the note writes w(q)), with kappa the least-squares slope of the exact bin means of g against ln x over "
    "2^20 <= x < 2^32, was written down after seeing that mismatch.",
    "Second range N2 = 3*10^7 and prime table 2^33.  The first full run had tables to 10^7 only.  The tables of DT_c, "
    "basins, transients, real classes and return indices were extended to n <= 3*10^7 so that (i) the return indices "
    "and square sources above 10^7 of the earlier lists can be located, (ii) test C can be repeated on a disjoint "
    "range.  With primes tabulated below 2^32 three starts of DT_+ in that range (21585573, 25000737, 29687828) were "
    "unresolved: their orbits reach an index m with (3P(m)+1)/2 a prime above 2^32.  The table was extended to 2^33, "
    "which resolves them.  No count for n <= 10^7 changed.  Test E2 keeps the bound 2^32 of its text.",
    "Test C, replication and diagnostics.  On the predeclared range X2_0 was inside the like-for-like range for c = +1 "
    "and above it for c = -1; by the predeclared reading that is not a finding.  Added after seeing this: (i) the "
    "same statistic, with the same merging rule, on 10^7 < n <= 3*10^7 - 30; (ii) the statistic summed over the "
    "classes of min(v, 6), v = v2(3P(n)+c), because n and its real orbit share the first step and a translate does "
    "not; (iii) X2_0 split by the transient length of n.",
    "Test D, sensitivity.  For s <= 600 the comparison set {s + 6j} is one-sided and not matched in size.  Added: the "
    "primary test repeated on the s > 600 only, and the remark on the least of the four primary p-values.",
    "E1, additions.  The largest |z| over steps 1 to 8 alone and the count of starts that already stand on a cycle "
    "at step i were added after the 48 scores had been seen, to explain the scores at the late steps.",
    "Test B, variants.  Besides the predeclared variant (U^j(y) prime) the count with i = j (same step) is reported.",
    "Statistics of the graph of DT_c 'to N2' are taken after the starts <= N2 exactly; the decades of n in the "
    "tables are (10^(k-1), 10^k].  Neither affects a test.",
]

SOURCE_COMMIT = "e7616ee"
HERE = os.path.dirname(os.path.abspath(__file__))
CPP = os.path.join(HERE, "index_derivative_orbits.cpp")
N, N2, NCH, NB = 10 ** 7, 3 * 10 ** 7, 10 ** 8, 10 ** 6
NT = N2 + 64
SMALL = dict(N=20000, N2=30000, NCH=100000, NB=3000, LIMLOG=24, X0=100000, XL=3000)
DL = [-30, -27, -24, -21, -18, -15, -12, -11, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1, 0,
      1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 15, 18, 21, 24, 27, 30]
D3 = [d for d in DL if d % 3 == 0 and d != 0]
DO = [d for d in DL if d % 3 != 0]
SIGNS = (("plus", 1), ("minus", -1))
CYC17 = (17, 25, 37, 55, 41, 61, 91)
OUT = {}
CONST = {}


def log(*a):
    print(*a, file=sys.stderr, flush=True)


def F(x, k=6):
    return round(float(x), k)


def close(a, b, rel=1e-9, ab=1e-9):
    return abs(a - b) <= ab + rel * max(abs(a), abs(b))


# ---------------------------------------------------------------------------------------------
# 1. The helper
# ---------------------------------------------------------------------------------------------
def run_helper(exe, outdir, **kw):
    os.makedirs(outdir, exist_ok=True)
    js = os.path.join(outdir, "helper.json")
    if not os.path.exists(js):
        args = [exe, "OUT=" + outdir] + ["%s=%d" % kv for kv in kw.items()]
        res = subprocess.run(args, stdout=subprocess.PIPE, check=True)
        with open(js, "wb") as f:
            f.write(res.stdout)
    with open(js) as f:
        return json.load(f)


def arr(outdir, name, sign, dtype=np.uint8):
    ext = {np.uint8: "u8", np.uint16: "u16", np.uint32: "u32"}[dtype]
    return np.fromfile(os.path.join(outdir, "%s_%s.%s" % (name, sign, ext)), dtype=dtype)


# ---------------------------------------------------------------------------------------------
# 2. Arithmetic in Python, independent of the helper (used on the small range)
# ---------------------------------------------------------------------------------------------
class Py:
    """Primes below 2^limlog by a numpy sieve; R, g and DT_c with the same exactness rule as the helper:
    a value with a prime factor >= LIM has no exact index and is returned as None."""

    def __init__(self, limlog):
        self.LIM = L = 1 << limlog
        s = np.ones(L // 2, dtype=bool)          # s[i] <-> 2i+1
        s[0] = False
        for i in range(3, int(L ** 0.5) + 1, 2):
            if s[i // 2]:
                s[i * i // 2::i] = False
        odd = 2 * np.nonzero(s)[0] + 1
        self.PA = np.concatenate(([2], odd)).astype(np.int64)
        self.PL = self.PA.tolist()
        self.NPR = len(self.PL)
        self.isp = bytearray(L)
        self.isp[2] = 1
        self.isp[1::2] = s.astype(np.uint8).tobytes()
        self.small = [q for q in self.PL[1:] if q < 1000]
        self._dt = {1: {}, -1: {}}

    def P(self, k):
        return self.PL[k - 1]

    def pi(self, q):
        return bisect.bisect_right(self.PL, q)

    def is_prime(self, x):
        if x < self.LIM:
            return bool(self.isp[x])
        if x % 2 == 0:
            return False
        for q in self.small[:11]:
            if x % q == 0:
                return False
        d, s = x - 1, 0
        while d % 2 == 0:
            d //= 2
            s += 1
        for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):   # deterministic below 3.3 * 10^24
            y = pow(a, d, x)
            if y == 1 or y == x - 1:
                continue
            for _ in range(s - 1):
                y = y * y % x
                if y == x - 1:
                    break
            else:
                return False
        return True

    def _rho(self, n):
        c = 1
        while True:
            x = y = 2
            d = 1
            while d == 1:
                x = (x * x + c) % n
                y = (y * y + c) % n
                y = (y * y + c) % n
                d = math.gcd(abs(x - y), n)
            if d != n:
                return d
            c += 1

    def factor(self, x):
        """Prime factors of an odd x >= 1 with multiplicity."""
        out = []
        for q in self.small:
            if q * q > x:
                break
            while x % q == 0:
                out.append(q)
                x //= q
        if x > 1:
            stack = [x]
            while stack:
                y = stack.pop()
                if y < 1000000 or self.is_prime(y):
                    out.append(y)
                else:
                    d = self._rho(y)
                    stack += [d, y // d]
        return out

    def R(self, x):
        r = 1
        for q in self.factor(x):
            if q >= self.LIM:
                return None
            r *= self.pi(q)
        return r

    def g(self, x, lim=None):
        """(g(x), Omega(x)), or None when a prime factor is >= lim."""
        lim = lim or self.LIM
        f = self.factor(x)
        s = 0.0
        for q in f:
            if q >= lim:
                return None
            s += math.log(q / self.pi(q))
        return s, len(f)

    def DT(self, n, c):
        if n is None:
            return None
        if n == 1:
            return 1
        d = self._dt[c]
        if n in d:
            return d[n]
        r = None if n > self.NPR else self.R(U(self.P(n), c)[0])
        d[n] = r
        return r


def U(x, c):
    m = 3 * x + c
    v = (m & -m).bit_length() - 1
    return m >> v, v


def T(x, c):
    return (3 * x + c) // 2 if x & 1 else x // 2


def ucycle_class(x, c):
    """0 if the odd x is not on a cycle of U_c, else the least member of its cycle."""
    if x == 1:
        return 1
    if c == 1:
        return 0
    if x in (5, 7):
        return 5
    if x in CYC17:
        return 17
    return 0


def decade(n):
    return 0 if n <= 1000 else 1 if n <= 10000 else 2 if n <= 100000 else 3 if n <= 1000000 else 4 if n <= 10000000 else 5


def small_range_check(hs, sdir):
    """Recompute the whole small-range output of the helper in Python and assert agreement."""
    p = SMALL
    Ns, N2s, NCHs, NBs = p["N"], p["N2"], p["NCH"], p["NB"]
    NTs = N2s + 64
    py = Py(p["LIMLOG"])
    assert hs["primes_below_LIM"] == py.NPR
    assert hs["dt_unresolved_total"] == 0
    rep = {"range": p, "checked": []}

    # additive table of g below LIM (independent of any factoring code)
    L = py.LIM
    G = np.zeros(L, dtype=np.float64)
    hq = np.log(py.PA / np.arange(1, py.NPR + 1))
    for i in range(2, py.NPR):                  # primes 5, 7, ... below 4096: all powers
        q = py.PL[i]
        if q >= 4096:
            break
        pw = q
        while pw < L:
            G[pw::pw] += hq[i]
            pw *= q
    big = py.PA >= 4096
    bq, bh = py.PA[big], hq[big]
    for k in range(1, L // 4096 + 1):
        m = bq * k < L
        if not m.any():
            break
        bq, bh = bq[m], bh[m]
        G[bq * k] += bh
    x = np.arange(L)
    coprime6 = (x % 2 == 1) & (x % 3 != 0)
    del x

    for sname, c in SIGNS:
        # ---- tables of DT_c ----
        dt = [0, 1] + [py.DT(n, c) for n in range(2, NTs + 1)]
        hd = arr(sdir, "dt", sname, np.uint32)
        assert hd[1:NTs + 1].tolist() == dt[1:], "dt table"
        vv = arr(sdir, "v", sname)
        assert all(U(py.P(n), c)[1] == vv[n] for n in range(2, NTs + 1))
        d1 = hs["dt"][sname]
        assert d1["first12"] == dt[1:13]
        hp = up = sv = y1 = ypr = ycomp = jge = 0
        sln = slnp = sgy = slnj = scorr = 0.0
        for n in range(2, Ns + 1):
            q = py.P(n)
            y, v = U(q, c)
            r = dt[n]
            if v == 1 and py.is_prime(y):
                hp += 1
            up += r > n
            sv += v
            sln += math.log(r / n)
            slnp += math.log(q / n)
            sgy += math.log(y / r)
            scorr += math.log1p(c / (3.0 * q))
            if y == 1:
                y1 += 1
            elif py.is_prime(y):
                ypr += 1
            else:
                ycomp += 1
                j = py.P(r)
                slnj += math.log(j / y)
                jge += j >= y
        assert (hp, up, sv, y1, ypr, ycomp, jge) == (d1["half_prime"], d1["image_above_n"], d1["sum_v"], d1["y_is_1"],
                                                     d1["y_prime"], d1["y_composite"], d1["J_at_least_y"])
        for a, b in ((sln, "sum_ln_DT_over_n"), (slnp, "sum_ln_P_over_n"), (sgy, "sum_g_y"), (slnj, "sum_ln_J_over_y"),
                     (scorr, "sum_ln_1_plus_c_over_3p")):
            assert close(a, d1[b]), b

        # ---- functional graph ----
        info = {}
        cycles = []
        stats = {}
        for st in range(1, NTs + 1):
            if st not in info:
                path, pos, z = [], {}, st
                while z not in info and z not in pos:
                    pos[z] = len(path)
                    path.append(z)
                    z = py.DT(z, c)
                    assert z is not None
                if z in pos:
                    cyc = path[pos[z]:]
                    cycles.append(sorted_cycle(cyc))
                    for w in cyc:
                        info[w] = (min(cyc), 0, 0)
                    path = path[:pos[z]]
                cm, t, gt = info[z]
                for w in reversed(path):
                    t += 1
                    if t == 1:
                        gt = w
                    info[w] = (cm, t, gt)
            if st in (Ns, N2s):
                stats[st] = (max(info), sum(1 for w in info if w > NTs))
        cycles.sort()
        gh = hs["graph"][sname]
        assert [cy["cycle"] for cy in gh["cycles"]] == cycles
        hb, ht, hg = arr(sdir, "basin", sname), arr(sdir, "trans", sname), arr(sdir, "gate", sname, np.uint32)
        mins = [cy[0] for cy in cycles]
        for n in range(1, NTs + 1):
            assert (mins[hb[n]], ht[n], hg[n]) == info[n], ("graph", n)
        for i, cy in enumerate(gh["cycles"]):
            members = [n for n in range(1, Ns + 1) if info[n][0] == mins[i]]
            lt = max(info[n][1] for n in members)
            assert cy["basin"] == len(members) and cy["longest_transient"] == lt
            assert cy["least_start_attaining_it"] == min(n for n in members if info[n][1] == lt)
            assert cy["basin_to_N2"] == sum(1 for n in range(1, N2s + 1) if info[n][0] == mins[i])
        assert gh["failed_starts"] == 0 and gh["failed_starts_to_N2"] == 0
        assert gh["largest_value_visited"] == stats[Ns][0] and gh["largest_value_visited_to_N2"] == stats[N2s][0]
        assert gh["values_above_N2_plus_64_visited_to_N2"] == stats[N2s][1]

        # ---- coupling lengths ----
        KM = 40
        hE, hL, fE, fL, fEp, fLp, byv = [0] * KM, [0] * KM, [0] * KM, [0] * KM, [0] * KM, [0] * KM, [0] * KM
        hInf = fInf = 0
        ell, lam = [0] * (NCHs + 1), [0] * (NCHs + 1)
        cps = {}
        for n in range(2, NCHs + 1):
            q = py.P(n)
            e, z = 0, q
            while True:
                y = (3 * z + c) // 2
                if y % 2 == 0 or not py.is_prime(y):
                    break
                z, e = y, e + 1
            l, z, inf, v1 = 0, q, False, U(q, c)[1]
            while True:
                if c == -1 and z in (5, 7):
                    inf = True
                    break
                y = U(z, c)[0]
                if y == 1 or not py.is_prime(y):
                    break
                z, l = y, l + 1
            ell[n], lam[n] = e, 255 if inf else l
            hE[e] += 1
            if not fE[e]:
                fE[e], fEp[e] = n, q
            if inf:
                hInf += 1
                fInf = fInf or n
            else:
                hL[l] += 1
                if not fL[l]:
                    fL[l], fLp[l] = n, q
            if l >= 1 or inf:
                byv[v1] += 1
            if n in (Ns, 60000, NCHs):
                def cut(a):
                    a = list(a)
                    while len(a) > 1 and a[-1] == 0:
                        a.pop()
                    return a
                a, b = cut(hE), cut(hL)
                cps[n] = {"n_max": n, "p_max": q, "ell_hist": a, "ell_first_n": fE[:len(a)], "ell_first_p": fEp[:len(a)],
                          "lam_hist": b, "lam_first_n": fL[:len(b)], "lam_first_p": fLp[:len(b)], "lam_infinite": hInf,
                          "lam_infinite_first_n": fInf, "first_step_prime_by_v": cut(byv)}
        assert hs["coupling"][sname] == [cps[k] for k in sorted(cps)], "coupling census"
        assert arr(sdir, "ell", sname)[2:NTs + 1].tolist() == ell[2:NTs + 1]
        assert arr(sdir, "lam", sname)[2:NTs + 1].tolist() == lam[2:NTs + 1]

        # ---- agreement and tests A, B', B ----
        alpha = [0] * (Ns + 1)
        cnt = dict(pop=0, popB=0, inf=0, absorbed=0, m_small=0, soft=0, unres=0, maxa=0)
        E, J, M, Mp, Ms = [0] * 37, [0] * 37, [0] * 37, [0] * 37, [0] * 37
        dec = [{"population": 0, "E": [0] * 37, "J": [0] * 37, "M": [0] * 37} for _ in range(6)]
        mi, mj = [0] * 7, [0] * 25
        soft_list = []
        for n in range(2, Ns + 1):
            if lam[n] == 255:
                alpha[n] = 255
                cnt["inf"] += 1
                continue
            z = py.P(n)
            for _ in range(lam[n]):
                z = U(z, c)[0]
            y = U(z, c)[0]
            if y == 1:
                alpha[n] = 255
                cnt["absorbed"] += 1
                continue
            m = py.R(y)
            assert m is not None and m + 64 <= py.NPR
            x1 = U(y, c)[0]
            b1 = py.R(x1)
            a1 = py.DT(m, c)
            al = lam[n] + 1
            if a1 is not None and a1 == b1:
                cnt["soft"] += 1
                a, xx, extra, forever = a1, x1, 1, False
                while extra < 64:
                    if a == 1 and xx == 1:
                        forever = True
                        break
                    a2 = py.DT(a, c)
                    xx = U(xx, c)[0]
                    if a2 is None or a2 != py.R(xx):
                        break
                    a = a2
                    extra += 1
                al = 255 if forever else 254 if extra >= 64 else lam[n] + 1 + extra
                if len(soft_list) < 80:
                    soft_list.append([n, lam[n], y, m, x1, a1, al])
            alpha[n] = al
            if m < 33:
                cnt["m_small"] += 1
                continue
            cnt["pop"] += 1
            dd = dec[decade(n)]
            dd["population"] += 1
            ad = [[py.DT(m + d, c)] for d in DL]
            for k in range(37):
                if ad[k][0] is not None and ad[k][0] == b1:
                    E[k] += 1
                    dd["E"][k] += 1
            plo, phi = py.P(m - 30), py.P(m + 30)
            xs = [y]
            for j in range(24):
                xs.append(U(xs[-1], c)[0])
            seen = set()
            for j in range(1, 25):
                z = xs[j]
                if plo <= z <= phi and py.is_prime(z):
                    d = py.pi(z) - m
                    if d in DL and d not in seen:
                        seen.add(d)
                        J[DL.index(d)] += 1
                        dd["J"][DL.index(d)] += 1
            if n <= NBs:
                cnt["popB"] += 1
                bs = [None, b1] + [py.R(xs[j]) for j in range(2, 25)]
                bp = [None] + [py.is_prime(xs[j]) for j in range(1, 25)]
                for k in range(37):
                    for i in range(1, 6):
                        ad[k].append(py.DT(ad[k][i - 1], c))
                    for a in ad[k]:
                        if a is None or a > py.NPR:
                            cnt["unres"] += 1
                        elif a > cnt["maxa"]:
                            cnt["maxa"] = a
                    if ad[k][0] is not None and ad[k][0] == b1:
                        continue
                    hit = hitp = hits = False
                    fi = fj = 0
                    for i in range(6):
                        a = ad[k][i]
                        if a is None or a < 2:
                            continue
                        for j in range(1, 25):
                            if bs[j] == a:
                                if not hit:
                                    fi, fj = i + 1, j
                                hit = True
                                hitp = hitp or bp[j]
                                hits = hits or j == i + 1
                    if hit:
                        M[k] += 1
                        dd["M"][k] += 1
                        if k == 18:
                            mi[fi] += 1
                            mj[fj] += 1
                    Mp[k] += hitp
                    Ms[k] += hits
        ag = hs["agreement"][sname]
        mine = {"population": cnt["pop"], "population_B": cnt["popB"], "coupled_for_ever": cnt["inf"], "y_is_1": cnt["absorbed"],
                "m_below_33": cnt["m_small"], "m_unresolved": 0, "soft_agreements_at_first_free_step": cnt["soft"],
                "soft_list": soft_list, "E": E, "J": J, "M": M, "M_prime": Mp, "M_same_index": Ms, "by_decade": dec,
                "d0_first_meeting_i": mi, "d0_first_meeting_j": mj, "largest_derivative_value_in_B": cnt["maxa"],
                "unresolved_index_beyond_table": cnt["unres"]}
        for k in mine:
            assert ag[k] == mine[k], ("agreement", k)
        assert set(ag) == set(mine)
        assert arr(sdir, "alpha", sname)[2:Ns + 1].tolist() == alpha[2:]

        # ---- real orbits ----
        rc, us = [0] * (NTs + 1), [0] * (NTs + 1)
        steps = 0
        slnn = slnr = 0.0
        dsum = {}
        endc = {}
        mx = 0
        returns, undefined, sq5 = [], 0, []
        for n in range(2, NTs + 1):
            q = py.P(n)
            z, k, top = q, 0, q
            while not ucycle_class(z, c):
                z = U(z, c)[0]
                k += 1
                top = max(top, z)
            us[n] = k
            if c == 1:
                t = q
                while t > 23:
                    t = T(t, c)
                rc[n] = t
            else:
                rc[n] = ucycle_class(z, c)
            t, undef = q, False
            while t > n:
                t = T(t, c)
                if c == -1 and t in (5, 17) and t > n:
                    undef = True
                    break
            if n <= N2s:
                mx = max(mx, top)
                if undef:
                    undefined += 1
                elif t == n:
                    returns.append(n)
            if n > Ns:
                continue
            rend = py.R(z)
            steps += k
            slnn += math.log(n)
            slnr += math.log(rend)
            dk = len(str(n)) - 1
            ds = dsum.setdefault(dk, [0, 0, 0.0, 0.0])
            ds[0] += 1
            ds[1] += k
            ds[2] += math.log(n)
            ds[3] += math.log(rend)
            endc[str(z)] = endc.get(str(z), 0) + 1
            a, b = n, q
            for _ in range(5):
                a, b = T(a, c), T(b, c)
            if a >= 1 and py.P(a) == b:
                sq5.append(n)
        rl = hs["real"][sname]
        assert rl["odd_steps_total"] == steps and rl["end_counts"] == endc and rl["largest_real_value"] == mx
        assert rl["unresolved"] == 0 and rl["return_indices"] == returns and rl["return_undefined"] == undefined
        assert rl["five_step_squares"] == sq5
        assert close(rl["sum_ln_n"], slnn) and close(rl["sum_ln_R_end"], slnr)
        for row in rl["by_decade"]:
            ds = dsum[row["decade"]]
            assert (row["starts"], row["odd_steps"]) == (ds[0], ds[1]) and close(row["sum_ln_n"], ds[2]) and close(row["sum_ln_R_end"], ds[3])
        assert len(rl["by_decade"]) == len(dsum)
        assert arr(sdir, "rcls", sname)[2:NTs + 1].tolist() == rc[2:]
        assert arr(sdir, "usteps", sname, np.uint16)[2:NTs + 1].tolist() == us[2:]

        # ---- E1 ----
        Fq = {q: [0] * 12 for q in (5, 7, 11, 13)}
        for n in range(7, Ns + 1):
            z = py.P(n)
            for i in range(12):
                z = U(z, c)[0]
                for q in Fq:
                    if z % q == 0:
                        Fq[q][i] += 1
        e1 = hs["E1"][sname]
        assert e1["starts"] == Ns - 6 and all(e1[str(q)] == Fq[q] for q in Fq)

        # ---- E2 ----
        GL = min(py.LIM, 1 << 32)
        nbin = (p["LIMLOG"] - 9) * 8
        Gref, Pref = hs["bins"]["mean_g"], hs["bins"]["prime_share"]   # checked against the additive table below
        IS, HB = 17, 48
        z0 = lambda: [0] * IS
        f0 = lambda: [0.0] * IS
        e = dict(tuples=z0(), dropped_x_below_1000=z0(), dropped_factor_above_LIM=z0(), sum_g=f0(), sum_g_squared=f0(),
                 sum_g_translates=f0(), sum_diff=f0(), sum_diff_squared=f0(), sum_ln_x=f0(), prime_orbit=z0(),
                 prime_translates=z0(), omega_orbit=z0(), omega_translates=z0(), sum_ln_rho=[0.0] * 16, count_ln_rho=[0] * 16,
                 sum_v=[0] * 16, gen_count=z0(), gen_dropped_no_bin=z0(), gen_sum_diff=f0(), gen_sum_diff_squared=f0(),
                 gen_sum_ref=f0(), gen_prime_orbit=z0(), gen_sum_prime_share_ref=f0())
        h0, h1 = [0] * HB, [0] * HB
        orbits = bn = bgn = 0
        bs_ = bq_ = bgs = bgq = 0.0
        for n in range(100, Ns + 1, 100):
            orbits += 1
            xx = py.P(n)
            bsum = bsumg = 0.0
            bc = bcg = 0
            gprev = xprev = vprev = None
            for i in range(IS):
                r0 = py.g(xx, GL)
                ok = False
                if xx >= 1000:
                    if r0 is not None and xx < GL:
                        a = xx.bit_length() - 1
                        b = (a - 9) * 8 + ((xx >> (a - 3)) & 7)
                        d = r0[0] - Gref[b]
                        e["gen_count"][i] += 1
                        e["gen_sum_diff"][i] += d
                        e["gen_sum_diff_squared"][i] += d * d
                        e["gen_sum_ref"][i] += Gref[b]
                        e["gen_sum_prime_share_ref"][i] += Pref[b]
                        e["gen_prime_orbit"][i] += r0[1] == 1
                        if i >= 6:
                            bsumg += d
                            bcg += 1
                    else:
                        e["gen_dropped_no_bin"][i] += 1
                if xx < 1000:
                    e["dropped_x_below_1000"][i] += 1
                elif r0 is None:
                    e["dropped_factor_above_LIM"][i] += 1
                else:
                    rt = [py.g(xx + 6 * t, GL) for t in (-2, -1, 1, 2)]
                    if any(r is None for r in rt):
                        e["dropped_factor_above_LIM"][i] += 1
                    else:
                        ok = True
                if ok:
                    gm = (rt[0][0] + rt[1][0] + rt[2][0] + rt[3][0]) / 4
                    d = r0[0] - gm
                    e["tuples"][i] += 1
                    e["sum_g"][i] += r0[0]
                    e["sum_g_squared"][i] += r0[0] ** 2
                    e["sum_g_translates"][i] += gm
                    e["sum_diff"][i] += d
                    e["sum_diff_squared"][i] += d * d
                    e["sum_ln_x"][i] += math.log(xx)
                    e["prime_orbit"][i] += r0[1] == 1
                    e["omega_orbit"][i] += r0[1]
                    for r in rt:
                        e["prime_translates"][i] += r[1] == 1
                        e["omega_translates"][i] += r[1]
                    if i >= 6:
                        bsum += d
                        bc += 1
                        h0[min(int(r0[0] / 0.25), HB - 1)] += 1
                        for r in rt:
                            h1[min(int(r[0] / 0.25), HB - 1)] += 1
                if i >= 1 and r0 is not None and gprev is not None:
                    e["sum_ln_rho"][i - 1] += math.log(xx / xprev) - r0[0] + gprev - math.log(2.0)
                    e["count_ln_rho"][i - 1] += 1
                    e["sum_v"][i - 1] += vprev
                gprev = None if r0 is None else r0[0]
                xprev = xx
                xx, vprev = U(xx, c)
            if bc:
                bn += 1
                bs_ += bsum / bc
                bq_ += (bsum / bc) ** 2
            if bcg:
                bgn += 1
                bgs += bsumg / bcg
                bgq += (bsumg / bcg) ** 2
        e.update(orbits=orbits, bulk_orbits=bn, bulk_sum=bs_, bulk_sum_squared=bq_, gen_bulk_orbits=bgn, gen_bulk_sum=bgs,
                 gen_bulk_sum_squared=bgq, hist_g_orbit_steps_6_to_16=h0, hist_g_translates_steps_6_to_16=h1)
        e2 = hs["E2"][sname]
        assert set(e2) == set(e)
        for k in e:
            a, b = e[k], e2[k]
            if isinstance(a, list):
                assert len(a) == len(b) and all(close(u, w, 1e-9, 1e-7) for u, w in zip(a, b)), ("E2", k)
            else:
                assert close(a, b, 1e-9, 1e-7), ("E2", k)

        # ---- window ----
        OC = 7
        wc, wv, wr, wgx, wgy = [0] * OC, [0] * OC, [0.0] * OC, [0.0] * OC, [0.0] * OC
        tot = 0.0
        for xx in range(p["X0"], p["X0"] + p["XL"]):
            if xx % 2 == 0 or xx % 3 == 0:
                continue
            y, v = U(xx, c)
            gx, ox = py.g(xx)
            gy, _ = py.g(y)
            k = min(ox, OC - 1)
            wc[k] += 1
            wv[k] += v
            wgx[k] += gx
            wgy[k] += gy
            wr[k] += math.log(y / xx) - gy + gx - math.log(2.0)
            tot += G[xx]
            assert close(G[xx], gx)
        w = hs["window"][sname]
        assert w["count"] == wc and w["sum_v"] == wv and w["dropped"] == 0 and w["exact_count"] == sum(wc)
        assert all(close(a, b, 1e-9, 1e-7) for a, b in zip(wr + wgx + wgy, w["sum_ln_rho"] + w["sum_g_x"] + w["sum_g_Ux"]))
        assert close(w["exact_sum_g_x"], tot, 1e-10) and close(w["exact_sum_g_x"], sum(wgx), 1e-10)
        rep["checked"].append(sname)

    # ---- exact size bins against the additive table ----
    csum = np.concatenate(([0.0], np.cumsum(np.where(coprime6, G, 0.0))))
    ccnt = np.concatenate(([0], np.cumsum(coprime6)))
    cpr = np.concatenate(([0], np.cumsum(np.frombuffer(py.isp, dtype=np.uint8))))
    worst = 0.0
    for b in range(nbin):
        a, r = 9 + b // 8, b % 8
        lo, hi = (8 + r) << (a - 3), (9 + r) << (a - 3)
        mg = (csum[hi] - csum[lo]) / (ccnt[hi] - ccnt[lo])
        ps = (cpr[hi] - cpr[lo]) / (ccnt[hi] - ccnt[lo])
        worst = max(worst, abs(mg - hs["bins"]["mean_g"][b]), abs(ps - hs["bins"]["prime_share"][b]))
    assert worst < 1e-9, worst
    rep["bins_checked_against_additive_table"] = nbin
    rep["quantities"] = ("tables of DT_c and v; one-step sums; cycles, basins, transients, gates; coupling censuses and "
                         "arrays; agreement lengths; counts E, J, M, M_prime, M_same_index and their decades; real "
                         "classes, odd steps, return indices, five-step squares; E1 counts; E2 sums; window sums; "
                         "exact size bins")
    return rep, py


def sorted_cycle(cyc):
    i = cyc.index(min(cyc))
    return cyc[i:] + cyc[:i]


# ---------------------------------------------------------------------------------------------
# 3. Full range: an independent numpy sieve, element-wise checks, regression anchors
# ---------------------------------------------------------------------------------------------
SIEVE_LIMIT = 580000000


def big_sieve():
    """s[i] <-> 2i+1 is prime, for 2i+1 < SIEVE_LIMIT;  PA[k] = P(k) for 1 <= k <= NT + 1."""
    L = SIEVE_LIMIT
    s = np.ones(L // 2, dtype=bool)
    s[0] = False
    for i in range(3, int(L ** 0.5) + 1, 2):
        if s[i // 2]:
            s[i * i // 2::i] = False
    odd = np.flatnonzero(s)
    assert len(odd) >= NT + 1
    PA = np.empty(NT + 2, dtype=np.int64)
    PA[0], PA[1] = 0, 2
    PA[2:] = 2 * odd[:NT] + 1
    pf = 2 * odd[odd < 50000000] + 1            # the primes below 10^8, for the Euler products
    return s, PA, pf[1:].astype(np.float64)     # pf[0] = 3 is left out: the products run over q >= 5


def tz(m):
    return np.rint(np.log2(m & -m)).astype(np.int64)


def full_range_check(h, fdir, s, PA, py):
    rep = {}
    idx = np.arange(2, N + 1)
    for sname, c in SIGNS:
        m = 3 * PA[2:NT + 1] + c
        v = tz(m)
        assert np.array_equal(v, arr(fdir, "v", sname)[2:NT + 1])
        y, v1 = (m >> v)[:N - 1], v[:N - 1]
        del m
        pr = s[y >> 1]
        lam, ell = arr(fdir, "lam", sname)[2:N + 1], arr(fdir, "ell", sname)[2:N + 1]
        assert np.array_equal(pr, lam >= 1)
        assert np.array_equal(pr & (v1 == 1), ell >= 1)
        m2 = 3 * y + c
        v2 = tz(m2)
        pr2 = pr & s[(m2 >> v2) >> 1]
        assert np.array_equal(pr2, lam >= 2)
        assert np.array_equal(pr2 & (v1 == 1) & (v2 == 1), ell >= 2)
        d1 = h["dt"][sname]
        assert int((pr & (v1 == 1)).sum()) == d1["half_prime"]
        assert int(pr.sum()) == d1["y_prime"] and int((y == 1).sum()) == d1["y_is_1"] and int(v1.sum()) == d1["sum_v"]
        assert close(float(np.log(PA[2:N + 1] / idx).sum()), d1["sum_ln_P_over_n"], 1e-10)
        del pr, pr2, m2, v2, y, v1, v

        dt = arr(fdir, "dt", sname, np.uint32)
        top = int(PA[-1])

        def dt_py(n):
            if n == 1:
                return 1
            if n > NT:
                return None
            r = 1
            for q in py.factor(U(int(PA[n]), c)[0]):
                if q > top:
                    return None
                k = int(np.searchsorted(PA, q))
                assert PA[k] == q
                r *= k
            return r
        sample = list(range(2 + 4999, N, 4999))
        for n in sample:
            assert dt_py(n) == dt[n], ("dt sample", n)
        basin, trans = arr(fdir, "basin", sname), arr(fdir, "trans", sname)
        cmin = [cy["cycle"][0] for cy in h["graph"][sname]["cycles"]]
        checked = left = 0
        for n in [N - 7919 * k for k in range(300)] + [N2 - 7919 * k for k in range(100)]:
            seen, path, z = {}, [], n
            while z is not None and z not in seen:
                seen[z] = len(path)
                path.append(z)
                z = dt_py(z)
            if z is None:
                left += 1
                continue
            assert min(path[seen[z]:]) == cmin[basin[n]] and seen[z] == trans[n], ("orbit sample", n)
            checked += 1
        rep[sname] = {"dt_values_recomputed": len(sample), "orbits_recomputed_to_their_cycle": checked,
                      "orbits_left_because_they_leave_the_python_table": left}
    rep["element_wise"] = ("v2(3P(n)+c) for n <= N2 + 64; [lam >= 1], [lam >= 2], [ell >= 1], [ell >= 2] for n <= N; "
                           "counts of (3P(n)+c)/2 prime and of U(P(n)) prime; sum of ln(P(n)/n)")
    return rep


ANCHORS = {
    "plus": {"first12": [1, 3, 1, 5, 7, 3, 6, 10, 12, 5, 15, 4], "half_prime": 722895, "mean_ln_DT_over_n": -1.4229,
             "basins": {(1,): 7086213, (15, 20, 28, 36, 49, 55, 44, 30, 21): 2443819, (27, 33): 162465, (210,): 307382,
                        (4592, 6607): 121},
             "returns_to_2e7": 33, "returns_head": [2, 4, 5, 10, 14, 19, 20, 23, 46, 61, 94], "five_step_squares": [3, 23, 97]},
    "minus": {"first12": [1, 1, 4, 3, 1, 8, 9, 4, 7, 14, 9, 15], "half_prime": 722835, "mean_ln_DT_over_n": -1.4233,
              "basins": {(1,): 6047496, (3, 4): 1017643, (7, 9): 584775, (12, 15): 286375, (30, 36): 166264,
                         (57, 66, 72): 1821320, (270,): 75746, (41643,): 381},
              "returns_to_2e7": 23, "returns_head": [2, 22, 23, 35, 76, 98], "five_step_squares": []},
}


def regression(h, py, PA, TN):
    out = {}
    for sname, c in SIGNS:
        a, d1, g, rl = ANCHORS[sname], h["dt"][sname], h["graph"][sname], h["real"][sname]
        assert d1["first12"] == a["first12"]
        assert d1["half_prime"] == a["half_prime"]
        mean = d1["sum_ln_DT_over_n"] / (N - 1)
        assert round(mean, 4) == a["mean_ln_DT_over_n"]
        basins = {tuple(cy["cycle"]): cy["basin"] for cy in g["cycles"]}
        assert basins == a["basins"] and sum(basins.values()) == N and g["failed_starts"] == 0
        ret = rl["return_indices"]
        assert sum(1 for r in ret if r <= 2 * 10 ** 7) == a["returns_to_2e7"]
        assert ret[:len(a["returns_head"])] == a["returns_head"]
        assert ret == [r for r in TN["window"][sname]["returns_d0"] if r <= N2]
        assert rl["five_step_squares"] == a["five_step_squares"]
        out[sname] = {"DT_first_12": d1["first12"], "half_prime": d1["half_prime"], "mean_ln_DT_over_n": F(mean),
                      "basins": [[list(k), v] for k, v in basins.items()], "starts_not_reaching_a_cycle": g["failed_starts"],
                      "return_indices_to_2e7": a["returns_to_2e7"], "return_indices_to_3e7": len(ret),
                      "five_step_squares": rl["five_step_squares"]}
    both = sorted(set(h["real"]["plus"]["return_indices"]) & set(h["real"]["minus"]["return_indices"]))
    assert both == [2, 23]
    out["return_indices_of_both_signs"] = both
    cp = [x for x in h["coupling"]["plus"] if x["n_max"] == 60000][0]
    assert len(cp["ell_hist"]) == 7 and cp["ell_hist"][6] == 1 and cp["ell_first_n"][6] == 8677 and cp["ell_first_p"][6] == 89599
    chain = [89599]
    for _ in range(6):
        chain.append(T(chain[-1], 1))
    assert chain[-1] == 1020599 and all(py.is_prime(x) for x in chain) and int(PA[8677]) == 89599
    assert not py.is_prime(T(chain[-1], 1))
    out["longest_T_plus_chain_to_60000"] = chain
    # the facts quoted from the earlier notes
    assert [int(PA[k]) for k in (15, 20, 28, 23, 27, 33)] == [47, 71, 107, 83, 103, 137]
    assert T(47, 1) == 71 and T(71, 1) == 107
    z = 83
    for _ in range(5):
        z = T(z, 1)
    assert z == 71
    assert [py.DT(k, 1) for k in (15, 20, 23, 27, 33)] == [20, 28, 27, 33, 27]
    out["quoted_facts"] = "P(15)=47, P(20)=71, P(28)=107; T+(47)=71, T+(71)=107; T+^5(83)=71; DT+(15)=20, DT+(20)=28, DT+(23)=27, DT+(27)=33, DT+(33)=27"
    return out


# ---------------------------------------------------------------------------------------------
# 4. H1: coupling lengths and the simultaneous-primality heuristic (Bateman-Horn)
# ---------------------------------------------------------------------------------------------
def simpson(f, a, b, n=1 << 14):
    x = np.linspace(a, b, n + 1)
    y = f(x)
    return float((b - a) / n / 3 * (y[0] + y[-1] + 4 * y[1:-1:2].sum() + 2 * y[2:-1:2].sum()))


def ord32(q):
    """Order of 3/2 modulo the prime q >= 5."""
    j, a, b = 1, 3 % q, 2 % q
    while a != b:
        a, b, j = a * 3 % q, b * 2 % q, j + 1
    return j


QS = 6561        # 3^8: a prime q >= 6561 has ord_q(3/2) > 8


def log_euler(py, pf, r, omega):
    """ln of the product over primes 5 <= q < 10^8 of (1 - omega(q)/q) (1 - 1/q)^(-r); omega(q) = r for q >= QS."""
    big = pf[pf >= QS]
    s = float(np.sum(np.log1p(-r / big) - r * np.log1p(-1.0 / big)))
    for q in py.PL[2:]:
        if q >= QS:
            break
        s += math.log1p(-omega(q) / q) - r * math.log1p(-1.0 / q)
    return s


def h1_section(h, py, pf, fdir, PA):
    out = {"conjecture": "Bateman-Horn (the Hardy-Littlewood prime k-tuple conjecture for linear forms); every "
                         "'predicted' number below is HEURISTIC, the local factors are exact",
           "euler_products_truncated_at": 10 ** 8}
    L15 = math.log(1.5)
    # T-chains: p, T(p), ..., T^k(p) all prime  <=>  p = 2^(k+1) t - c and 3^i 2^(k+1-i) t - c prime for i <= k
    KT = 7
    S = {}
    for k in range(1, KT + 1):
        S[k] = math.exp(log_euler(py, pf, k + 1, lambda q: min(k + 1, ord32(q))))
    out["T_chain_constants"] = {"formula": "#{p <= x : T^i(p) prime, i <= k} ~ (3/2)^k S_k int_3^x dp / prod_{i<=k} ln((3/2)^i p); "
                                           "S_k = prod_{q>=5} (1 - w_k(q)/q)(1 - 1/q)^-(k+1), w_k(q) = min(k+1, ord_q(3/2)); "
                                           "w(2) = 0 and w(3) = 1 give the factor (3/2)^k after dp = 2^(k+1) dt",
                                "S_k": {str(k): F(S[k], 8) for k in S},
                                "primes_with_ord_at_most_8": {str(q): ord32(q) for q in py.PL[2:] if q < QS and ord32(q) <= 8}}

    def IT(k, x):
        return simpson(lambda u: np.exp(u) / np.prod([u + i * L15 for i in range(k + 1)], axis=0), math.log(3), math.log(x))

    # U-steps
    S1 = math.exp(log_euler(py, pf, 2, lambda q: 2))
    S2 = math.exp(log_euler(py, pf, 3, lambda q: 3))
    CONST["S3"] = S2

    def corr2(a1):
        f = 1.0
        for q in sorted(set(py.factor(3 + 2 ** a1))):
            if q >= 5:
                f *= (1 - 2.0 / q) / (1 - 3.0 / q)
        return f

    def IU1(a, x):
        lo = max(3.0, 2.0 ** a)
        if lo >= x:
            return 0.0
        return simpson(lambda u: np.exp(u) / (u * (u + math.log(3) - a * math.log(2))), math.log(lo), math.log(x), 1 << 12)

    def IU2(a1, a2, x):
        A = a1 + a2
        lo = max(3.0, 2.0 ** a1, 2.0 ** A / 3)
        if lo >= x:
            return 0.0
        return simpson(lambda u: np.exp(u) / (u * (u + math.log(3) - a1 * math.log(2)) * (u + math.log(9) - A * math.log(2))),
                       math.log(lo), math.log(x), 1 << 12)
    out["U_step_constants"] = {
        "one_step": "#{p <= x : v2(3p+c) = a, U(p) prime} ~ (3 S_1 / 2^a) int dp / (ln p ln(3p/2^a)), S_1 = prod_{q>=5} q(q-2)/(q-1)^2",
        "two_steps": "#{p <= x : v's = (a1, a2), U(p), U^2(p) prime} ~ (9 S_2(a1) / 2^(a1+a2)) int dp / (ln p ln(3p/2^a1) ln(9p/2^(a1+a2))), "
                     "S_2(a1) = prod_{q>=5} (1 - w/q)(1 - 1/q)^-3, w = 3 - [q | 3 + 2^a1]",
        "S_1": F(S1, 8), "S_2_generic": F(S2, 8), "S_2_factor_by_a1": {str(a): F(corr2(a), 6) for a in range(1, 9)}}

    for sname, c in SIGNS:
        res = {"checkpoints": []}
        for cp in h["coupling"][sname]:
            x = cp["p_max"]
            eh, lh = cp["ell_hist"], cp["lam_hist"]
            row = {"n_max": cp["n_max"], "p_max": x, "ell_hist": eh, "ell_first_n": cp["ell_first_n"], "ell_first_p": cp["ell_first_p"],
                   "lam_hist": lh, "lam_first_n": cp["lam_first_n"], "lam_first_p": cp["lam_first_p"],
                   "lam_infinite": cp["lam_infinite"], "first_step_prime_by_v": cp["first_step_prime_by_v"]}
            assert sum(eh) == cp["n_max"] - 1 and sum(lh) + cp["lam_infinite"] == cp["n_max"] - 1
            for k, q in enumerate(cp["ell_first_p"]):
                assert (q + c) % 2 ** (k + 1) == 0 or k == 0
            if cp["n_max"] in (N, NCH):
                tch = []
                for k in range(1, KT + 1):
                    obs = sum(eh[k:])
                    pred = 1.5 ** k * S[k] * IT(k, x)
                    tch.append({"k": k, "observed_ell_at_least_k": obs, "predicted": F(pred, 1),
                                "ratio": F(obs / pred, 4), "z": F((obs - pred) / math.sqrt(pred), 2)})
                row["T_chains"] = tch
                byv = cp["first_step_prime_by_v"]
                u1 = []
                tot = 0.0
                for a in range(1, 40):
                    pred = 3 * S1 / 2 ** a * IU1(a, x)
                    tot += pred
                    if a <= 8:
                        u1.append({"v": a, "observed": byv[a] if a < len(byv) else 0, "predicted": F(pred, 1),
                                   "ratio": F((byv[a] if a < len(byv) else 0) / pred, 4)})
                obs1 = sum(lh[1:]) + cp["lam_infinite"]
                assert obs1 == sum(byv)
                tot2 = 0.0
                for a1 in range(1, 40):
                    f = 9 * S2 * corr2(a1)
                    for a2 in range(1, 40):
                        tot2 += f / 2 ** (a1 + a2) * IU2(a1, a2, x)
                obs2 = sum(lh[2:]) + cp["lam_infinite"]
                row["U_steps"] = {"by_v": u1,
                                  "lam_at_least_1": {"observed": obs1, "predicted": F(tot, 1), "ratio": F(obs1 / tot, 4),
                                                     "z": F((obs1 - tot) / math.sqrt(tot), 2)},
                                  "lam_at_least_2": {"observed": obs2, "predicted": F(tot2, 1), "ratio": F(obs2 / tot2, 4),
                                                     "z": F((obs2 - tot2) / math.sqrt(tot2), 2)}}
                row["share_lam_at_least_k"] = [F((sum(lh[k:]) + cp["lam_infinite"]) / (cp["n_max"] - 1), 6) for k in range(1, len(lh))]
                row["share_ell_at_least_k"] = [F(sum(eh[k:]) / (cp["n_max"] - 1), 6) for k in range(1, len(eh))]
            res["checkpoints"].append(row)
        last = h["coupling"][sname][-1]
        q = last["ell_first_p"][-1]
        chain = [q]
        for _ in range(len(last["ell_hist"]) - 1):
            chain.append(T(chain[-1], c))
        assert all(py.is_prime(z) for z in chain) and not (T(chain[-1], c) % 2 == 1 and py.is_prime(T(chain[-1], c)))
        res["longest_T_chain"] = {"n": last["ell_first_n"][-1], "length": len(chain) - 1, "primes": chain}
        q = last["lam_first_p"][-1]
        chain, vs = [q], []
        for _ in range(len(last["lam_hist"]) - 1):
            z, v = U(chain[-1], c)
            chain.append(z)
            vs.append(v)
        assert all(py.is_prime(z) for z in chain) and not py.is_prime(U(chain[-1], c)[0])
        res["longest_finite_U_chain"] = {"n": last["lam_first_n"][-1], "length": len(chain) - 1, "primes": chain, "v": vs,
                                         "next_value (1 or composite)": U(chain[-1], c)[0]}
        lam = arr(fdir, "lam", sname)
        inf = np.flatnonzero(lam[:N + 1] == 255)
        assert len(inf) == [x for x in h["coupling"][sname] if x["n_max"] == N][0]["lam_infinite"]
        lst = []
        for n in inf.tolist():
            z, k = int(PA[n]), 0
            while z not in (5, 7):
                z = U(z, c)[0]
                assert py.is_prime(z)
                k += 1
            lst.append([n, int(PA[n]), k])
        res["coupled_for_ever_to_N [n, P(n), U-steps to the cycle {5,7}]"] = lst
        out[sname] = res
    return out


# ---------------------------------------------------------------------------------------------
# 5. H2: after decoupling (tests A, B', B)
# ---------------------------------------------------------------------------------------------
def reading(counts):
    d0 = counts[DL.index(0)]
    like = [counts[DL.index(d)] for d in D3]
    oth = [counts[DL.index(d)] for d in DO]
    verdict = "excess" if d0 > max(like) else "deficit" if d0 < min(like) else "not distinguished"
    return {"d0": d0, "like_for_like_min": min(like), "like_for_like_max": max(like), "like_for_like_mean": F(sum(like) / len(like), 2),
            "other_min": min(oth), "other_max": max(oth), "reading": verdict,
            "rank_of_d0_among_all_37 (1 = largest)": 1 + sum(1 for x in counts if x > d0), "counts_by_d": counts}


def h2_section(h, fdir, PA):
    out = {"translations": DL, "like_for_like": D3, "other": DO}
    for sname, c in SIGNS:
        ag = h["agreement"][sname]
        res = {k: ag[k] for k in ("population", "population_B", "coupled_for_ever", "y_is_1", "m_below_33", "m_unresolved",
                                  "soft_agreements_at_first_free_step", "largest_derivative_value_in_B",
                                  "unresolved_index_beyond_table", "d0_first_meeting_i", "d0_first_meeting_j")}
        assert ag["m_unresolved"] == 0 and ag["unresolved_index_beyond_table"] == 0
        assert ag["population"] + ag["coupled_for_ever"] + ag["y_is_1"] + ag["m_below_33"] == N - 1
        assert ag["E"][DL.index(0)] + sum(1 for r in ag["soft_list"] if r[3] < 33) <= ag["soft_agreements_at_first_free_step"]
        res["test_A (E)"] = reading(ag["E"])
        res["test_B' (J)"] = reading(ag["J"])
        res["test_B (M)"] = reading(ag["M"])
        res["test_B variant, U^j(y) prime (M_prime)"] = reading(ag["M_prime"])
        res["test_B variant, same step i = j (M_same_index), post hoc"] = reading(ag["M_same_index"])
        decs = []
        for k, dd in enumerate(ag["by_decade"]):
            if dd["population"]:
                decs.append({"n_up_to": 10 ** (k + 3), "population": dd["population"],
                             **{t: {q: reading(dd[t])[q] for q in ("d0", "like_for_like_min", "like_for_like_max", "reading")}
                                for t in ("E", "J", "M") if t != "M" or 10 ** (k + 3) <= NB}})
        res["by_decade"] = decs
        res["first_soft_agreements [n, lam, y, m = R(y), U(y), DT(m) = R(U(y)), agreement length]"] = ag["soft_list"][:20]
        # agreement lengths
        lam = arr(fdir, "lam", sname)[2:N + 1].astype(np.int64)
        alpha = arr(fdir, "alpha", sname)[2:N + 1].astype(np.int64)
        assert int((alpha == 254).sum()) == 0 and int((alpha == 0).sum()) == 0
        cand = np.flatnonzero((alpha == 255) & (lam < 255)) + 2
        forced_inf = (lam == 255)
        soft_forever = []
        for n in cand.tolist():
            z = int(PA[n])
            for _ in range(int(lam[n - 2]) + 1):
                z = U(z, c)[0]
            if z == 1:
                forced_inf[n - 2] = True
            else:
                soft_forever.append(n)
        assert int(forced_inf.sum()) == ag["coupled_for_ever"] + ag["y_is_1"]
        assert bool(np.all(alpha >= np.where(forced_inf, 255, lam + 1)))
        rows = []
        for k in range(1, 17):
            forced = int(((lam + 1 >= k) | forced_inf).sum())
            total = int((alpha >= k).sum())
            rows.append({"k": k, "forced (k <= lam + 1, or for ever)": forced, "all": total, "not_forced": total - forced})
        res["agree_at_every_step_up_to_k"] = rows
        res["agree_for_ever"] = {"forced": int(forced_inf.sum()), "not_forced": len(soft_forever), "not_forced_n": soft_forever[:40]}
        out[sname] = res
    find = {}
    for t in ("test_A (E)", "test_B' (J)", "test_B (M)", "test_B variant, U^j(y) prime (M_prime)",
              "test_B variant, same step i = j (M_same_index), post hoc"):
        r = [out[s][t]["reading"] for s, _ in SIGNS]
        find[t] = {"plus": r[0], "minus": r[1],
                   "finding": bool(r[0] == r[1] and r[0] != "not distinguished")}
    out["readings"] = find
    return out


# ---------------------------------------------------------------------------------------------
# 6. H3: the shadow rho(x) = R(3x+c) / (2 R(x)) along real orbits
# ---------------------------------------------------------------------------------------------
def order2(m):
    d, t = 1, 2 % m
    while t != 1:
        t, d = t * 2 % m, d + 1
    return d


def markov_exact(q, c, steps):
    """Density among primes p of q | U_c^i(p), i = 1..steps (q prime >= 5), as Fractions."""
    d = order2(q)
    w = [None] + [Fraction(1, 2 ** r) / (1 - Fraction(1, 2 ** d)) for r in range(1, d + 1)]
    inv2 = (q + 1) // 2
    pi = [Fraction(0)] + [Fraction(1, q - 1)] * (q - 1)
    out = []
    for _ in range(steps):
        new = [Fraction(0)] * q
        for x in range(q):
            if pi[x]:
                t = (3 * x + c) % q
                for r in range(1, d + 1):
                    t = t * inv2 % q
                    new[t] += pi[x] * w[r]
        pi = new
        out.append(pi[0])
    return out


def markov_float(m, q, c, steps):
    """The same for the modulus m = q^e in floating point: pi'(z) = (pi_w(2z) + pi'(2z)) / 2, pi_w the law of 3x + c."""
    idx = np.arange(m)
    pi = np.where(idx % q != 0, 1.0, 0.0)
    pi /= pi.sum()
    src = ((idx - c) * pow(3, -1, m)) % m
    sig = (2 * idx) % m
    out = []
    for _ in range(steps):
        pw = pi[src]
        new = np.zeros(m)
        for _ in range(64):
            new = 0.5 * (pw[sig] + new[sig])
        pi = new
        out.append(float(pi[0]))
    return out


def h3_section(h, py, fdir):
    out = {}
    ln2, ln3 = math.log(2), math.log(3)
    out["ln(3/8)"] = F(ln3 - 3 * ln2)
    # (b) one step, at primes and at all integers prime to 6 of a window
    bins = h["bins"]["mean_g"]
    xs = []
    for b in range(len(bins)):
        a, r = 9 + b // 8, b % 8
        xs.append(math.log(((8 + r) << (a - 3)) + (1 << (a - 4))))
    sel = [b for b in range(len(bins)) if 9 + b // 8 >= 20]
    kappa = float(np.polyfit([xs[b] for b in sel], [bins[b] for b in sel], 1)[0])
    out["generic_integers"] = {
        "exact_mean_g_in_bins_from": {"2^10": F(bins[8]), "2^15": F(bins[48]), "2^20": F(bins[88]), "2^25": F(bins[128]),
                                      "2^30": F(bins[168])},
        "kappa (least-squares slope of the exact bin means of g against ln x, 2^20 <= x < 2^32)": F(kappa),
        "heuristic_generic_mean_ln_rho = ln(3/8) + kappa ln(4/3)": F(ln3 - 3 * ln2 + kappa * math.log(4 / 3))}
    for sname, c in SIGNS:
        res = {}
        d1 = h["dt"][sname]
        n1 = N - 1
        lhs = d1["sum_ln_DT_over_n"]
        rhs = n1 * ln3 - d1["sum_v"] * ln2 + d1["sum_ln_1_plus_c_over_3p"] + d1["sum_ln_P_over_n"] - d1["sum_g_y"]
        assert close(lhs, rhs, 1e-9)
        res["at_primes P(n), 2 <= n <= N"] = {
            "mean_v": F(d1["sum_v"] / n1), "mean_g(p) = mean ln(P(n)/n)": F(d1["sum_ln_P_over_n"] / n1),
            "mean_g(U(p))": F(d1["sum_g_y"] / n1), "mean_ln_rho = mean ln(DT(n)/n) - ln 2": F(lhs / n1 - ln2),
            "mean_ln(DT(n)/n)": F(lhs / n1), "identity_checked": "sum ln(DT/n) = sum [ln 3 - v ln 2 + ln(1 + c/(3p)) + g(p) - g(U(p))]",
            "U(p) prime": d1["y_prime"], "U(p) composite": d1["y_composite"], "U(p) = 1": d1["y_is_1"],
            "mean ln(P(R(y))/y) over composite y = U(p)": F(d1["sum_ln_J_over_y"] / d1["y_composite"]),
            "composite y with P(R(y)) >= y": d1["J_at_least_y"], "DT(n) > n": d1["image_above_n"]}
        w = h["window"][sname]
        assert w["dropped"] == 0 and close(w["exact_sum_g_x"], sum(w["sum_g_x"]), 1e-10) and w["exact_count"] == sum(w["count"])
        tot = sum(w["count"])
        rows = []
        for k in range(1, 7):
            cn = w["count"][k]
            rows.append({"Omega": k if k < 6 else "6+", "count": cn, "share": F(cn / tot), "mean_ln_rho": F(w["sum_ln_rho"][k] / cn),
                         "mean_g(x)": F(w["sum_g_x"][k] / cn), "mean_g(U(x))": F(w["sum_g_Ux"][k] / cn), "mean_v": F(w["sum_v"][k] / cn)})
        res["window, all x prime to 6 in [10^8, 10^8 + 3*10^6)"] = {
            "count": tot, "mean_ln_rho": F(sum(w["sum_ln_rho"]) / tot), "mean_g(x)": F(sum(w["sum_g_x"]) / tot),
            "mean_g(U(x))": F(sum(w["sum_g_Ux"]) / tot), "mean_v": F(sum(w["sum_v"]) / tot), "by_Omega(x)": rows}
        # (a) complete real orbits: the budget
        rl = h["real"][sname]
        assert rl["unresolved"] == 0
        st = rl["odd_steps_total"]
        sum_ln_p = d1["sum_ln_P_over_n"] + rl["sum_ln_n"]
        sum_ln_end = sum(cn * math.log(int(z)) for z, cn in rl["end_counts"].items())
        real_part = -ln2 - (sum_ln_p - sum_ln_end) / st
        deficit_part = (d1["sum_ln_P_over_n"] - (sum_ln_end - rl["sum_ln_R_end"])) / st
        total = -ln2 - (rl["sum_ln_n"] - rl["sum_ln_R_end"]) / st
        assert close(total, real_part + deficit_part, 1e-12)
        res["complete_orbits of P(n), 2 <= n <= N, to the first cycle member"] = {
            "odd_steps": st, "mean_odd_steps": F(st / n1, 4),
            "mean_ln_rho_per_odd_step = -ln 2 - (sum ln n - sum ln R(end)) / steps": F(total),
            "of which -ln 2 - (sum ln P(n) - sum ln end) / steps (the real orbit alone)": F(real_part),
            "of which (sum g(P(n)) - sum g(end)) / steps (the index deficit given up)": F(deficit_part),
            "by_decade [n from, n to, starts, mean odd steps, mean ln rho]":
                [[10 ** r["decade"], 10 ** (r["decade"] + 1) - 1, r["starts"], F(r["odd_steps"] / r["starts"], 3),
                  F(-ln2 - (r["sum_ln_n"] - r["sum_ln_R_end"]) / r["odd_steps"])] for r in rl["by_decade"]],
            "first_cycle_member_reached": rl["end_counts"], "largest_value_on_an_orbit (n <= N2)": rl["largest_real_value"]}
        # E1
        e1 = h["E1"][sname]
        ns = e1["starts"]
        t1 = {"starts": ns}
        zmax = 0.0
        for q in (5, 7, 11, 13):
            ex = markov_exact(q, c, 12)
            fl = markov_float(q, q, c, 12)
            assert all(abs(float(a) - b) < 1e-12 for a, b in zip(ex, fl))
            zs = []
            for i in range(12):
                dlt = float(ex[i])
                zs.append((e1[str(q)][i] - ns * dlt) / math.sqrt(ns * dlt * (1 - dlt)))
            zmax = max(zmax, max(abs(z) for z in zs))
            t1[str(q)] = {"exact_density_steps_1_to_4": [str(x) for x in ex[:4]],
                          "exact_density": [F(float(x), 8) for x in ex],
                          "observed_share": [F(e1[str(q)][i] / ns, 8) for i in range(12)], "z": [F(z, 2) for z in zs]}
        t1["largest_abs_z_of_48"] = F(zmax, 2)
        t1["largest_abs_z_steps_1_to_8"] = F(max(abs(z) for q in (5, 7, 11, 13) for z in t1[str(q)]["z"][:8]), 2)
        us = arr(fdir, "usteps", sname, np.uint16)[7:N + 1]
        t1["starts_already_on_a_cycle_at_step_i (i = 1..12)"] = [int((us <= i).sum()) for i in range(1, 13)]
        res["E1"] = t1
        # E2
        e = h["E2"][sname]
        pp = py.PL
        D = [0.0] * 16
        Dc = [0.0] * 16
        npow = 0
        for i, q in enumerate(pp):
            if q > 2000:
                break
            if q < 5:
                continue
            hq = math.log(q / (i + 1))
            pw = q
            while pw <= 2000:
                dl = markov_float(pw, q, c, 16)
                npow += 1
                for k in range(16):
                    D[k] += hq * (dl[k] - 1.0 / pw)
                    Dc[k] += (hq - kappa * math.log(q)) * (dl[k] - 1.0 / pw)
                pw *= q
        steps = []
        for i in range(17):
            t = e["tuples"][i]
            mt = e["sum_diff"][i] / t
            st_ = math.sqrt(max(e["sum_diff_squared"][i] / t - mt * mt, 0.0) / t)
            gcn = e["gen_count"][i]
            mg = e["gen_sum_diff"][i] / gcn
            sg = math.sqrt(max(e["gen_sum_diff_squared"][i] / gcn - mg * mg, 0.0) / gcn)
            row = {"step": i, "tuples": t, "dropped_x_below_1000": e["dropped_x_below_1000"][i],
                   "dropped_factor_above_2^32": e["dropped_factor_above_LIM"][i],
                   "mean_ln_x": F(e["sum_ln_x"][i] / t, 4), "mean_g_orbit": F(e["sum_g"][i] / t),
                   "mean_g_translates": F(e["sum_g_translates"][i] / t), "D": F(mt), "D_se": F(st_), "D_z": F(mt / st_, 2),
                   "prime_share_orbit": F(e["prime_orbit"][i] / t), "prime_share_translates": F(e["prime_translates"][i] / (4 * t)),
                   "mean_Omega_orbit": F(e["omega_orbit"][i] / t, 4), "mean_Omega_translates": F(e["omega_translates"][i] / (4 * t), 4),
                   "gen_count": gcn, "gen_dropped_no_bin": e["gen_dropped_no_bin"][i], "D_gen": F(mg), "D_gen_se": F(sg),
                   "D_gen_z": F(mg / sg, 2), "gen_prime_share_orbit": F(e["gen_prime_orbit"][i] / gcn),
                   "gen_prime_share_exact_bins": F(e["gen_sum_prime_share_ref"][i] / gcn),
                   "gen_mean_g_exact_bins": F(e["gen_sum_ref"][i] / gcn)}
            if i >= 1:
                row["Delta_predeclared"] = F(D[i - 1])
                row["Delta_corrected_post_hoc"] = F(Dc[i - 1])
            if i < 16:
                row["mean_ln_rho_of_this_step"] = F(e["sum_ln_rho"][i] / e["count_ln_rho"][i])
                row["mean_v_of_this_step"] = F(e["sum_v"][i] / e["count_ln_rho"][i], 4)
            steps.append(row)

        def bulk(nb, sm, sq):
            mean = sm / nb
            se = math.sqrt(max(sq / nb - mean * mean, 0.0) / nb)
            return {"orbits": nb, "mean": F(mean), "se": F(se), "z": F(mean / se, 2),
                    "reading": "like a residue-matched random integer" if abs(mean) <= 3 * se else "not like one"}
        res["E2"] = {"orbits": e["orbits"], "prime_powers_in_Delta": npow, "steps": steps,
                     "bulk_steps_6_to_16_translates (predeclared)": bulk(e["bulk_orbits"], e["bulk_sum"], e["bulk_sum_squared"]),
                     "bulk_steps_6_to_16_exact_bins (post hoc reference)": bulk(e["gen_bulk_orbits"], e["gen_bulk_sum"], e["gen_bulk_sum_squared"]),
                     "hist_g_orbit_steps_6_to_16 (bins of 0.25)": e["hist_g_orbit_steps_6_to_16"],
                     "hist_g_translates_steps_6_to_16 (bins of 0.25)": e["hist_g_translates_steps_6_to_16"]}
        out[sname] = res
    return out


# ---------------------------------------------------------------------------------------------
# 7. H4: earlier structures in the graph of DT_c; tests C and D
# ---------------------------------------------------------------------------------------------
def class_codes(x, lo, hi, minc=10 ** 4):
    """Codes 0..K-1 for the byte values of x; values with fewer than minc members in [lo, hi] share one code."""
    cnt = np.bincount(x[lo:hi + 1], minlength=256)
    lut = np.full(256, -1, dtype=np.int64)
    names = []
    for v in range(256):
        if cnt[v] >= minc:
            lut[v] = len(names)
            names.append(v)
    if int(cnt[lut < 0].sum()) > 0:
        lut[lut < 0] = len(names)
        names.append("other")
    return lut[x], len(names), names


def chi2(Tb):
    """Pearson chi-square of each table in an array (..., A, B) of counts; empty rows and columns are ignored."""
    Tb = Tb.astype(np.float64)
    r, cc, n = Tb.sum(-1, keepdims=True), Tb.sum(-2, keepdims=True), Tb.sum((-1, -2), keepdims=True)
    with np.errstate(divide="ignore", invalid="ignore"):
        E = r * cc / n
        X = np.where(E > 0, (Tb - E) ** 2 / np.where(E > 0, E, 1.0), 0.0)
    df = np.maximum((r > 0).sum(-2)[..., 0] - 1, 0) * np.maximum((cc > 0).sum(-1)[..., 0] - 1, 0)
    return X.sum((-1, -2)), df


def test_C(h, fdir):
    out = {"statistic": "X2_d = Pearson chi-square of the table (beta(n + d), kappa(n))",
           "ranges": {"predeclared": [31, N - 30], "replication (post hoc)": [N + 1, N2 - 30]}}
    for sname, c in SIGNS:
        beta, kap, v, tr = arr(fdir, "basin", sname), arr(fdir, "rcls", sname), arr(fdir, "v", sname), arr(fdir, "trans", sname)
        assert int((beta[1:N2 + 1] >= 253).sum()) == 0
        cyc = [cy["cycle"] for cy in h["graph"][sname]["cycles"]]
        res = {}
        for label, lo, hi in (("predeclared", 31, N - 30), ("replication (post hoc)", N + 1, N2 - 30)):
            bc, KB, nb = class_codes(beta, lo, hi)
            kc, KK, nk = class_codes(kap, lo, hi)
            vs = np.minimum(v, 6).astype(np.int64)
            x2, x2v = [], []
            for d in DL:
                code = bc[lo + d:hi + 1 + d] * KK + kc[lo:hi + 1]
                tb = np.bincount(code, minlength=KB * KK).reshape(KB, KK)
                x2.append(float(chi2(tb)[0]))
                if d == 0:
                    t0 = tb
                code += vs[lo:hi + 1] * (KB * KK)
                tb = np.bincount(code, minlength=7 * KB * KK).reshape(7, KB, KK)
                xx, df = chi2(tb)
                x2v.append(float(xx.sum()))
                dfv = int(df.sum())
            r = reading([F(x, 3) for x in x2])
            rv = reading([F(x, 3) for x in x2v])
            row = {"n_from": lo, "n_to": hi, "derivative_classes (least element of the cycle, or 'other')":
                   [cyc[b][0] if b != "other" else b for b in nb], "real_classes": nk,
                   "table_d0 (rows derivative classes, columns real classes)": t0.tolist(),
                   "degrees_of_freedom": (KB - 1) * (KK - 1), "X2": r,
                   "X2 summed over the classes of min(v, 6) (post hoc)": {"degrees_of_freedom": dfv, **rv}}
            if label == "predeclared":
                tcl = np.array([0, 1, 2, 3, 4, 4, 5, 5, 5, 5] + [6] * 246, dtype=np.int64)[tr[lo:hi + 1]]
                code = (tcl * KB + bc[lo:hi + 1]) * KK + kc[lo:hi + 1]
                tb = np.bincount(code, minlength=7 * KB * KK).reshape(7, KB, KK)
                xx, df = chi2(tb)
                row["X2_0 by transient length of n (post hoc) [transient from, to, n, X2, degrees of freedom]"] = [
                    [a, b, int(tb[i].sum()), F(xx[i], 2), int(df[i])]
                    for i, (a, b) in enumerate(((0, 0), (1, 1), (2, 2), (3, 3), (4, 5), (6, 9), (10, 255)))]
            res[label] = row
        out[sname] = res
    r = [out[s]["predeclared"]["X2"]["reading"] for s, _ in SIGNS]
    out["reading"] = {"plus": r[0], "minus": r[1], "finding": bool(r[0] == r[1] and r[0] != "not distinguished"),
                      "replication": {s: out[s]["replication (post hoc)"]["X2"]["reading"] for s, _ in SIGNS}}
    return out


def pb_dist(ps):
    d = np.zeros(len(ps) + 1)
    d[0] = 1.0
    for i, q in enumerate(ps):
        d[1:i + 2] = d[1:i + 2] * (1 - q) + d[0:i + 1] * q
        d[0] *= (1 - q)
    return d


def two_sided(d, k):
    return float(d[d <= d[k] * (1 + 1e-9)].sum())


def test_D_one(S, basin, trans, lam, cyc, seed_stream):
    S = sorted(S)
    Sset = set(S)
    comp = [np.array([s + 6 * j for j in range(-100, 101) if j != 0 and 2 <= s + 6 * j <= N and (s + 6 * j) not in Sset]) for s in S]
    Sa = np.array(S)
    res = {"size": len(S), "least_comparison_set": int(min(len(cm) for cm in comp))}

    def exact(obs, ps):
        d = pb_dist(ps)
        return {"observed": int(obs), "expected": F(ps.sum(), 3), "sd": F(math.sqrt(float((ps * (1 - ps)).sum())), 3),
                "p_two_sided": F(two_sided(d, int(obs)), 5)}
    ps0 = np.array([float((basin[cm] == 0).mean()) for cm in comp])
    prim = exact((basin[Sa] == 0).sum(), ps0)
    d0 = pb_dist(ps0)
    rej = [k for k in range(len(S) + 1) if two_sided(d0, k) < 0.05]
    prim["power_at_shift"] = {("%+.1f" % dl): F(float(pb_dist(np.clip(ps0 + dl, 0, 1))[rej].sum()), 3)
                              for dl in (-0.3, -0.2, -0.1, 0.1, 0.2, 0.3)}
    prim["reading"] = "no difference shown" if prim["p_two_sided"] >= 0.05 else "difference at the 5% level"
    res["primary: basin of the fixed point 1"] = prim
    big = [i for i, s in enumerate(S) if s > 600]
    if 0 < len(big) < len(S):
        res["primary restricted to s > 600 (post hoc)"] = {"size": len(big), **exact((basin[Sa[big]] == 0).sum(), ps0[big])}
    sec = {}
    for b in range(1, len(cyc)):
        ps = np.array([float((basin[cm] == b).mean()) for cm in comp])
        sec["basin of the cycle through %d" % cyc[b][0]] = exact((basin[Sa] == b).sum(), ps)
    ps = np.array([float((lam[cm] >= 1).mean()) for cm in comp])
    sec["lam >= 1"] = exact((lam[Sa] >= 1).sum(), ps)
    obs = float(trans[Sa].mean())
    draws = np.zeros(100000)
    for cm in comp:
        draws += trans[cm][seed_stream.randint(0, len(cm), size=100000)]
    draws /= len(S)
    sec["mean transient"] = {"observed": F(obs, 4), "mean_of_draws": F(draws.mean(), 4), "sd_of_draws": F(draws.std(), 4),
                             "p_two_sided": F(float((np.abs(draws - draws.mean()) >= abs(obs - draws.mean()) - 1e-12).mean()), 5)}
    res["secondary (uncorrected)"] = sec
    return res


def h4_section(h, fdir, PA, py, TN, LD):
    out = {}
    rs = np.random.RandomState(20261217)
    for sname, c in SIGNS:
        res = {}
        cyc = [cy["cycle"] for cy in h["graph"][sname]["cycles"]]
        basin, trans = arr(fdir, "basin", sname), arr(fdir, "trans", sname)
        gate, dt = arr(fdir, "gate", sname, np.uint32), arr(fdir, "dt", sname, np.uint32)
        lam, ell, alpha = arr(fdir, "lam", sname), arr(fdir, "ell", sname), arr(fdir, "alpha", sname)

        def locate(n):
            return [n, int(PA[n]), cyc[basin[n]][0], int(trans[n]), int(ell[n]), int(lam[n]), int(alpha[n]) if n <= N else None, int(gate[n])]
        res["columns"] = "[n, P(n), least element of the cycle of DT_c reached, transient, ell, lam (255 = for ever), agreement length (255 = for ever; null above 10^7), gate]"
        # anatomy of the cycles
        an = []
        for cy in h["graph"][sname]["cycles"]:
            stp = []
            ncoupled = 0
            for z in cy["cycle"]:
                if z == 1:                      # DT_c(1) = R(T_c(2)) = R(1) = 1 by definition
                    stp.append([1, 2, None, 1, "1", 1])
                    continue
                q = py.P(z)
                y, v = U(q, c)
                f = sorted(py.factor(y))
                coupled = len(f) == 1
                ncoupled += coupled
                assert py.DT(z, c) == cy["cycle"][(cy["cycle"].index(z) + 1) % len(cy["cycle"])]
                stp.append([z, q, v, y, "prime" if coupled else "1" if y == 1 else "*".join(map(str, f)), py.DT(z, c)])
            an.append({"cycle": cy["cycle"], "basin_to_N": cy["basin"], "share_to_N": F(cy["basin"] / N), "basin_to_N2": cy["basin_to_N2"],
                       "share_to_N2": F(cy["basin_to_N2"] / N2), "longest_transient_to_N": cy["longest_transient"],
                       "least_start_attaining_it": cy["least_start_attaining_it"], "coupled_steps": ncoupled,
                       "steps [z, P(z), v, U(P(z)), its factorisation, DT(z)]": stp})
        res["cycles"] = an
        res["cycles_with_every_step_coupled"] = [a["cycle"] for a in an if a["coupled_steps"] == len(a["cycle"])]
        g = h["graph"][sname]
        res["starts_not_reaching_a_cycle"] = {"to_N": g["failed_starts"], "to_N2": g["failed_starts_to_N2"]}
        res["largest_value_visited"] = {"to_N": g["largest_value_visited"], "to_N2": g["largest_value_visited_to_N2"]}
        # gates
        gt = {}
        b_, t_, g_ = basin[2:N + 1], trans[2:N + 1], gate[2:N + 1]
        for b, cy in enumerate(cyc):
            gs, cn = np.unique(g_[(b_ == b) & (t_ >= 1)], return_counts=True)
            order = np.lexsort((gs, -cn))
            tot = int(cn.sum())
            gt["cycle through %d" % cy[0]] = {
                "starts_with_transient_at_least_1": tot, "distinct_gates": len(gs),
                "largest [gate, P(gate), cycle member entered, starts, share]":
                    [[int(gs[i]), int(PA[gs[i]]) if gs[i] <= NT else None, int(dt[gs[i]]) if gs[i] <= NT else None, int(cn[i]), F(cn[i] / tot, 5)]
                     for i in order[:6]]}
            if cy == [1]:
                allg = [int(x) for x in gs]
                assert all(x <= NT for x in allg)
                if c == 1:
                    assert allg == [3]
                else:
                    for x in allg:
                        w = 3 * int(PA[x]) - 1
                        assert w & (w - 1) == 0
                    gt["cycle through 1"]["all gates [n, P(n), a with 3P(n) - 1 = 2^a]"] = [[x, int(PA[x]), (3 * int(PA[x]) - 1).bit_length() - 1] for x in allg]
        res["gates (the index with transient 1 on the orbit of a start), starts 2 <= n <= N"] = gt
        # return indices
        ret = h["real"][sname]["return_indices"]
        res["return_indices_to_N2"] = [locate(n) for n in ret]
        on_cycle = [n for n in ret if trans[n] == 0]
        res["return_indices_on_a_cycle"] = on_cycle
        # square sources
        key = "c=+1,L=1" if c == 1 else "c=-1,L=1"
        recs = LD["squares"][key]["nonterminal"]
        ver = skip = 0
        for j, n, m, pn, pm, _, _ in recs:
            if n > NT or m > NT:
                skip += 1
                continue
            a, b = n, int(PA[n])
            assert b == pn and int(PA[m]) == pm
            for _ in range(j):
                a, b = T(a, c), T(b, c)
            assert a == m and b == pm
            ver += 1
        src_all = sorted(set(r[1] for r in recs))
        src = [n for n in src_all if n <= N]
        res["nonterminal_squares"] = {"records": len(recs), "verified_here (T^j(n) = m and T^j(P(n)) = P(m))": ver,
                                      "not_verified (index above N2 + 64)": skip, "sources": len(src_all), "sources_to_N": len(src),
                                      "sources_to_N2": sum(1 for n in src_all if n <= N2)}
        sa = np.array(src)
        res["square_sources_to_N by basin [least cycle element, sources, share, share of all n <= N]"] = [
            [cy[0], int((basin[sa] == b).sum()), F((basin[sa] == b).mean(), 5), F(h["graph"][sname]["cycles"][b]["basin"] / N, 5)]
            for b, cy in enumerate(cyc)]
        res["square_sources_to_N on a cycle"] = [int(n) for n in sa[trans[sa] == 0]]
        res["records [j, n, m, P(n), P(m), ., .] with n on a cycle"] = [r for r in recs if r[1] <= N and trans[r[1]] == 0]
        res["records with j = 1 (then DT_c(n) = T_c(n) = m is a coupled step)"] = [r for r in recs if r[0] == 1]
        for r in recs:
            if r[0] == 1:
                assert py.DT(r[1], c) == r[2] == T(r[1], c)
        res["square_sources_to_N: share with lam >= 1"] = F((lam[sa] >= 1).mean(), 5)
        res["all n <= N: share with lam >= 1"] = F((lam[2:N + 1] >= 1).mean(), 5)
        vv = arr(fdir, "v", sname)
        res["square_sources_to_N: mean v2(3P(n)+c)"] = F(vv[sa].mean(), 4)
        bal = LD["structure"]["c=+1" if c == 1 else "c=-1"]["balanced_squares (delta = 0, m != 1)"]
        res["balanced_squares [j, n, m] and the location of n and of m"] = [[r[0], r[1], r[2], locate(r[1]), locate(r[2])] for r in bal]
        res["five_step_square_sources"] = [locate(n) for n in h["real"][sname]["five_step_squares"]]
        # test D
        retN = [n for n in ret if n <= N]
        assert len(retN) == ANCHORS[sname]["returns_to_2e7"]
        res["test_D"] = {"return_indices": test_D_one(retN, basin, trans, lam, cyc, rs),
                         "nonterminal_square_sources": test_D_one(src, basin, trans, lam, cyc, rs)}
        out[sname] = res
    # the orbit of 83 = P(23) under U_+ and its shadow
    z, rows = 83, []
    while True:
        r = py.R(z)
        rows.append([z, r, "prime" if py.is_prime(z) else "composite" if z > 1 else "1"])
        if z == 1:
            break
        z = U(z, 1)[0]
    for i in range(len(rows) - 1):
        if rows[i][2] == "prime":
            assert py.DT(rows[i][1], 1) == rows[i + 1][1]
    out["real_orbit_of_83 [U_+^k(83), R of it, kind]"] = rows
    out["derivative_orbit_of_23"] = [23, py.DT(23, 1), py.DT(py.DT(23, 1), 1), py.DT(py.DT(py.DT(23, 1), 1), 1)]
    ps = [out[sn]["test_D"][lst]["primary: basin of the fixed point 1"]["p_two_sided"]
          for sn, _ in SIGNS for lst in ("return_indices", "nonterminal_square_sources")]
    out["test_D_summary"] = {"primary_p_values [plus returns, plus sources, minus returns, minus sources]": ps,
                             "least": min(ps),
                             "probability that the least of 4 independent uniform p-values is this small (post hoc remark)":
                                 F(1 - (1 - min(ps)) ** 4, 4)}
    return out


# ---------------------------------------------------------------------------------------------
# 8. H5: the two signs
# ---------------------------------------------------------------------------------------------
def h5_section(h, fdir, PA, py):
    out = {}
    vp, vm = arr(fdir, "v", "plus")[2:NT + 1], arr(fdir, "v", "minus")[2:NT + 1]
    assert bool(np.all((vp == 1) ^ (vm == 1)))
    assert bool(np.all(np.where(PA[2:NT + 1] % 4 == 3, vp == 1, vm == 1)))
    out["exactly_one_of_v2(3p+1), v2(3p-1)_is_1, checked for 2 <= n <= N2 + 64"] = True
    lp, lm = arr(fdir, "lam", "plus")[2:N + 1], arr(fdir, "lam", "minus")[2:N + 1]
    ep, em = arr(fdir, "ell", "plus")[2:N + 1], arr(fdir, "ell", "minus")[2:N + 1]
    assert int(((ep >= 1) & (em >= 1)).sum()) == 0
    p4 = PA[2:N + 1] % 4
    assert bool(np.all(p4[ep >= 1] == 3)) and bool(np.all(p4[em >= 1] == 1))
    a, b = int((lp >= 1).sum()), int((lm >= 1).sum())
    both = int(((lp >= 1) & (lm >= 1)).sum())
    out["n <= N with ell_+ >= 1 and ell_- >= 1"] = 0
    out["n <= N with lam_+ >= 1"] = a
    out["n <= N with lam_- >= 1"] = b
    out["n <= N with both"] = both
    out["both, if independent (a b / (N - 1))"] = F(a * b / (N - 1), 1)
    # Bateman-Horn for p, (3p+1)/2^a, (3p-1)/2^b all prime: one of a, b is 1; w(2) = 0, w(3) = 1, w(q) = 3 for q >= 5
    x, pred = float(PA[N]), 0.0
    for bb in range(2, 40):
        lo = max(3.0, 2.0 ** bb)
        if lo < x:
            pred += 2 * 9 * CONST["S3"] / 2 ** bb * simpson(
                lambda u: np.exp(u) / (u * (u + math.log(1.5)) * (u + math.log(3) - bb * math.log(2))), math.log(lo), math.log(x), 1 << 12)
    out["both, predicted (Bateman-Horn, HEURISTIC): 2 sum_{b>=2} (9 S / 2^b) int dp / (ln p ln(3p/2) ln(3p/2^b)), S = prod_{q>=5} (1-3/q)(1-1/q)^-3"] = F(pred, 1)
    out["both, observed / predicted"] = F(both / pred, 4)
    for n in range(2, 2001):
        q = py.P(n)
        w = 9 * q * q - 1
        assert py.DT(n, 1) * py.DT(n, -1) == py.R(w >> ((w & -w).bit_length() - 1))
        assert py.R(3 * q) == 2 * n
    out["DT_+(n) DT_-(n) = R(9 P(n)^2 - 1) and R(3 P(n)) = 2n, checked for 2 <= n <= 2000"] = True
    dp, dm = arr(fdir, "dt", "plus", np.uint32)[2:N + 1], arr(fdir, "dt", "minus", np.uint32)[2:N + 1]
    out["n <= N with DT_+(n) = DT_-(n)"] = int((dp == dm).sum())
    out["n <= N with DT_+(n) > DT_-(n)"] = int((dp > dm).sum())
    out["first n with DT_+(n) = DT_-(n)"] = [int(x) + 2 for x in np.flatnonzero(dp == dm)[:12]]
    for sname, c in SIGNS:
        d1, g = h["dt"][sname], h["graph"][sname]
        out[sname] = {"cycles": len(g["cycles"]), "cycle_lengths": [len(cy["cycle"]) for cy in g["cycles"]],
                      "share_of_the_basin_of_1_to_N": F(g["cycles"][0]["basin"] / N), "half_prime": d1["half_prime"],
                      "U(p) prime": d1["y_prime"], "mean_ln(DT(n)/n)": F(d1["sum_ln_DT_over_n"] / (N - 1)),
                      "mean_v": F(d1["sum_v"] / (N - 1)), "DT(n) > n": d1["image_above_n"]}
    return out


# ---------------------------------------------------------------------------------------------
def main():
    t0 = time.time()
    reuse = sys.argv[sys.argv.index("--reuse") + 1] if "--reuse" in sys.argv else None
    tmp = reuse or tempfile.mkdtemp(prefix="index_derivative_orbits_")
    try:
        os.makedirs(tmp, exist_ok=True)
        exe = os.path.join(tmp, "helper")
        if not os.path.exists(exe):
            subprocess.run(["g++", "-O2", "-std=c++17", "-o", exe, CPP], check=True)
        sdir, fdir = os.path.join(tmp, "small"), os.path.join(tmp, "full")
        hs = run_helper(exe, sdir, **SMALL)
        log("%7.1f s  helper, small range" % (time.time() - t0))
        h = run_helper(exe, fdir, N=N, N2=N2, NCH=NCH, NB=NB, LIMLOG=33)
        log("%7.1f s  helper, full range" % (time.time() - t0))
        assert h["params"] == {"N": N, "N2": N2, "NCH": NCH, "NB": NB, "LIMLOG": 33, "E2STEP": 100, "E2MAX": N,
                               "X0": 10 ** 8, "XL": 3 * 10 ** 6}
        assert h["dt_unresolved_total"] == 0
        with open(os.path.join(HERE, "index_translation_null_results.json")) as f:
            TN = json.load(f)
        with open(os.path.join(HERE, "index_ladders_results.json")) as f:
            LD = json.load(f)

        OUT["source_commit"] = SOURCE_COMMIT
        OUT["predeclared"] = PREDECLARED.strip("\n").split("\n")
        OUT["changes_after_first_run"] = CHANGES_AFTER_FIRST_RUN
        OUT["parameters"] = {"N": N, "N2": N2, "coupling_census_to": NCH, "test_B_to": NB, "primes_tabulated_below": "2^33",
                             "primes_below_2^33": h["primes_below_LIM"], "small_range": SMALL}
        rep, py = small_range_check(hs, sdir)
        OUT["small_range_python_check"] = rep
        log("%7.1f s  small range recomputed in Python" % (time.time() - t0))
        s, PA, pf = big_sieve()
        log("%7.1f s  numpy sieve" % (time.time() - t0))
        OUT["full_range_numpy_check"] = full_range_check(h, fdir, s, PA, py)
        del s
        OUT["regression"] = regression(h, py, PA, TN)
        log("%7.1f s  full-range checks and regressions" % (time.time() - t0))
        OUT["H1_coupling"] = h1_section(h, py, pf, fdir, PA)
        del pf
        log("%7.1f s  H1" % (time.time() - t0))
        OUT["H2_after_decoupling"] = h2_section(h, fdir, PA)
        log("%7.1f s  H2" % (time.time() - t0))
        OUT["H3_shadow"] = h3_section(h, py, fdir)
        log("%7.1f s  H3" % (time.time() - t0))
        OUT["H4_structures"] = h4_section(h, fdir, PA, py, TN, LD)
        log("%7.1f s  H4" % (time.time() - t0))
        OUT["H4_test_C"] = test_C(h, fdir)
        log("%7.1f s  test C" % (time.time() - t0))
        OUT["H5_signs"] = h5_section(h, fdir, PA, py)
        OUT["unresolved"] = {
            "DT values without an exact index": h["dt_unresolved_total"],
            "starts <= N2 not reaching a cycle": {sn: h["graph"][sn]["failed_starts_to_N2"] for sn, _ in SIGNS},
            "real orbits cut": {sn: h["real"][sn]["unresolved"] for sn, _ in SIGNS},
            "tests A, B', B: m without an exact index": {sn: h["agreement"][sn]["m_unresolved"] for sn, _ in SIGNS},
            "test B: derivative values beyond the table": {sn: h["agreement"][sn]["unresolved_index_beyond_table"] for sn, _ in SIGNS},
            "E2 tuples dropped (x < 1000; prime factor above 2^32), all 17 steps": {
                sn: [sum(h["E2"][sn]["dropped_x_below_1000"]), sum(h["E2"][sn]["dropped_factor_above_LIM"])] for sn, _ in SIGNS},
            "window values dropped": {sn: h["window"][sn]["dropped"] for sn, _ in SIGNS}}
        json.dump(OUT, sys.stdout, indent=1)
        sys.stdout.write("\n")
        log("%7.1f s  done; peak memory: helper %.2f GB, python %.2f GB" % (
            time.time() - t0, resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss / 1e6,
            resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 1e6))
    finally:
        if not reuse:
            shutil.rmtree(tmp, ignore_errors=True)


if __name__ == "__main__":
    main()
