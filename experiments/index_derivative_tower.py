#!/usr/bin/env python3
"""Checker for research/Index-derivative-tower.md.

    python3 experiments/index_derivative_tower.py > experiments/index_derivative_tower_results.json

Recomputes every number quoted in the note and asserts the regressions.  Needs Python 3.8+ (standard
library only) and g++ with C++17.  The census helper index_derivative_tower.cpp is compiled into a
temporary directory.  One core; the running time and memory are stated in the note.

    python3 experiments/index_derivative_tower.py --quick     reduced census ranges, for a fast smoke test

Notation.  P(k) is the k-th prime, P(1) = 2.  R(n) is the product of the indices of the prime factors of n
with multiplicity.  T_c(x) = x/2 for even x and (3x+c)/2 for odd x.  g is the edge count and h the height
of the prime-index tree.  M is the forest polynomial and E(n) = M(n)(1, omega).
"""
import hashlib
import itertools
import json
import math
import os
import resource
import shutil
import subprocess
import sys
import tempfile
from array import array
from fractions import Fraction

# ---------------------------------------------------------------------------------------------
# PREDECLARED TESTS.  This block was written on 17 December 2026 before the helper was run with
# mi=1 or lat=1, that is, before any of these statistics had been computed on any range.
# The helper index_derivative_tower.cpp implements exactly this.  Any later change is listed in
# CHANGES_AFTER_FIRST_RUN below and in the note.
# ---------------------------------------------------------------------------------------------
PREDECLARED = {
    "written": "2026-12-17, before the first computation of any of these statistics",
    "question": "Does the tree change at the +-1 step carry information about the following parity word "
                "beyond what residues explain?",
    "population": "every odd x with 3 not dividing x in the stated range, for c = +1 and c = -1 separately",
    "primary_range": [1000000, 13000000],          # 10^6 <= x < 13*10^6, 4,000,000 points
    "replication_range": [13000000, 25000000],     # computed in the same run, reported whatever the primary gives
    "notation": "m = 3x + c, v = v2(m), x' = m / 2^v (odd)",
    "stratum": "min(v, 6): six strata v = 1, 2, 3, 4, 5 and v >= 6",
    "A1": "g(3x+c) - g(3x) - v = g(x') - g(x) - 2, g the edge count of the prime-index tree",
    "a1": "A1 cut at the order statistics q1, q2 of A1 inside the stratum at 0-based ranks floor(N_s/3) and "
          "floor(2 N_s/3): a1 = 0 if A1 < q1, 1 if q1 <= A1 <= q2, 2 if A1 > q2",
    "A2": "sign of height(3x+c) - height(3x), with height(3x) = max(2, height(x)) and height(3x+c) = max(1, height(x'))",
    "A3": "sign of R^2(3x+c) - R^2(3x) = R^2(x') - R^2(x)",
    "A": "(a1, A2, A3), 27 cells",
    "B": "the parities of T_c^i(x') for i = 1, 2, 3, 4 (the four steps after the forced odd step at x'), 16 cells",
    "statistic": "I = sum over strata of (N_s / N) * I_s, with I_s the plug-in mutual information in bits of the "
                 "empirical joint distribution of (A, B) inside stratum s",
    "secondary_statistics": "the same with A replaced by a1 alone, by A2 alone and by A3 alone",
    "control": "200 permutations; each permutes B among the points of each stratum (Fisher-Yates, splitmix64, "
               "seed 20261217 + 1000*[c = -1] + 500*[replication]); the statistic is recomputed on each",
    "report": "observed value, mean, standard deviation, minimum and maximum of the 200 permuted values, and "
              "how many permuted values are at least the observed one",
    "reading": "null result when at least 10 of the 200 permuted values of the primary statistic are at least the "
               "observed one, for both signs on the primary range; otherwise a deviation, to be judged on the "
               "replication range",
    "lattice_comparison": "on the primary range, D_c(x) = E(3x+c) - E(3x) in Z[omega] for c = +1 and c = -1; "
                          "statistic = L1 distance between the two vectors of counts over lattice values; "
                          "controls = (i) the same distance between odd and even positions of one sign, "
                          "(ii) 200 paired swaps exchanging D_+(x) and D_-(x) independently with probability 1/2 "
                          "(splitmix64 bits, seed 20261217 + 7000), (iii) the distance after each of the twelve "
                          "lattice symmetries z -> u z, z -> u conj(z) applied to the c = -1 sample",
}
CHANGES_AFTER_FIRST_RUN = [
    "Nothing in the block above was changed after the first run.  The statistic, the bins, the ranges, the seeds and "
    "the reading are as written, and the numbers of the predeclared control are those of the first run.",
    "Added after the first full run, as a diagnostic and not as a test of dependence: the first run put the observed "
    "statistic BELOW all 200 permuted values for both signs.  To see how much of that is the exact equidistribution "
    "of small odd primes over residue classes, the same four statistics are recomputed against a second control in "
    "which B is permuted only among the points of the same stratum with the same residue of x modulo Q, for "
    "Q = 385 = 5*7*11 and Q = 5005 = 5*7*11*13 (200 permutations each, seeds = predeclared seed + 250 and + 251, "
    "cells in increasing order of the residue, Fisher-Yates inside each cell).  The two moduli were fixed before "
    "this control was computed.  Reported as 'posthoc_controls'.",
]
# Not part of the predeclared block (the soft-square census is a census, not a test), but also a change made after
# looking at data:
EXPLORATORY_CHANGES = [
    "The translated control was first run with |d| <= 6, the range of Index-ladders.md.  The counts of the class "
    "'odd part composite' then showed two populations, d divisible by 3 and d not divisible by 3.  The range was "
    "widened to |d| <= 12 so that d = 0 has eight comparators of its own residue class instead of four.  Both "
    "comparisons are reported.",
]

SOURCE_COMMIT = "a8e0eac"
HERE = os.path.dirname(os.path.abspath(__file__))
QUICK = "--quick" in sys.argv[1:]
PYLIM = 3000000


def log(*a):
    print(*a, file=sys.stderr, flush=True)


# ---------------------------------------------------------------------------------------------
# Tables in Python, independent of the helper
# ---------------------------------------------------------------------------------------------
def build_tables(L):
    sieve = bytearray([1]) * (L + 1)
    sieve[0] = sieve[1] = 0
    for i in range(2, int(L ** 0.5) + 1):
        if sieve[i]:
            sieve[i * i::i] = bytearray(len(range(i * i, L + 1, i)))
    primes = [i for i in range(2, L + 1) if sieve[i]]
    spf = array("I", [0]) * (L + 1)
    for p in reversed([q for q in primes if q * q <= L]):
        spf[p * p::p] = array("I", [p]) * len(range(p * p, L + 1, p))
    pi = {p: k + 1 for k, p in enumerate(primes)}
    R = [1] * (L + 1)
    g = [0] * (L + 1)
    h = [0] * (L + 1)
    for n in range(2, L + 1):
        p = spf[n] or n
        m = n // p
        k = pi[p]
        R[n] = R[m] * k
        g[n] = g[m] + 1 + g[k]
        hk = 1 + h[k]
        h[n] = h[m] if h[m] > hk else hk
    return primes, spf, pi, R, g, h


primes, spf, PI, R, G, H = build_tables(PYLIM)
NPY = len(primes)


def P(k):
    return primes[k - 1]


def T(x, c):
    return (3 * x + c) // 2 if x & 1 else x // 2


def factor(y):
    """Prime factorisation of y as a sorted list with multiplicity.  y < PYLIM^2."""
    out = []
    while y > PYLIM:
        for p in primes:
            if p * p > y:
                out.append(y)
                y = 1
                break
            if y % p == 0:
                out.append(p)
                y //= p
                break
    while y > 1:
        p = spf[y] or y
        out.append(p)
        y //= p
    return sorted(out)


def R_any(y):
    """(R(y), None), or (r, q) meaning R(y) = r * pi(q) with q a prime above PYLIM."""
    if y <= PYLIM:
        return R[y], None
    acc, big = 1, None
    for p in factor(y):
        if p > PYLIM:
            assert big is None
            big = p
        else:
            acc *= PI[p]
    return acc, big


def R_exact(y):
    r, q = R_any(y)
    assert q is None, y
    return r


def Rk(n, k):
    for _ in range(k):
        n = R[n]
    return n


def cycle_of(x, c):
    seen = []
    while x not in seen:
        seen.append(x)
        x = T(x, c)
    return seen[seen.index(x):]


CYCLES = {1: set(cycle_of(1, 1)), -1: set(cycle_of(1, -1)) | set(cycle_of(5, -1)) | set(cycle_of(17, -1))}
assert CYCLES[1] == {1, 2}
assert CYCLES[-1] == {1, 5, 7, 10, 17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34}

OUT = {"source_commit": SOURCE_COMMIT, "quick_run": QUICK, "predeclared": PREDECLARED,
       "changes_after_first_run": CHANGES_AFTER_FIRST_RUN, "exploratory_changes": EXPLORATORY_CHANGES}

# ---------------------------------------------------------------------------------------------
# 1a. The tower
# ---------------------------------------------------------------------------------------------
NA = (PYLIM - 1) // 3                      # 3n + 1 <= PYLIM for n <= NA
assert all(R[2 * n] == R[n] for n in range(1, PYLIM // 2 + 1))
assert all(H[R[n]] == H[n] - 1 for n in range(2, PYLIM + 1))
for n in range(1, PYLIM + 1):              # R^k(n) = 1 exactly when k >= h(n)
    k, m = 0, n
    while m != 1:
        m = R[m]
        k += 1
    assert k == H[n]
killed = [p for p in primes if Rk(p, 2) == 1]
expected = [P(2 ** i) for i in range(0, 40) if 2 ** i <= NPY]
assert killed == expected and killed[:6] == [2, 3, 7, 19, 53, 131]
for x in range(1, NA + 1):
    if x & 1:
        assert Rk(3 * x, 2) == Rk(x, 2)
        assert Rk(T(x, 1), 2) == Rk(3 * x + 1, 2) and Rk(T(x, -1), 2) == Rk(3 * x - 1, 2)
        assert R[T(x, 1)] == R[3 * x + 1] and R[T(x, -1)] == R[3 * x - 1] and R[3 * x] == 2 * R[x]
    else:
        assert Rk(x // 2, 2) == Rk(x, 2)
for a in range(1, 1500):                   # complete multiplicativity of R and R^2
    for b in range(1, 1500):
        assert R[a * b] == R[a] * R[b] and Rk(a * b, 2) == Rk(a, 2) * Rk(b, 2)
height_counts = {}
for n in range(1, PYLIM + 1):
    height_counts[H[n]] = height_counts.get(H[n], 0) + 1
# R^2 does not descend: equal R^2 at x and x', different R^2 after one step.
nondescent = {}
for c in (1, -1):
    best = None
    for xp in range(3, 200, 2):
        for x in range(1, xp, 2):
            if Rk(x, 2) == Rk(xp, 2) and Rk(T(x, c), 2) != Rk(T(xp, c), 2):
                best = [x, xp, Rk(x, 2), Rk(T(x, c), 2), Rk(T(xp, c), 2)]
                break
        if best:
            break
    nondescent["c=%+d [x, x', common R^2, R^2(T(x)), R^2(T(x'))]" % c] = best
assert nondescent["c=+1 [x, x', common R^2, R^2(T(x)), R^2(T(x'))]"] == [1, 3, 1, 1, 2]
OUT["tower"] = {
    "checked_up_to": PYLIM,
    "statements_checked": [
        "R(2n) = R(n) for 2n <= %d" % PYLIM,
        "h(R(n)) = h(n) - 1 for 2 <= n <= %d" % PYLIM,
        "the least k with R^k(n) = 1 is h(n), for n <= %d" % PYLIM,
        "the primes p <= %d with R^2(p) = 1 are exactly the P(2^i)" % PYLIM,
        "R(3x) = 2 R(x), R^2(3x) = R^2(x), R(T_c(x)) = R(3x+c), R^2(T_c(x)) = R^2(3x+c) for odd x <= %d, both signs" % NA,
        "R^2(x/2) = R^2(x) for even x <= %d" % NA,
        "R(ab) = R(a)R(b) and R^2(ab) = R^2(a)R^2(b) for a, b < 1500",
    ],
    "primes_P(2^i)_below_limit": killed,
    "number_of_n_with_each_height": {str(k): height_counts[k] for k in sorted(height_counts)},
    "R^2_does_not_descend": nondescent,
}
log("tower checks done")

# ---------------------------------------------------------------------------------------------
# 1b. The successor as an index translation
# ---------------------------------------------------------------------------------------------
assert all(R[P(n + 1)] == n + 1 for n in range(1, NPY))        # n + 1 = R(next prime after P(n))


def padd(a, b):
    out = dict(a)
    for k, v in b.items():
        out[k] = out.get(k, 0) + v
        if out[k] == 0:
            del out[k]
    return out


def pneg(a):
    return {k: -v for k, v in a.items()}


def pmul(a, b):
    out = {}
    for (i, j), v in a.items():
        for (k, l), w in b.items():
            out[(i + k, j + l)] = out.get((i + k, j + l), 0) + v * w
    return {k: v for k, v in out.items() if v}


_M = {1: {(0, 0): 1}, 2: {(1, 0): 1}}
Y = {(0, 1): 1}


def M(n):
    if n not in _M:
        p = spf[n] or n
        _M[n] = padd(M(PI[p]), Y) if p == n else pmul(M(p), M(n // p))
    return _M[n]


assert M(23) == padd(pmul(padd(M(2), Y), padd(M(2), Y)), Y)     # (X+Y)^2 + Y
NM_POLY = 400
for n in range(2, NM_POLY + 1):
    d0 = padd(M(n + 1), pneg(M(n)))
    assert padd(M(P(n + 1)), pneg(M(P(n)))) == d0
    if n <= 120:
        assert padd(M(P(P(n + 1))), pneg(M(P(P(n))))) == d0
assert padd(M(P(2)), pneg(M(P(1)))) == Y and padd(M(2), pneg(M(1))) == {(1, 0): 1, (0, 0): -1}   # n = 1 fails
XSUCC = (NPY - 1) // 3
for x in range(1, XSUCC + 1, 2):
    q = P(3 * x)
    for c in (1, -1):
        qc = P(3 * x + c)                                       # the neighbouring prime of q
        assert R[qc] == 3 * x + c and 2 * T(x, c) == R[qc]
        assert R[T(x, c)] == Rk(qc, 2) and Rk(T(x, c), 2) == Rk(qc, 3)
    assert Rk(x, 2) == Rk(q, 3)
gaps = []
for n in (22, 23, 97, 1000):
    gaps.append({"n": n, "G1 = P(n+1) - P(n)": P(n + 1) - P(n), "G2 = P(P(n+1)) - P(P(n))": P(P(n + 1)) - P(P(n)),
                 "P(n)": P(n), "P(n+1)": P(n + 1), "P(P(n))": P(P(n)), "P(P(n+1))": P(P(n + 1))})
assert gaps[0]["G1 = P(n+1) - P(n)"] == 4 and gaps[0]["G2 = P(P(n+1)) - P(P(n))"] == 30
OUT["successor"] = {
    "R(P(n+1)) = n+1 checked for n <": NPY,
    "M(P(n+1)) - M(P(n)) = M(n+1) - M(n) checked for 2 <= n <=": NM_POLY,
    "two lookups checked for 2 <= n <=": 120,
    "fails_at_n=1": "M(3) - M(2) = Y, M(2) - M(1) = X - 1",
    "T_c(x) = R(neighbour of P(3x)) / 2 and R^k(T_c(x)) = R^(k+1)(neighbour), k = 1, 2, checked for odd x <=": XSUCC,
    "iterated_gaps": gaps,
}
log("successor checks done")

# ---------------------------------------------------------------------------------------------
# 1c. The displacement budget
# ---------------------------------------------------------------------------------------------
def odd_step(x, c):
    m = 3 * x + c
    v = (m & -m).bit_length() - 1
    return m >> v, v


def odd_cycle(x0, c):
    xs, vs, x = [], [], x0
    while True:
        y, v = odd_step(x, c)
        xs.append(x)
        vs.append(v)
        x = y
        if x == x0:
            return xs, vs


def bigomega(n):
    return len(factor(n))


budget_cycles = []
for c, x0 in ((1, 1), (-1, 1), (-1, 5), (-1, 17)):
    xs, vs = odd_cycle(x0, c)
    s, N = len(xs), sum(vs)
    prod_log = Fraction(1)
    prod_R = Fraction(1)
    prod_R2 = Fraction(1)
    sum_g = 0
    rows = []
    for x, v in zip(xs, vs):
        m = 3 * x + c
        prod_log *= Fraction(m, 3 * x)
        prod_R *= Fraction(R[m], R[3 * x])
        prod_R2 *= Fraction(Rk(m, 2), Rk(3 * x, 2))
        sum_g += G[m] - G[3 * x]
        rows.append([x, m, v, G[m] - G[3 * x], R[m], R[3 * x], Rk(m, 2), Rk(3 * x, 2)])
    assert prod_log == Fraction(2 ** N, 3 ** s)                 # f = log: the classical cycle equation
    assert sum_g == N * G[2] - s * G[3] == N - 2 * s            # f = g
    assert prod_R == Fraction(1, 2 ** s)                        # f = log R
    assert prod_R2 == 1                                         # f = log R^2
    budget_cycles.append({"c": c, "odd_members": xs, "s": s, "N": N,
                          "product of (3x+c)/(3x)": "2^%d / 3^%d" % (N, s),
                          "sum of g(3x+c) - g(3x)": sum_g, "N - 2s": N - 2 * s,
                          "product of R(3x+c)/R(3x)": "1 / 2^%d" % s,
                          "product of R^2(3x+c)/R^2(3x)": "1",
                          "rows [x, 3x+c, v, g(3x+c)-g(3x), R(3x+c), R(3x), R^2(3x+c), R^2(3x)]": rows})
assert [b["odd_members"] for b in budget_cycles] == [[1], [1], [5, 7], [17, 25, 37, 55, 41, 61, 91]]
assert [(b["s"], b["N"]) for b in budget_cycles] == [(1, 2), (1, 1), (2, 3), (7, 11)]
# Open segments: the same identity with the boundary term, for g, Omega, log R, log R^2 and log.
seg_checked = 0
for c in (1, -1):
    for x0 in range(1, 1000, 2):
        xs, vs = [x0], []
        for _ in range(10):
            y, v = odd_step(xs[-1], c)
            xs.append(y)
            vs.append(v)
        s, N = 10, sum(vs)
        ms = [3 * x + c for x in xs[:-1]]
        assert sum(G[m] - G[3 * x] for m, x in zip(ms, xs)) == G[xs[-1]] - G[x0] + N * G[2] - s * G[3]
        assert sum(bigomega(m) - bigomega(3 * x) for m, x in zip(ms, xs)) == bigomega(xs[-1]) - bigomega(x0) + N - s
        num = den = numR = denR = numR2 = denR2 = 1
        for m, x in zip(ms, xs):
            num *= m
            den *= 3 * x
            numR *= R[m]
            denR *= R[3 * x]
            numR2 *= Rk(m, 2)
            denR2 *= Rk(3 * x, 2)
        assert num * x0 * 3 ** s == den * xs[-1] * 2 ** N
        assert numR * R[x0] * 2 ** s == denR * R[xs[-1]]
        assert numR2 * Rk(x0, 2) == denR2 * Rk(xs[-1], 2)
        seg_checked += 1
# The product equation alone, without dynamics: multisets of at most three odd numbers.
PSEUDO_LIMIT = 301
pseudo = {}
for c in (1, -1):
    xs = list(range(1, PSEUDO_LIMIT + 1, 2))
    op = {x: odd_step(x, c)[0] for x in xs}
    sols = []
    for k in (1, 2, 3):
        for ms in itertools.combinations_with_replacement(xs, k):
            a = b = 1
            for x in ms:
                a *= op[x]
                b *= x
            if a == b:
                sols.append(list(ms))
    pseudo["c=%+d" % c] = sols
assert pseudo["c=+1"] == [[1], [1, 1], [1, 1, 1]]
assert pseudo["c=-1"] == [[1], [1, 1], [5, 7], [1, 1, 1], [1, 5, 7]]
OUT["budget"] = {
    "cycles": budget_cycles,
    "open_segments_checked": seg_checked,
    "open_segments": "ten odd steps from every odd start below 1000, both signs, f = g, Omega, log R, log R^2, log",
    "multisets_of_at_most_three_odd_numbers_up_to_%d_with_product(3x+c)_=_2^N_product(x)" % PSEUDO_LIMIT: pseudo,
}
log("budget checks done")

# ---------------------------------------------------------------------------------------------
# The helper
# ---------------------------------------------------------------------------------------------
tmp = tempfile.mkdtemp(prefix="index_derivative_tower_")
exe = os.path.join(tmp, "helper")
subprocess.run(["g++", "-O2", "-std=c++17", "-o", exe, os.path.join(HERE, "index_derivative_tower.cpp")], check=True)


def helper(**kw):
    args = [exe] + ["%s=%d" % kv for kv in kw.items()]
    res = subprocess.run(args, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    for line in res.stderr.decode().splitlines():
        log("   helper:", line)
    return json.loads(res.stdout.decode())


SMALL = dict(NS=1500, NM=20000, NM2=2000, J=40, DM=12, PRLIM=40000000, LIM2=90000000, LTAB=20000000,
             XA=1000, XB=13000, XC=25000, NPERM=20)
small = helper(**SMALL)
log("small helper run done")

# ---------------------------------------------------------------------------------------------
# Independent recomputation of the small helper run in Python
# ---------------------------------------------------------------------------------------------
def classify(y):
    """0 prime, 1 = 2^a times a prime with a >= 1 (including 2^a, a >= 2), 2 odd part composite, 3 the value 1."""
    v2 = (y & -y).bit_length() - 1
    om = len(factor(y >> v2))
    if y == 1:
        cls = 3
    elif om == 0:
        cls = 0 if v2 == 1 else 1
    elif om == 1:
        cls = 0 if v2 == 0 else 1
    else:
        cls = 2
    return cls, v2, om


def soft_python(c, NS, J, DM):
    orb = {}
    for n in range(2, NS + 1):
        x, a, row = n, 0, [None]
        for _ in range(J):
            a += x & 1
            x = T(x, c)
            row.append((x, a))
        orb[n] = row
    runs = {d: {"pairs": 0, "undefined": 0, "cnt": [[0, 0] for _ in range(4)], "hits": []} for d in range(-DM, DM + 1)}
    undecided = 0
    for npr in range(1, NS + DM + 1):
        y, b, vals = P(npr), 0, [None]
        for _ in range(J):
            b += y & 1
            y = T(y, c)
            vals.append((y, b, R_any(y)))
        for d in range(-DM, DM + 1):
            n = npr - d
            if n < 2 or n > NS:
                continue
            run = runs[d]
            for j in range(1, J + 1):
                run["pairs"] += 1
                x, a = orb[n][j]
                t = x + d
                if t < 1:
                    run["undefined"] += 1
                    continue
                y, b, (r, q) = vals[j]
                if q is not None:                # R(y) = r * pi(q) with pi(q) > NPY
                    if t % r == 0 and t // r > NPY:
                        undecided += 1
                    continue
                if r != t:
                    continue
                cls, v2, om = classify(y)
                run["cnt"][cls][1 if x in CYCLES[c] else 0] += 1
                run["hits"].append([j, n, x, y, a, b, v2, om])
    return runs, undecided


recheck = {"small_run_arguments": SMALL}
total_soft = 0
for c in (1, -1):
    runs, undecided = soft_python(c, SMALL["NS"], SMALL["J"], SMALL["DM"])
    assert undecided == 0
    for rec in small["soft"]:
        if rec["c"] != c:
            continue
        mine = runs[rec["d"]]
        assert rec["pairs"] == mine["pairs"] and rec["undefined"] == mine["undefined"], (c, rec["d"])
        assert rec["counts [class][nonterminal, terminal]"] == mine["cnt"], (c, rec["d"])
        assert rec["unresolved"] == []
        total_soft += sum(map(sum, mine["cnt"]))
        if rec["d"] == 0:
            assert sorted(rec["hits"]) == sorted(mine["hits"])
            recheck["soft_squares_c=%+d_n<=%d" % (c, SMALL["NS"])] = len(mine["hits"])
recheck["translated_hits_compared_over_25_translations_and_both_signs"] = total_soft


def graph_python(nextfn, N):
    """Cycles, basins of the starts 1..N, longest transients; every orbit is followed to its cycle."""
    nxt, dist, cyc = {}, {}, {}
    cycles = []
    peak = 0
    for s in range(1, N + 1):
        path, onpath, cur = [], {}, s
        while cur not in dist and cur not in onpath:
            onpath[cur] = len(path)
            path.append(cur)
            if cur not in nxt:
                nxt[cur] = nextfn(cur)
            peak = max(peak, nxt[cur])
            cur = nxt[cur]
        if cur in onpath:
            members = path[onpath[cur]:]
            k = members.index(min(members))
            members = members[k:] + members[:k]
            cid = len(cycles)
            cycles.append(members)
            for v in members:
                dist[v], cyc[v] = 0, cid
            path = path[:onpath[cur]]
        base, cid = dist[cur], cyc[cur]
        for i, v in enumerate(reversed(path)):
            dist[v], cyc[v] = base + i + 1, cid
    out = []
    for cid, members in enumerate(cycles):
        starts = [n for n in range(1, N + 1) if cyc[n] == cid]
        mt = max(dist[n] for n in starts)
        out.append({"members": members, "basin": len(starts), "longest_transient": mt,
                    "least_start_with_longest_transient": min(n for n in starts if dist[n] == mt)})
    out.sort(key=lambda r: r["members"][0])
    ups = sum(1 for n in range(1, N + 1) if nxt[n] > n)
    return out, ups, peak


def DT(n, c):
    return 1 if n == 1 else R_exact(3 * P(n) + c)


def D2T(n, c):
    return R_exact(R_exact(3 * P(P(n)) + c))


for rec in small["maps"]:
    c, N = rec["c"], rec["n_max"]
    fn = (lambda n, c=c: DT(n, c)) if rec["map"] == "DT" else (lambda n, c=c: D2T(n, c))
    cyc, ups, peak = graph_python(fn, N)
    assert rec["cycles"] == cyc, (rec["map"], c)
    assert rec["starts_not_resolved"] == 0 and rec["n_with_image_above_n"] == ups and rec["largest_value_visited"] == peak
    recheck["%s_c=%+d_cycles_and_basins_recomputed_for_starts_up_to" % (rec["map"], c)] = N
log("soft squares and maps of the small run recomputed in Python")

MASK = (1 << 64) - 1


class SplitMix:
    def __init__(self, seed):
        self.s = seed

    def next(self):
        self.s = (self.s + 0x9E3779B97F4A7C15) & MASK
        z = self.s
        z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & MASK
        z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
        return z ^ (z >> 31)

    def below(self, n):
        return (self.next() * n) >> 64


def mi_bits(pairs):
    n = len(pairs)
    ca, cb, cab = {}, {}, {}
    for a, b in pairs:
        ca[a] = ca.get(a, 0) + 1
        cb[b] = cb.get(b, 0) + 1
        cab[(a, b)] = cab.get((a, b), 0) + 1
    return sum(v * math.log2(v * n / (ca[a] * cb[b])) for (a, b), v in cab.items()) / n


POSTHOC_Q = (385, 5005)


def mi_python(c, X0, X1, nperm, seed):
    strata = [[] for _ in range(6)]             # entries [A1, A2, A3, B]
    for x in range(X0 | 1, X1, 2):
        if x % 3 == 0:
            continue
        m = 3 * x + c
        v = (m & -m).bit_length() - 1
        xp = m >> v
        assert G[m] - G[3 * x] - v == G[xp] - G[x] - 2
        A1 = G[m] - G[3 * x] - v
        dh = H[m] - H[3 * x]
        dr = Rk(m, 2) - Rk(3 * x, 2)
        z, B = T(xp, c), 0
        for i in range(4):
            B |= (z & 1) << i
            z = T(z, c)
        strata[min(v, 6) - 1].append([A1, (dh > 0) - (dh < 0), (dr > 0) - (dr < 0), B, x % 5005])
    N = sum(map(len, strata))
    A, Bs, cuts = [], [], []
    for st in strata:
        srt = sorted(r[0] for r in st)
        q1, q2 = srt[len(st) // 3], srt[2 * len(st) // 3]
        cuts.append([q1, q2])
        A.append([(0 if r[0] < q1 else (1 if r[0] <= q2 else 2), r[1], r[2]) for r in st])
        Bs.append([r[3] for r in st])

    def stats(Bs):
        out = [0.0] * 4
        for a, b in zip(A, Bs):
            w = len(a) / N
            out[0] += w * mi_bits(list(zip(a, b)))
            for k in range(3):
                out[k + 1] += w * mi_bits([(t[k], y) for t, y in zip(a, b)])
        return out

    obs = stats(Bs)
    B0 = [list(b) for b in Bs]
    rng = SplitMix(seed)
    perm = []
    for _ in range(nperm):
        for b in Bs:
            for i in range(len(b), 1, -1):
                j = rng.below(i)
                b[i - 1], b[j] = b[j], b[i - 1]
        perm.append(stats(Bs))
    posthoc = []                                # the diagnostic control: permute inside the cells x mod Q
    for qi, Q in enumerate(POSTHOC_Q):
        Bs = [list(b) for b in B0]
        cells = []
        for st in strata:
            groups = {}
            for i, r in enumerate(st):
                groups.setdefault(r[4] % Q, []).append(i)
            cells.append([groups[k] for k in sorted(groups)])
        rng = SplitMix(seed + 250 + qi)
        vals = []
        for _ in range(nperm):
            for b, grp in zip(Bs, cells):
                for ix in grp:
                    for i in range(len(ix), 1, -1):
                        j = rng.below(i)
                        b[ix[i - 1]], b[ix[j]] = b[ix[j]], b[ix[i - 1]]
            vals.append(stats(Bs))
        posthoc.append((Q, seed + 250 + qi, sum(map(len, cells)), vals))
    return N, [len(s) for s in strata], cuts, obs, perm, posthoc


def parity_word(xp, c):
    z, B = T(xp, c), 0
    for i in range(4):
        B |= (z & 1) << i
        z = T(z, c)
    return B


for c in (1, -1):                               # B is a relabelling of the 16 odd classes of x' modulo 32
    words = [parity_word(r, c) for r in range(1, 32, 2)]
    assert sorted(words) == list(range(16))
    assert all(parity_word(r + 32 * k, c) == parity_word(r, c) for r in range(1, 32, 2) for k in range(1, 40))


def close(a, b):
    return abs(a - b) <= 1e-7 * max(abs(a), abs(b)) + 1e-12


for rec in small["mi"]:
    c, (X0, X1) = rec["c"], rec["x_range"]
    N, sizes, cuts, obs, perm, posthoc = mi_python(c, X0, X1, rec["permutations"], rec["seed"])
    assert rec["points"] == N and [s["points"] for s in rec["strata"]] == sizes
    assert [s["a1_cuts"] for s in rec["strata"]] == cuts

    def same_null(st, col, k):
        mean = sum(col) / len(col)
        sd = math.sqrt(max(0.0, sum(v * v for v in col) / len(col) - mean * mean))
        assert close(st["null_mean"], mean), (c, k)
        assert abs(st["null_sd"] - sd) <= 1e-6 * sd + 1e-7 * abs(mean)    # the second term covers cancellation when sd = 0
        assert close(st["null_min"], min(col)) and close(st["null_max"], max(col))
        assert st["permuted_at_least_observed"] == sum(1 for v in col if v >= obs[k])

    for k, st in enumerate(rec["statistics"]):
        assert close(st["observed_bits"], obs[k])
        same_null(st, [p[k] for p in perm], k)
    assert len(rec["posthoc_controls"]) == len(posthoc)
    for pc, (Q, sd_, ncells, vals) in zip(rec["posthoc_controls"], posthoc):
        assert (pc["modulus"], pc["seed"], pc["nonempty_cells"]) == (Q, sd_, ncells)
        for k, st in enumerate(pc["statistics"]):
            same_null(st, [p[k] for p in vals], k)
recheck["dependence_statistic_recomputed_on"] = [r["x_range"] for r in small["mi"]]

_E = {1: (1, 0), 2: (1, 0)}


def E(n):
    if n not in _E:
        p = spf[n] or n
        if p == n:
            a, b = E(PI[p])
            _E[n] = (a, b + 1)
        else:
            (a, b), (c, d) = E(p), E(n // p)
            _E[n] = (a * c - b * d, a * d + b * c - b * d)
    return _E[n]


assert E(3) == (1, 1) and E(9) == (0, 1) and E(23) == (0, 2) and E(83) == (0, 3) and E(1543) == (0, 0)


def lat_sym(k, z):
    a, b = z
    if k >= 6:
        a, b = a - b, -b
    for _ in range(k % 6):
        a, b = a - b, a
    return (a, b)


def lat_python(X0, X1, nperm, seed):
    dP, dM = [], []
    for x in range(X0 | 1, X1, 2):
        if x % 3 == 0:
            continue
        e3 = E(3 * x)
        ep, em = E(3 * x + 1), E(3 * x - 1)
        dP.append((ep[0] - e3[0], ep[1] - e3[1]))
        dM.append((em[0] - e3[0], em[1] - e3[1]))

    def counts(lst):
        out = {}
        for z in lst:
            out[z] = out.get(z, 0) + 1
        return out

    def l1(a, b):
        return sum(abs(a.get(k, 0) - b.get(k, 0)) for k in set(a) | set(b))

    cP, cM = counts(dP), counts(dM)
    res = {"points": len(dP), "distinct": [len(cP), len(cM), len(set(cP) | set(cM))],
           "zero": [cP.get((0, 0), 0), cM.get((0, 0), 0)],
           "L1": [l1(cP, cM), l1(counts(dP[0::2]), counts(dP[1::2])), l1(counts(dM[0::2]), counts(dM[1::2]))],
           "sym": [l1(cP, counts([lat_sym(k, z) for z in dM])) for k in range(12)],
           "sums": [[sum(z[0] for z in d), sum(z[1] for z in d), sum(z[0] ** 2 for z in d), sum(z[1] ** 2 for z in d),
                     sum(z[0] * z[1] for z in d)] for d in (dP, dM)]}
    rng = SplitMix(seed)
    vals = []
    for _ in range(nperm):
        a, b = {}, {}
        bits = left = 0
        for zp, zm in zip(dP, dM):
            if not left:
                bits, left = rng.next(), 64
            if bits & 1:
                zp, zm = zm, zp
            a[zp] = a.get(zp, 0) + 1
            b[zm] = b.get(zm, 0) + 1
            bits >>= 1
            left -= 1
        vals.append(l1(a, b))
    res["perm"] = vals
    return res


lt = small["lattice"]
mine = lat_python(lt["x_range"][0], lt["x_range"][1], lt["paired_swap_control"]["permutations"], lt["paired_swap_control"]["seed"])
assert lt["points"] == mine["points"]
assert [lt["distinct_values"][k] for k in ("c=+1", "c=-1", "union")] == mine["distinct"]
assert [lt["zero_displacements"][k] for k in ("c=+1", "c=-1")] == mine["zero"]
assert list(lt["L1_distance_of_count_vectors"].values()) == mine["L1"]
assert lt["L1_after_symmetry_of_c=-1 [unit power k of 1+omega, k+6 = with conjugation]"] == mine["sym"]
assert [lt["sums [a, b, a^2, b^2, ab] of displacement a + b*omega"][k] for k in ("c=+1", "c=-1")] == mine["sums"]
pc = lt["paired_swap_control"]
assert pc["observed_L1"] == mine["L1"][0] and pc["null_min"] == min(mine["perm"]) and pc["null_max"] == max(mine["perm"])
assert pc["permuted_at_least_observed"] == sum(1 for v in mine["perm"] if v >= mine["L1"][0])
recheck["lattice_statistics_recomputed_on"] = lt["x_range"]
OUT["independent_recheck_in_python"] = recheck
log("dependence test and lattice statistics of the small run recomputed in Python")

# ---------------------------------------------------------------------------------------------
# The recorded run
# ---------------------------------------------------------------------------------------------
if QUICK:
    FULL = dict(NS=300000, NM=300000, NM2=300000, J=40, DM=12, PRLIM=400000000, LIM2=900000000, LTAB=200000000,
                XA=1000000, XB=1300000, XC=1600000, NPERM=200)
else:
    FULL = dict(NS=10000000, NM=10000000, NM2=10000000, J=40, DM=12, PRLIM=4294967295, LIM2=15000000000,
                LTAB=900000000, XA=PREDECLARED["primary_range"][0], XB=PREDECLARED["primary_range"][1],
                XC=PREDECLARED["replication_range"][1], NPERM=200)
assert PREDECLARED["replication_range"][0] == PREDECLARED["primary_range"][1]
full = helper(**FULL)
log("recorded helper run done")
tb = full["table"]
assert tb["bitmap_selftest_failures"] == 0
if not QUICK:
    assert tb["primes_listed"] == 203280221 and tb["largest_listed_prime"] == 4294967291
    assert tb["P(455052511)"] == 9999999967                    # pi(10^10) = 455052511
OUT["helper_arguments"] = FULL
OUT["helper_table"] = tb

# ---- soft squares --------------------------------------------------------------------------
NS, J = FULL["NS"], FULL["J"]
ladders = json.load(open(os.path.join(HERE, "index_ladders_results.json")))
CLS = ["prime", "2^a times a prime", "odd part composite", "the value 1"]
soft_out = {"range": {"n": [2, NS], "j": [1, J]},
            "definition": "R(T_c^j(P(n))) = T_c^j(n); terminal means T_c^j(n) lies on a cycle of T_c",
            "classes": "by the value y = T_c^j(P(n)): prime; 2^a times a prime with a >= 1 (this includes 2^a with "
                       "a >= 2, where T_c^j(n) = 1); odd part composite; the value 1",
            "record_format": "[j, n, T^j(n), T^j(P(n)), odd steps from n, odd steps from P(n), v2 of the value, "
                             "number of odd prime factors of the value]"}
trans_out = {"definition": "R(T_c^j(P(n+d))) = T_c^j(n) + d, 2 <= n <= %d, 1 <= j <= %d; pairs with T_c^j(n) + d < 1 "
                           "are undefined; terminal refers to T_c^j(n)" % (NS, J)}
unresolved_total = 0
D_used = 0
for c in (1, -1):
    key = "c=%+d" % c
    recs = {r["d"]: r for r in full["soft"] if r["c"] == c}
    assert sorted(recs) == list(range(-FULL["DM"], FULL["DM"] + 1))
    r0 = recs[0]
    hits = r0["hits"]
    assert r0["pairs"] == (NS - 1) * J and r0["undefined"] == 0
    for h in hits:                                  # every record is consistent
        j, n, x, y, a, b, v2, om = h
        assert 2 <= n <= NS and 1 <= j <= J and (y >> v2) & 1 and a <= j and b <= j
    cls_of = lambda h: 3 if h[3] == 1 else (2 if h[7] >= 2 else (0 if (h[7] == 1 and h[6] == 0) or (h[7] == 0 and h[6] == 1) else 1))
    # a sample of the records is recomputed from scratch in Python
    sample = [h for h in hits if h[1] <= 3000]
    for j, n, x, y, a, b, v2, om in sample:
        xx, yy = n, P(n)
        for _ in range(j):
            xx, yy = T(xx, c), T(yy, c)
        assert (xx, yy) == (x, y) and R_exact(y) == x
    # regression: the squares of Index-ladders.md
    L = ladders["squares"]["c=%+d,L=1" % c]
    squares = {(rec[1], rec[0]) for rec in L["nonterminal"] if rec[1] <= NS}
    for n, j0, cnt in L["terminal_sources [n, first j, number of j]"]:
        if c == -1:
            assert cnt == 1
        if n <= NS:
            squares |= {(n, j0 + 2 * i) for i in range(cnt)}
    mine_prime = {(h[1], h[0]) for h in hits if cls_of(h) == 0}
    assert squares <= mine_prime, "a square of Index-ladders is missing"
    if not QUICK:
        assert squares == mine_prime
        ctl = ladders["controls_translated_lookup"][key]
        for d in range(-6, 7):                      # the class 'prime' reproduces the control table of Index-ladders
            cnt = recs[d]["counts [class][nonterminal, terminal]"]
            assert ctl[str(d)]["hits"] == sum(cnt[0]) and ctl[str(d)]["nonterminal_hits"] == cnt[0][0]
            assert ctl[str(d)]["undefined_pairs"] == recs[d]["undefined"]
    for must in ([(3, 5), (23, 5), (97, 5)] if c == 1 else [(3, 1)]):
        assert must in mine_prime
    cnt0 = r0["counts [class][nonterminal, terminal]"]
    assert [[sum(1 for h in hits if cls_of(h) == k and (h[2] in CYCLES[c]) == t) for t in (False, True)] for k in range(4)] == cnt0
    nonterm = [h for h in hits if h[2] not in CYCLES[c]]
    by_delta = {}
    for h in nonterm:
        k = CLS[cls_of(h)]
        by_delta.setdefault(k, {})
        by_delta[k][h[4] - h[5]] = by_delta[k].get(h[4] - h[5], 0) + 1
    by_j = {CLS[k]: [sum(1 for h in nonterm if cls_of(h) == k and h[0] == j) for j in range(1, J + 1)] for k in range(3)}
    landing = {}
    for h in nonterm:
        landing[h[2]] = landing.get(h[2], 0) + 1
    busiest = sorted(landing.items(), key=lambda kv: (-kv[1], kv[0]))[:8]
    digest = hashlib.sha256(json.dumps(sorted(hits), separators=(",", ":")).encode()).hexdigest()
    soft_out[key] = {
        "pairs": r0["pairs"], "unresolved": len(r0["unresolved"]),
        "soft_squares": len(hits),
        "counts [nonterminal, terminal]": {CLS[k]: cnt0[k] for k in range(4)},
        "nonterminal": len(nonterm), "terminal": len(hits) - len(nonterm),
        "nonterminal_sources": len({h[1] for h in nonterm}),
        "nonterminal_by_class_and_delta (delta = odd steps from n minus odd steps from P(n))":
            {k: {str(d): by_delta[k][d] for d in sorted(by_delta[k])} for k in sorted(by_delta)},
        "nonterminal_by_class_and_j (j = 1..%d)" % J: by_j,
        "nonterminal_by_v2_of_value, class 2^a times a prime":
            {str(v): sum(1 for h in nonterm if cls_of(h) == 1 and h[6] == v) for v in sorted({h[6] for h in nonterm if cls_of(h) == 1})},
        "nonterminal_by_number_of_odd_prime_factors, class odd part composite":
            {str(v): sum(1 for h in nonterm if cls_of(h) == 2 and h[7] == v) for v in sorted({h[7] for h in nonterm if cls_of(h) == 2})},
        "busiest_landing_values [T^j(n), nonterminal soft squares]": [list(kv) for kv in busiest],
        "nonterminal_with_j_at_most_12, not squares": sorted(h for h in nonterm if h[0] <= 12 and cls_of(h) != 0),
        "one_step_soft_squares R(T_c(P(n))) = T_c(n)": sorted(h for h in hits if h[0] == 1),
        "largest_source_by_class": {CLS[k]: max((h[1] for h in nonterm if cls_of(h) == k), default=0) for k in range(3)},
        "sha256_of_sorted_record_list": digest,
        "values_beyond_R_table": r0["values_beyond_R_table_for_this_sign"],
        "values_with_prime_factor_above_bitmap": r0["values_with_prime_factor_above_bitmap_for_this_sign"],
    }
    rows = {}
    for d in sorted(recs):
        r = recs[d]
        cn = r["counts [class][nonterminal, terminal]"]
        unresolved_total += len(r["unresolved"])
        D_used += r["big_rejected_by_D"]
        rows[str(d)] = {"undefined": r["undefined"], "nonterminal": [cn[0][0], cn[1][0], cn[2][0], cn[3][0]],
                        "terminal": [cn[0][1], cn[1][1], cn[2][1], cn[3][1]],
                        "beyond_bitmap_rejected [not divisible, index too small, by (D)]":
                            [r["big_rejected_not_divisible"], r["big_rejected_index_too_small"], r["big_rejected_by_D"]],
                        "unresolved": r["unresolved"]}
    names = ["prime", "2^a times a prime", "odd part composite", "the value 1", "all classes"]

    def col(d, k):
        v = rows[str(d)]["nonterminal"]
        return sum(v) if k == 4 else v[k]

    inside = {}
    for label, ds in (("d = -6..6", [d for d in range(-6, 7) if d]), ("d = -12..12", [d for d in range(-12, 13) if d]),
                      ("d divisible by 3, |d| <= 12", [d for d in range(-12, 13, 3) if d])):
        if max(map(abs, ds)) > FULL["DM"]:
            continue
        inside[label] = {names[k]: {"d=0": col(0, k), "least_other": min(col(d, k) for d in ds),
                                    "greatest_other": max(col(d, k) for d in ds),
                                    "d=0_inside": min(col(d, k) for d in ds) <= col(0, k) <= max(col(d, k) for d in ds)}
                         for k in (0, 1, 2, 4)}
    trans_out[key] = {"columns": "nonterminal and terminal counts are [prime, 2^a times a prime, odd part composite, the value 1]",
                      "by_d": rows, "is_d=0_inside_the_range_of_the_others (nonterminal counts)": inside}
soft_out["unresolved_pairs_over_all_translations"] = unresolved_total
soft_out["pairs_rejected_with_the_external_bounds_D_over_all_translations"] = D_used
assert unresolved_total == 0
OUT["soft_squares"] = soft_out
OUT["translated_control"] = trans_out
log("soft squares analysed")

# ---- the maps DT_c and D2T_c ------------------------------------------------------------------
maps_out = {"definition": "DT_c(n) = R(T_c(P(n))), which is R(3P(n)+c) for n >= 2 and 1 for n = 1; "
                          "D2T_c(n) = R(R(T_c(P(P(n))))) = R^2(3P(P(n))+c) for n >= 1"}
for rec in full["maps"]:
    key = "%s, c=%+d" % (rec["map"], rec["c"])
    c = rec["c"]
    assert sum(cy["basin"] for cy in rec["cycles"]) + rec["starts_not_resolved"] == rec["n_max"]
    for cy in rec["cycles"]:                         # every cycle is recomputed in Python
        mem = cy["members"]
        for i, v in enumerate(mem):
            nv = DT(v, c) if rec["map"] == "DT" else D2T(v, c)
            assert nv == mem[(i + 1) % len(mem)], (key, mem)
    entry = {k: v for k, v in rec.items() if k not in ("map", "c")}
    entry["overall_longest_transient"] = max(cy["longest_transient"] for cy in rec["cycles"])
    if rec["map"] == "DT":
        assert rec["of_these_image_above_n"] == rec["n_with_(3P(n)+c)/2_prime"]
        lst = rec["image_above_n_otherwise_list"]
        entry["image_above_n_otherwise_first_ten"] = lst[:10]
        del entry["image_above_n_otherwise_list"]
    maps_out[key] = entry
if not QUICK:
    assert [cy["members"] for cy in maps_out["DT, c=+1"]["cycles"]] == [[1], [15, 20, 28, 36, 49, 55, 44, 30, 21], [27, 33], [210], [4592, 6607]]
    assert [cy["members"] for cy in maps_out["DT, c=-1"]["cycles"]] == [[1], [3, 4], [7, 9], [12, 15], [30, 36], [57, 66, 72], [270], [41643]]
    assert [cy["members"] for cy in maps_out["D2T, c=+1"]["cycles"]] == [[1, 2], [5, 6]]
    assert [cy["members"] for cy in maps_out["D2T, c=-1"]["cycles"]] == [[1], [4], [12]]
    assert maps_out["DT, c=+1"]["largest_such_n"] == 43451 and maps_out["DT, c=-1"]["largest_such_n"] == 43424
# D(f o g) and Df o Dg differ in general: the first n where D(T_c^2)(n) != DT_c(DT_c(n)).
chain = {}
for c in (1, -1):
    first = next(n for n in range(2, 2000) if R_exact(T(T(P(n), c), c)) != DT(DT(n, c), c))
    agree = sum(1 for n in range(2, 2000) if R_exact(T(T(P(n), c), c)) == DT(DT(n, c), c))
    for n in range(2, 2000):                         # the chain rule holds when T_c(P(n)) is prime
        y = T(P(n), c)
        if y > 1 and (spf[y] or y) == y:
            assert R_exact(T(y, c)) == DT(DT(n, c), c)
    chain["c=%+d" % c] = {"first_n_with_D(T^2)(n) != (DT)^2(n)": first, "n_in_[2,2000)_where_they_agree": agree}
maps_out["chain_rule"] = chain


def is_prime(y):
    return y > 1 and ((spf[y] or y) == y if y <= PYLIM else len(factor(y)) == 1)


# Where DT_c increases.  NEXC is the largest n with 3P(n)+1 <= PYLIM, so everything here is recomputed in Python.
NEXC = PI[max(q for q in primes if 3 * q + 1 <= PYLIM)]
NRUN = 60000
climb = {}
for c in (1, -1):
    exc = [n for n in range(2, NEXC + 1) if DT(n, c) > n and not is_prime((3 * P(n) + c) // 2)]
    shapes = {}
    v2_exc = {}
    for n in exc:
        m = 3 * P(n) + c
        v2_exc[(m & -m).bit_length() - 1] = v2_exc.get((m & -m).bit_length() - 1, 0) + 1
        f = factor(m >> ((m & -m).bit_length() - 1))
        key = "2^%d * %s" % ((m & -m).bit_length() - 1, " * ".join(["%d" % q for q in f[:-1]] + ["prime"]))
        shapes[key] = shapes.get(key, 0) + 1
    top = sorted(shapes.items(), key=lambda kv: (-kv[1], kv[0]))[:6]
    n0 = max(exc)
    best = (0, 0)
    for n in range(2, NRUN + 1):                    # runs of consecutive prime steps p -> (3p+c)/2
        k, q = 0, P(n)
        while is_prime((3 * q + c) // 2) and (3 * q + c) % 2 == 0:
            q = (3 * q + c) // 2
            k += 1
        if k > best[0]:
            best = (k, n)
    chain_primes = [P(best[1])]
    for _ in range(best[0]):
        chain_primes.append((3 * chain_primes[-1] + c) // 2)
    assert all(DT(n, c) > n for n in range(2, 3000) if is_prime((3 * P(n) + c) // 2))          # claim A
    assert all(DT(n, c) < n for n in range(2, 3000)                                            # claim B
               if (3 * P(n) + c) % 4 == 0 and is_prime((3 * P(n) + c) >> (((3 * P(n) + c) & -(3 * P(n) + c)).bit_length() - 1)))
    climb["c=%+d" % c] = {
        "recomputed_in_python_for_n_up_to": NEXC,
        "n_with_image_above_n_and_(3P(n)+c)/2_not_prime": len(exc), "largest": n0,
        "largest: [P(n), factorisation of 3P(n)+c, DT(n)]": [P(n0), factor(3 * P(n0) + c), DT(n0, c)],
        "these_by_v2_of_3P(n)+c": {str(k): v2_exc[k] for k in sorted(v2_exc)},
        "most_frequent_shapes_of_3P(n)+c (largest prime factor written as 'prime')": [list(kv) for kv in top],
        "longest_run_of_consecutive_prime_steps_for_n_up_to_%d [length, n, the primes]" % NRUN: [best[0], best[1], chain_primes],
        "DT_c(n) = 1 for 2 <= n <= %d" % NEXC: [n for n in range(2, NEXC + 1) if DT(n, c) == 1],
    }
    if not QUICK:
        key = "DT, c=%+d" % c
        assert len(exc) == maps_out[key]["image_above_n_otherwise"] and n0 == maps_out[key]["largest_such_n"]
        assert exc[:10] == maps_out[key]["image_above_n_otherwise_first_ten"]
maps_out["where_DT_increases"] = climb
maps_out["examples"] = {"DT_+(23)": DT(23, 1), "DT_+(27)": DT(27, 1), "DT_+(33)": DT(33, 1),
                        "DT_-(23)": DT(23, -1), "D2T_+(23)": D2T(23, 1), "D2T_-(23)": D2T(23, -1),
                        "DT_+ on 1..12": [DT(n, 1) for n in range(1, 13)], "DT_- on 1..12": [DT(n, -1) for n in range(1, 13)],
                        "D2T_+ on 1..12": [D2T(n, 1) for n in range(1, 13)], "D2T_- on 1..12": [D2T(n, -1) for n in range(1, 13)]}
OUT["maps"] = maps_out
log("maps analysed")

# ---- the predeclared dependence test and the lattice comparison --------------------------------
dep = {"runs": full["mi"]}
verdict = {}
for rec in full["mi"]:
    primary = rec["x_range"] == [FULL["XA"], FULL["XB"]]
    st = rec["statistics"][0]
    assert st["A"] == "A=(a1,A2,A3)" and rec["permutations"] == 200
    verdict["c=%+d, %s range" % (rec["c"], "primary" if primary else "replication")] = {
        "observed_bits": st["observed_bits"], "null_mean": st["null_mean"], "null_sd": st["null_sd"],
        "permuted_at_least_observed": st["permuted_at_least_observed"],
        "null_by_the_predeclared_rule": st["permuted_at_least_observed"] >= 10}
dep["primary_statistic"] = verdict
dep["null_result_by_the_predeclared_reading"] = all(v["null_by_the_predeclared_rule"] for k, v in verdict.items() if "primary" in k)
# Not predeclared: where the observed value sits in the permutation distribution, and the diagnostic control.
side = {}
for rec in full["mi"]:
    primary = rec["x_range"] == [FULL["XA"], FULL["XB"]]
    label = "c=%+d, %s range" % (rec["c"], "primary" if primary else "replication")
    rows = {}
    for k, st in enumerate(rec["statistics"]):
        row = {"observed_bits": st["observed_bits"],
               "predeclared_control [null mean, sd, permuted >= observed, (observed - mean)/sd]":
                   [st["null_mean"], st["null_sd"], st["permuted_at_least_observed"],
                    round((st["observed_bits"] - st["null_mean"]) / st["null_sd"], 2)],
               "observed_over_null_mean": round(st["observed_bits"] / st["null_mean"], 4)}
        for pc in rec["posthoc_controls"]:
            ps = pc["statistics"][k]
            assert ps["A"] == st["A"]
            row["control inside cells x mod %d [null mean, sd, permuted >= observed, (observed - mean)/sd]" % pc["modulus"]] = [
                ps["null_mean"], ps["null_sd"], ps["permuted_at_least_observed"],
                round((st["observed_bits"] - ps["null_mean"]) / ps["null_sd"], 2)]
            row["share of the deficit removed by the cells x mod %d" % pc["modulus"]] = round(
                (st["null_mean"] - ps["null_mean"]) / (st["null_mean"] - st["observed_bits"]), 3)
        rows[st["A"]] = row
    side[label] = rows
dep["position_of_the_observed_value (not predeclared)"] = side
dep["observed_below_every_permuted_value_on_the_primary_range"] = all(
    v["permuted_at_least_observed"] == 200 for k, v in verdict.items() if "primary" in k)
OUT["dependence_test"] = dep
OUT["lattice"] = full["lattice"]
OUT["helper_counters"] = full["counters"]

json.dump(OUT, sys.stdout, indent=1)
sys.stdout.write("\n")
shutil.rmtree(tmp, ignore_errors=True)
log("done; peak memory of the Python process %d MB, of the largest child %d MB" % (
    resource.getrusage(resource.RUSAGE_SELF).ru_maxrss // 1024, resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss // 1024))
