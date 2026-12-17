"""Index-shift conjugates of the 3x+c maps: checker for research/Index-shift-conjugates.md.

Python 3.8+ with numpy, and g++ with C++17. The heavy enumerations are in
index_shift_conjugates.cpp, which this script compiles into a temporary directory.

    python3 experiments/index_shift_conjugates.py > experiments/index_shift_conjugates_results.json

About one minute on one core and 0.25 GB. Progress goes to stderr. Every number quoted
in the note is recomputed here; the assertions are exact integer or rational tests unless
a tolerance is written next to them.

Notation. P(i) is the i-th prime, P(1) = 2. S_k is completely multiplicative with
S_k(P(i)) = P(i+k). L_k is its left inverse under the kill convention: L_k(P(i)) = P(i-k)
for i > k and 1 for i <= k. R_k is the shift down under the reflect convention:
R_k(P(i)) = P(i-k) for i > k, 1 for i = k, 1/P(k-i) for i < k. U_c(x) is the odd part of
3x+c and T_c is the shortened map.
"""
import json
import os
import shutil
import subprocess
import sys
import tempfile
from collections import Counter
from decimal import Decimal, getcontext
from fractions import Fraction
from math import exp, fsum, gcd, log

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = {"commit_read": "a8e0eac", "date": "2026-12-17"}

SQUARES_X = 10**7      # shift squares: x up to here
SQUARES_J = 20         # and at most this many odd steps
DROPS_N = 10**6        # first drops and one-step means: n up to here
XDENS_X = 6 * 10**6    # averages in original coordinates: x up to here
NDENS_N = 10**7        # pattern counts in shifted coordinates: n up to here
PATTERN_J = 4          # divisibility patterns over steps 0..4
LEAVE_X = 30030 * 1000 # a whole number of periods of 2*3*5*7*11*13


def log_(msg):
    print(msg, file=sys.stderr, flush=True)


def r6(x):
    return float("%.6f" % x)


def frac(q):
    q = Fraction(q)
    return "%d/%d" % (q.numerator, q.denominator)


# ------------------------------------------------------------------ helper build
def build_helper():
    tmp = tempfile.mkdtemp(prefix="index_shift_conjugates_")
    exe = os.path.join(tmp, "index_shift_conjugates")
    subprocess.run(["g++", "-O2", "-std=c++17", "-o", exe, os.path.join(HERE, "index_shift_conjugates.cpp")],
                   check=True)
    return tmp, exe


def helper(exe, *args):
    res = subprocess.run([exe] + [str(a) for a in args], check=True, capture_output=True, text=True)
    return json.loads(res.stdout)


# ------------------------------------------------------------------ primes (independent of the helper)
PRIME_LIMIT = 2 * 10**7
_sieve = np.ones(PRIME_LIMIT + 1, dtype=bool)
_sieve[:2] = False
for _i in range(2, int(PRIME_LIMIT**0.5) + 1):
    if _sieve[_i]:
        _sieve[_i * _i::_i] = False
PRIMES = [int(p) for p in np.flatnonzero(_sieve)]
PINDEX = {p: i for i, p in enumerate(PRIMES[:200000])}  # 0-based index of the small primes
del _sieve


def P(i):
    """The i-th prime, P(1) = 2."""
    return PRIMES[i - 1]


def factor(n):
    """Prime factorisation by trial division, as a list of (prime, exponent)."""
    out = []
    for p in PRIMES:
        if p * p > n:
            break
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            out.append((p, e))
    if n > 1:
        out.append((n, 1))
    return out


def is_prime(n):
    if n < 2:
        return False
    for p in PRIMES:
        if p * p > n:
            return True
        if n % p == 0:
            return False
    raise ValueError("beyond the table")


def next_prime(p):
    if p in PINDEX:
        return PRIMES[PINDEX[p] + 1]
    q = p + 1
    while not is_prime(q):
        q += 1
    return q


def prev_prime(p):
    if p in PINDEX:
        return PRIMES[PINDEX[p] - 1]
    q = p - 1
    while not is_prime(q):
        q -= 1
    return q


def S(n, k=1):
    r = 1
    for p, e in factor(n):
        for _ in range(k):
            p = next_prime(p)
        r *= p**e
    return r


def L(n, k=1):
    """Left inverse of S_k, kill convention."""
    r = 1
    for p, e in factor(n):
        i = PINDEX[p] + 1 if p in PINDEX else None
        if i is not None:
            if i > k:
                r *= P(i - k)**e
        else:
            for _ in range(k):
                p = prev_prime(p)
            r *= p**e
    return r


def R(q, k):
    """Shift down by k under the reflect convention, on positive rationals."""
    q = Fraction(q)
    r = Fraction(1)
    for part, sign in ((q.numerator, 1), (q.denominator, -1)):
        for p, e in factor(part):
            i = PINDEX[p] + 1
            if i > k:
                r *= Fraction(P(i - k))**(sign * e)
            elif i < k:
                r /= Fraction(P(k - i))**(sign * e)
    return r


def Asym(n, k):
    """The symmetric shift P(i) -> P(i+k) P(i-k), reflect convention, on positive integers."""
    r = Fraction(1)
    for p, e in factor(n):
        i = PINDEX[p] + 1
        r *= Fraction(P(i + k))**e
        if i > k:
            r *= Fraction(P(i - k))**e
        elif i < k:
            r /= Fraction(P(k - i))**e
    return r


def U(x, c):
    t = 3 * x + c
    v = (t & -t).bit_length() - 1
    return t >> v, v


def T(x, c):
    return (3 * x + c) // 2 if x & 1 else x // 2


def orbit_U(x, c, steps):
    out = [x]
    for _ in range(steps):
        x = U(x, c)[0]
        out.append(x)
    return out


CYCLES = {1: [[1]], -1: [[1], [5, 7], [17, 25, 37, 55, 41, 61, 91]]}


# ------------------------------------------------------------------ 1. exact structure
def section_structure(exe):
    log_("structure: bijections, conjugacies, images")
    res = {}
    N = 20000
    # (a) S_k is a bijection from 1..N onto the integers coprime to P(1)..P(k) that it reaches,
    #     and every integer m <= N coprime to P(1)..P(k) is S_k(L_k(m)).
    bij = {}
    for k in (1, 2, 3):
        primorial = 1
        for i in range(1, k + 1):
            primorial *= P(i)
        vals = [S(n, k) for n in range(1, 2001)]
        assert len(set(vals)) == len(vals)
        assert all(gcd(v, primorial) == 1 for v in vals)
        assert all(L(v, k) == n for n, v in enumerate(vals, 1))
        reached = 0
        for m in range(1, N + 1):
            if gcd(m, primorial) == 1:
                assert S(L(m, k), k) == m
                reached += 1
        bij[str(k)] = {"primorial": primorial, "sources_checked": 2000, "targets_checked": reached}
        # size bounds n <= S_k(n) <= n^(log P(k+1) / log 2), with equality on the right at powers of 2
        for n, v in enumerate(vals, 1):
            assert v >= n and log(v) <= log(n) * log(P(k + 1)) / log(2) * (1 + 1e-12) + 1e-12
        assert all(S(2**e, k) == P(k + 1)**e for e in range(1, 11))
    res["bijection"] = bij
    # (b) conjugates
    conj = {}
    for c in (1, -1):
        for n in range(1, N + 1):
            x = S(n, 1)
            u1 = L(U(x, c)[0], 1)
            assert u1 == L(S(2 * n, 1) + c, 1)           # U1~(n) = L_1(S_1(2n) + c)
            assert u1 % 2 == 1                           # the image of U1~ is odd
            if n <= 4000:
                x2 = S(n, 2)
                y2 = U(x2, c)[0]
                assert gcd(y2, 6) == 1                   # U_c maps the numbers coprime to 6 into themselves
                assert S(L(y2, 2), 2) == y2
                assert L(y2, 2) == L(L(U(S(S(n, 1), 1), c)[0], 1), 1)  # U2~ = L_1 U1~ S_1
        # onto: every y coprime to 6 has parents coprime to 6; two of every three admissible halving counts
        for y in range(1, 2000):
            if gcd(y, 6) != 1:
                continue
            adm = [v for v in range(1, 14) if (2**v * y - c) % 3 == 0]
            flags = []
            for v in adm:
                x = (2**v * y - c) // 3
                assert x % 2 == 1 and U(x, c) == (y, v)
                flags.append(x % 3 != 0)
            assert len(adm) == 6 or len(adm) == 7
            for i in range(len(flags) - 2):
                assert sum(flags[i:i + 3]) == 2
        # every odd m <= 399 is a value of U1~
        targets = set(range(1, 400, 2))
        seen = set()
        for m in targets:
            y = S(m, 1)
            assert gcd(y, 6) == 1
            v = next(v for v in range(1, 10) if (2**v * y - c) % 3 == 0)
            x = (2**v * y - c) // 3
            assert L(U(x, c)[0], 1) == m
            seen.add(m)
        assert seen == targets
        conj["+1" if c > 0 else "-1"] = {"n_checked_level1": N, "n_checked_level2": 4000,
                                           "onto_checked_y_below": 2000}
    res["conjugacy"] = conj
    # (b) k >= 3: exact share of the image of S_k that U_c keeps inside it
    lv = helper(exe, "leave", LEAVE_X)
    rows = []
    stay = Fraction(1)
    for entry in lv["levels"]:
        k = entry["k"]
        stay = Fraction(1)
        for i in range(3, k + 1):
            stay *= Fraction(P(i) - 2, P(i) - 1)
        for sgn in ("+1", "-1"):
            inside, kept = entry[sgn]
            assert Fraction(kept, inside) == stay, (k, sgn)
        rows.append({"k": k, "stays_exact": frac(stay), "leaves_exact": frac(1 - stay),
                     "stays": r6(stay), "inside_up_to_X": entry["+1"][0], "kept_up_to_X": entry["+1"][1]})
    res["leaving_the_image"] = {"X": LEAVE_X, "levels": rows}
    # asymptotic constant: prod_{5<=q<=y} (q-2)/(q-1) ~ K / ln y with K = 4 C2 exp(-gamma)
    prod = 1.0
    c2 = 1.0
    checkpoints = {}
    for p in PRIMES:
        if p >= 3:
            c2 *= p * (p - 2) / ((p - 1) ** 2)
        if p >= 5:
            prod *= (p - 2) / (p - 1)
        if p in (97, 9973, 999983, PRIMES[-1]):
            checkpoints[p] = prod * log(p)
    gamma = 0.5772156649015329
    K = 4 * c2 * exp(-gamma)
    res["leaving_asymptotic"] = {"twin_prime_constant_to_2e7": r6(c2), "K": r6(K),
                                 "product_times_log": {str(p): r6(v) for p, v in checkpoints.items()}}
    assert abs(c2 - 0.6601618) < 1e-6 and abs(checkpoints[PRIMES[-1]] / K - 1) < 0.01
    return res


# ------------------------------------------------------------------ 2a. tables
def section_tables():
    log_("tables")
    res = {}
    rows = []
    for n in range(1, 25):
        rows.append([n, S(n, 1), L(U(S(n, 1), 1)[0], 1), L(U(S(n, 1), -1)[0], 1),
                     S(n, 2), L(U(S(n, 2), 1)[0], 2), L(U(S(n, 2), -1)[0], 2)])
    res["columns"] = ["n", "S1(n)", "U1~ c=+1", "U1~ c=-1", "S2(n)", "U2~ c=+1", "U2~ c=-1"]
    res["rows"] = rows
    # the orbit of 27
    orb = [27]
    while orb[-1] != 1:
        orb.append(U(orb[-1], 1)[0])
    assert len(orb) == 42 and max(orb) == 3077
    res["orbit_27_plus"] = {"odd_steps": len(orb) - 1, "orbit": orb,
                            "level1": [L(x, 1) for x in orb],
                            "level2_from_41": [L(x, 2) for x in orb[1:]],
                            "L2_of_27_kill": L(27, 2)}
    assert all(S(L(x, 1), 1) == x for x in orb) and all(S(L(x, 2), 2) == x for x in orb[1:])
    # order is not preserved along this orbit
    inv = sum(1 for i in range(len(orb)) for j in range(len(orb))
              if orb[i] < orb[j] and L(orb[i], 1) > L(orb[j], 1))
    res["orbit_27_plus"]["order_reversed_pairs_level1"] = inv
    res["orbit_27_plus"]["max_level1"] = max(L(x, 1) for x in orb)
    # level-1 orbit of n = 27 itself, i.e. the orbit of S1(27) = 125
    o125 = [125]
    while o125[-1] != 1:
        o125.append(U(o125[-1], 1)[0])
    res["level1_orbit_of_n_27"] = {"original": o125, "level1": [L(x, 1) for x in o125]}
    om = orbit_U(27, -1, 4)
    res["orbit_27_minus"] = {"orbit": om, "level1": [L(x, 1) for x in om], "level2_from_5": [L(x, 2) for x in om[1:]]}
    assert om == [27, 5, 7, 5, 7]
    cyc = []
    for cy in CYCLES[-1]:
        for i, x in enumerate(cy):
            assert U(x, -1)[0] == cy[(i + 1) % len(cy)]
        l1 = [L(x, 1) for x in cy]
        l2 = [L(x, 2) for x in cy]
        cyc.append({"original": cy, "level1": l1, "level2": l2,
                    "min_original": min(cy), "min_level1_is_image_of": cy[l1.index(min(l1))],
                    "min_level2_is_image_of": cy[l2.index(min(l2))],
                    "level2_parity_word": [1 - (v & 1) for v in l2]})
    res["cycles_minus"] = cyc
    return res


# ------------------------------------------------------------------ 1c. divisibility patterns
def chain_weights(m):
    """Order d of 2 modulo m and the law of the halving count modulo d."""
    d = 1
    while pow(2, d, m) != 1:
        d += 1
    w = {a: Fraction(2**(d - a), 2**d - 1) for a in range(1, d + 1)}
    assert sum(w.values()) == 1
    return d, w


def transition(m, c):
    d, w = chain_weights(m)
    half = pow(2, -1, m)
    M = [[Fraction(0)] * m for _ in range(m)]
    for r in range(m):
        for a, wa in w.items():
            M[r][(3 * r + c) * pow(half, a, m) % m] += wa
    return M


def pattern_law(primes, c, J, init):
    """Joint law of the divisibility pattern by the given primes along steps 0..J.

    init is the law of the starting residue modulo the product. The key is a tuple of
    bit masks, one per prime, bit i set when the prime divides the i-th orbit value."""
    m = 1
    for q in primes:
        m *= q
    M = transition(m, c)
    def bits(r):
        return tuple(1 if r % q == 0 else 0 for q in primes)
    state = {}
    for r in range(m):
        if init[r]:
            state[(r, bits(r))] = state.get((r, bits(r)), 0) + init[r]
    for step in range(1, J + 1):
        nxt = {}
        for (r, key), pr in state.items():
            for r2 in range(m):
                if M[r][r2]:
                    b = bits(r2)
                    k2 = tuple(key[i] | (b[i] << step) for i in range(len(primes)))
                    nxt[(r2, k2)] = nxt.get((r2, k2), 0) + pr * M[r][r2]
        state = nxt
    law = {}
    for (r, key), pr in state.items():
        law[key] = law.get(key, 0) + pr
    assert sum(law.values()) == 1
    return law


def return_law(q, c, kmax):
    """f(k) = chance that the first return to residue 0 takes k odd steps, and the mean."""
    M = transition(q, c)
    vec = [M[0][r] if r else Fraction(0) for r in range(q)]
    assert M[0][0] == 0
    f = {}
    for k in range(2, kmax + 1):
        f[k] = sum(vec[r] * M[r][0] for r in range(1, q))
        vec = [sum(vec[r] * M[r][s] for r in range(1, q)) if s else Fraction(0) for s in range(q)]
    # mean return time by solving (I - Q) h = 1 on the nonzero residues, exactly
    n = q - 1
    A = [[(1 if i == j else 0) - M[i + 1][j + 1] for j in range(n)] + [Fraction(1)] for i in range(n)]
    for i in range(n):
        piv = next(r for r in range(i, n) if A[r][i] != 0)
        A[i], A[piv] = A[piv], A[i]
        A[i] = [v / A[i][i] for v in A[i]]
        for r in range(n):
            if r != i and A[r][i] != 0:
                A[r] = [a - A[r][i] * b for a, b in zip(A[r], A[i])]
    h = [A[i][n] for i in range(n)]
    mean = 1 + sum(M[0][r + 1] * h[r] for r in range(n))
    return f, mean


def survival(primes, c, steps):
    """Chance that no listed prime divides U^i(x), i = 1..j, given none divides x (j = 1..steps)."""
    m = 1
    for q in primes:
        m *= q
    M = transition(m, c)
    alive = [r for r in range(m) if all(r % q for q in primes)]
    vec = {r: Fraction(1, len(alive)) for r in alive}
    out = []
    for _ in range(steps):
        nxt = {r: Fraction(0) for r in alive}
        for r, pr in vec.items():
            for r2 in alive:
                if M[r][r2]:
                    nxt[r2] += pr * M[r][r2]
        vec = nxt
        out.append(sum(vec.values()))
    # decay rate by power iteration in floating point
    fv = {r: 1.0 / len(alive) for r in alive}
    Mf = {r: {r2: float(M[r][r2]) for r2 in alive if M[r][r2]} for r in alive}
    rate = 0.0
    for _ in range(400):
        nxt = {r: 0.0 for r in alive}
        for r, pr in fv.items():
            for r2, t in Mf[r].items():
                nxt[r2] += pr * t
        rate = sum(nxt.values())
        fv = {r: v / rate for r, v in nxt.items()}
    return out, rate


def compare_patterns(law, counts, total):
    """Pearson statistic of observed pattern counts against an exact law."""
    chi2 = 0.0
    cells = 0
    worst = (0.0, None)
    for key, pr in law.items():
        if pr == 0:
            continue
        e = float(pr) * total
        o = counts.get(key, 0)
        z = (o - e) / (e * (1 - float(pr))) ** 0.5
        chi2 += (o - e) ** 2 / e
        cells += 1
        if abs(z) > abs(worst[0]):
            worst = (z, key)
    impossible = sum(v for k, v in counts.items() if law.get(k, 0) == 0)
    return {"cells": cells, "chi_square": round(chi2, 2), "largest_z": round(worst[0], 2),
            "count_in_cells_of_probability_zero": impossible}


def section_patterns(exe):
    log_("patterns: exact laws for 5, 7 and 35")
    res = {}
    J = PATTERN_J
    uniform5 = [Fraction(1, 5)] * 5
    uniform7 = [Fraction(1, 7)] * 7
    uniform35 = [Fraction(1, 35)] * 35
    laws = {}
    for c in (1, -1):
        laws[c] = {5: pattern_law((5,), c, J, uniform5), 7: pattern_law((7,), c, J, uniform7),
                   35: pattern_law((5, 7), c, J, uniform35)}
        # the uniform law is stationary: each transition matrix is doubly stochastic
        for q in (5, 7, 35):
            M = transition(q, c)
            assert all(sum(M[r][s] for r in range(q)) == 1 for s in range(q))
    # mirror: the two signs give the same law
    for q in (5, 7, 35):
        assert laws[1][q] == laws[-1][q]
    res["signs_have_equal_laws"] = True
    law5, law7, law35 = laws[1][5], laws[1][7], laws[1][35]
    # marginals of the joint law
    m5, m7 = {}, {}
    for (a, b), pr in law35.items():
        m5[(a,)] = m5.get((a,), 0) + pr
        m7[(b,)] = m7.get((b,), 0) + pr
    assert m5 == law5 and m7 == law7
    def show(law):
        return {format(k[0], "0%db" % (J + 1))[::-1]: frac(v) for k, v in sorted(law.items()) if v}
    res["law_5"] = show(law5)   # the string lists steps 0..J from left to right
    res["law_7"] = show(law7)
    res["patterns_with_positive_probability"] = {"5": len(res["law_5"]), "7": len(res["law_7"]),
                                                 "35": sum(1 for v in law35.values() if v)}
    # single times: P(q | x_i) = 1/q, and 5, 7 independent at a single time
    for i in range(J + 1):
        assert sum(v for k, v in law5.items() if k[0] >> i & 1) == Fraction(1, 5)
        assert sum(v for k, v in law7.items() if k[0] >> i & 1) == Fraction(1, 7)
        assert sum(v for k, v in law35.items() if (k[0] >> i & 1) and (k[1] >> i & 1)) == Fraction(1, 35)
        if i < J:  # never at two consecutive steps
            assert sum(v for k, v in law5.items() if (k[0] >> i & 3) == 3) == 0
            assert sum(v for k, v in law7.items() if (k[0] >> i & 3) == 3) == 0
    # lag two: the return criterion 2^e = -3 (mod q) of Prime-chain-transfers
    lag2_5 = sum(v for k, v in law5.items() if (k[0] & 5) == 5) * 5
    lag2_7 = sum(v for k, v in law7.items() if (k[0] & 5) == 5) * 7
    lag2_35 = sum(v for k, v in law35.items() if (k[0] & 5) == 5 and (k[1] & 5) == 5) * 35
    assert lag2_5 == Fraction(8, 15) and lag2_7 == Fraction(2, 7) and lag2_35 == Fraction(128, 4095)
    for q, e_class, d in ((5, 1, 4), (7, 2, 3)):
        assert pow(2, e_class, q) == (-3) % q and chain_weights(q)[0] == d
    res["lag_two_return_decimal"] = {"35": float("%.4f" % lag2_35),
                                     "35_if_independent": float("%.4f" % (lag2_5 * lag2_7))}
    res["lag_two_return"] = {"5": frac(lag2_5), "7": frac(lag2_7), "35": frac(lag2_35),
                             "35_if_independent": frac(lag2_5 * lag2_7),
                             "unconditional_5": frac(lag2_5 / 5), "if_independent_5": "1/25",
                             "unconditional_7": frac(lag2_7 / 7), "if_independent_7": "1/49"}
    # lag-one cross dependence of 5 and 7: 5 | x_0 and 7 | x_1
    cross = sum(v for k, v in law35.items() if (k[0] & 1) and (k[1] & 2))
    res["cross_5_then_7"] = {"exact": frac(cross), "if_independent": "1/35"}
    # renewal structure
    ren = {}
    for q in (5, 7):
        f, mean = return_law(q, 1, 60)
        f2, mean2 = return_law(q, -1, 60)
        assert f == f2 and mean == mean2 == q
        ren[str(q)] = {"f": {str(k): frac(f[k]) for k in range(2, 7)},
                       "f_decimal": {str(k): r6(f[k]) for k in range(2, 11)},
                       "mass_up_to_60": r6(sum(f.values())), "mean_return_time": frac(mean)}
    res["return_time"] = ren
    # staying inside the image of S_3 and S_4 for j steps
    s3, rate3 = survival((5,), 1, 8)
    s4, rate4 = survival((5, 7), 1, 8)
    assert s3[0] == Fraction(3, 4) and s4[0] == Fraction(5, 8)
    assert survival((5,), -1, 8)[0] == s3 and survival((5, 7), -1, 8)[0] == s4
    res["staying_in_image"] = {"k3": {"exact_first_three": [frac(v) for v in s3[:3]],
                                      "decimal": [r6(v) for v in s3], "decay_rate": r6(rate3)},
                               "k4": {"exact_first_three": [frac(v) for v in s4[:3]],
                                      "decimal": [r6(v) for v in s4], "decay_rate": r6(rate4)}}
    # census in original coordinates
    log_("patterns: census in original coordinates")
    xd = helper(exe, "xdens", XDENS_X, J)
    cen = {}
    for sgn, c in (("+1", 1), ("-1", -1)):
        v = xd["signs"][sgn]
        total = v["coprime_to_6"]
        c5, c7, c35 = Counter(), Counter(), Counter()
        for b5, b7, n in v["patterns"]:
            c5[(b5,)] += n
            c7[(b7,)] += n
            c35[(b5, b7)] += n
        assert sum(c35.values()) == total
        cen[sgn] = {"starts": total, "5": compare_patterns(law5, c5, total),
                    "7": compare_patterns(law7, c7, total), "35": compare_patterns(law35, c35, total),
                    "lag_two_5": [sum(n for k, n in c5.items() if (k[0] & 5) == 5),
                                  r6(float(lag2_5 / 5) * total)],
                    "lag_two_7": [sum(n for k, n in c7.items() if (k[0] & 5) == 5),
                                  r6(float(lag2_7 / 7) * total)],
                    "lag_two_35": [sum(n for k, n in c35.items() if (k[0] & 5) == 5 and (k[1] & 5) == 5),
                                   r6(float(lag2_35 / 35) * total)]}
        for q in ("5", "7", "35"):
            assert cen[sgn][q]["count_in_cells_of_probability_zero"] == 0
            assert abs(cen[sgn][q]["largest_z"]) < 5
        if sgn == "+1":
            res["census_table_5"] = [[format(k[0], "0%db" % (J + 1))[::-1], frac(pr),
                                      r6(float(pr) * total), c5.get(k, 0)]
                                     for k, pr in sorted(law5.items()) if pr]
            res["census_table_7"] = [[format(k[0], "0%db" % (J + 1))[::-1], frac(pr),
                                      r6(float(pr) * total), c7.get(k, 0)]
                                     for k, pr in sorted(law7.items()) if pr]
        else:
            for row, (k, pr) in zip(res["census_table_5"], ((k, pr) for k, pr in sorted(law5.items()) if pr)):
                row.append(c5.get(k, 0))
            for row, (k, pr) in zip(res["census_table_7"], ((k, pr) for k, pr in sorted(law7.items()) if pr)):
                row.append(c7.get(k, 0))
    res["census_table_columns"] = ["pattern over steps 0..4", "exact probability", "expected count",
                                   "count for c=+1", "count for c=-1"]
    res["census_original"] = {"X": XDENS_X, "signs": cen}
    # census in shifted coordinates: x = S_2(n), n uniform. Heuristic starting law.
    log_("patterns: census in level-2 coordinates")
    init35 = [None] * 35
    for r in range(35):
        p5 = Fraction(1, 2) if r % 5 == 0 else Fraction(1, 8)
        p7 = Fraction(1, 3) if r % 7 == 0 else Fraction(1, 9)
        init35[r] = p5 * p7
    assert sum(init35) == 1
    nd = helper(exe, "ndens", NDENS_N, J)
    ncen = {}
    for sgn, c in (("+1", 1), ("-1", -1)):
        lawn = pattern_law((5, 7), c, J, init35)
        v = nd["signs"][sgn]
        total = v["starts"]
        c35 = Counter()
        for b5, b7, n in v["patterns"]:
            c35[(b5, b7)] += n
        lawn5, c5 = {}, Counter()
        for (a, b), pr in lawn.items():
            lawn5[(a,)] = lawn5.get((a,), 0) + pr
        for (a, b), n in c35.items():
            c5[(a,)] += n
        even_then_even2 = sum(pr for k, pr in lawn5.items() if (k[0] & 5) == 5)
        assert even_then_even2 == Fraction(4, 15)
        ncen[sgn] = {"starts": total, "parity_word": compare_patterns(lawn5, c5, total),
                     "parity_and_divisibility_by_3": compare_patterns(lawn, c35, total),
                     "even_at_steps_0_and_2": [sum(n for k, n in c5.items() if (k[0] & 5) == 5),
                                               r6(float(even_then_even2) * total)],
                     "S2_mod_8": v["S2_mod_8"], "S2_mod_5": v["S2_mod_5"]}
        assert v["S2_mod_5"][0] == total // 2
    res["census_shifted"] = {"N": NDENS_N, "model": "heuristic", "signs": ncen,
                             "even_at_steps_0_and_2_model": "4/15", "same_event_original_density": "8/75"}
    return res, xd


# ------------------------------------------------------------------ 1d. reflect convention
def section_reflect():
    log_("reflect convention")
    res = {}
    # kernel generators
    ker = {}
    for k in range(1, 7):
        gens = [P(k)] + [P(k - i) * P(k + i) for i in range(1, k)]
        assert all(R(g, k) == 1 for g in gens)
        ker[str(k)] = gens
    res["kernel_generators"] = ker
    # for k = 1 the reflect and kill conventions agree
    assert all(R(n, 1) == L(n, 1) for n in range(1, 3000))
    # integers in the kernel are exactly the products of the generators (k = 2, 3; n <= 20000)
    kernel_lists = {}
    for k in (2, 3):
        gens = ker[str(k)]
        prods = {1}
        frontier = [1]
        while frontier:
            new = []
            for a in frontier:
                for g in gens:
                    b = a * g
                    if b <= 20000 and b not in prods:
                        prods.add(b)
                        new.append(b)
            frontier = new
        found = {n for n in range(1, 20001) if R(n, k) == 1}
        assert found == prods
        kernel_lists[str(k)] = sorted(found)[:12]
    res["kernel_integers_first"] = kernel_lists
    # the image of the positive integers: denominators supported on P(1..k-1)
    for k in (2, 3, 4):
        allowed = 1
        for i in range(1, k):
            allowed *= P(i)
        for n in range(1, 3000):
            den = R(n, k).denominator
            while gcd(den, allowed) > 1:
                den //= gcd(den, allowed)
            assert den == 1
    # a Collatz step under R_2: the factor 3 disappears and halving becomes doubling
    assert R(3, 2) == 1 and R(2, 2) == Fraction(1, 2) and R(5, 2) == 2 and R(10, 2) == 1
    for x in range(1, 5001):
        assert R(3 * x, 2) == R(x, 2)
        for c in (1, -1):
            if x % 2 == 0:
                assert R(T(x, c), 2) == 2 * R(x, 2)
            else:
                assert R(T(x, c), 2) == 2 * R(3 * x + c, 2)
                y, v = U(x, c)
                assert R(y, 2) == 2**v * R(3 * x + c, 2)
    # R_k o T_c does not factor through R_k: smallest pair with equal images and unequal successors
    wit = {}
    for k in range(2, 9):
        for c in (1, -1):
            best = None
            seen = {}
            for n in range(1, 400):
                key = R(n, k)
                if key in seen:
                    for m in seen[key]:
                        if R(T(m, c), k) != R(T(n, c), k):
                            cand = (n, m)
                            if best is None or cand < best:
                                best = cand
                    if best is not None and best[0] == n:
                        break
                seen.setdefault(key, []).append(n)
            assert best is not None
            n, m = best
            wit["k=%d,c=%+d" % (k, c)] = [m, n, frac(R(m, k)), frac(R(T(m, c), k)), frac(R(T(n, c), k))]
    res["no_factor_map_witness"] = wit
    assert wit["k=2,c=+1"][:2] == [1, 3]
    # the symmetric shifts descend: A_1 is integer valued and injective, and the Chebyshev relation holds
    a1 = [Asym(n, 1) for n in range(1, 20001)]
    assert all(v.denominator == 1 for v in a1) and len(set(a1)) == len(a1)
    res["A1_first"] = [int(v) for v in a1[:12]]
    for n in range(1, 1501):
        for k in range(1, 5):
            lhs = Fraction(1)
            ak = Asym(n, k)
            for part, sign in ((ak.numerator, 1), (ak.denominator, -1)):
                lhs *= Asym(part, 1) ** sign
            below = Fraction(n) ** 2 if k == 1 else Asym(n, k - 1)
            assert lhs == Asym(n, k + 1) * below
    res["A2_of_2"] = frac(Asym(2, 2))
    # the plain shift does not descend: R_1 kills 2 while the two-sided shift moves index 0 to index 1
    res["mirror_products"] = {str(k): [frac(R(P(k - i), k) * R(P(k + i), k)) for i in range(1, k)]
                              for k in (2, 3, 4)}
    assert all(v == "1/1" for vs in res["mirror_products"].values() for v in vs)
    return res


# ------------------------------------------------------------------ 1e. smooth version
getcontext().prec = 70
D = Decimal
GAMMA = D("0.5772156649015328606065120900824024310421593359399235988057672348848677")
SOLDNER = D("1.4513692348833810502839684858920274494930322836480158630930045906")
LI2 = D("1.0451637801174927848445888891946131365226155781512015758329091440")


def Ei(u):
    """Exponential integral for real u != 0, by its convergent power series."""
    u = D(u)
    s = GAMMA + abs(u).ln()
    term = D(1)
    k = 0
    while True:
        k += 1
        term = term * u / k
        add = term / k
        s += add
        if k > abs(u) and abs(add) < D(10) ** (-(getcontext().prec - 5)):
            return s


def li(x):
    return Ei(D(x).ln())


def _solve_Ei(t, sign):
    """u with Ei(u) = t; u > 0 for sign = +1 (any t), u < 0 for sign = -1 (t < 0)."""
    t = D(t)
    # w = ln|u|. Below u = -54 the alternating series loses too many digits, so the lower
    # branch is restricted to targets t < Ei(-54), about -6e-26.
    lo, hi = D(-170), (D(6) if sign > 0 else D(54).ln())
    assert sign > 0 or t < D("-1e-20")
    def f(w):
        return Ei(sign * w.exp()) - t
    # Ei(e^w) increases in w; Ei(-e^w) increases in w as well (towards 0)
    for _ in range(60):
        mid = (lo + hi) / 2
        if f(mid) > 0:
            hi = mid
        else:
            lo = mid
    u = sign * ((lo + hi) / 2).exp()
    for _ in range(60):          # Newton, dEi/du = e^u / u
        step = (Ei(u) - t) * u / u.exp()
        u -= step
        if abs(step) < abs(u) * D(10) ** (-(getcontext().prec - 10)):
            break
    return u


def li_inv(t):
    """The x > 1 with li(x) = t."""
    return _solve_Ei(t, 1).exp()


def li_inv_low(t):
    """The x in (0, 1) with li(x) = t, for t < 0."""
    return _solve_Ei(t, -1).exp()


def flow(x, t):
    """Time-t map of dx/dt = ln x."""
    x = D(x)
    if x > 1:
        return li_inv(li(x) + D(t))
    s = li(x) + D(t)
    assert s < 0, "the orbit reaches 0 before time t"
    return li_inv_low(s)


def sig(x, n=10):
    return "%.*g" % (n, float(x)) if abs(x) < D(10) ** 15 else format(x, ".%de" % (n - 1))


# OEIS A007097, a(0)..a(23); the checker recomputes a(0)..a(11) and quotes the rest
TOWER_OEIS = [1, 2, 3, 5, 11, 31, 127, 709, 5381, 52711, 648391, 9737333, 174440041, 3657500101,
              88362852307, 2428095424619, 75063692618249, 2586559730396077, 98552043847093519,
              4123221751654370051, 188272405179937051081, 9332039515881088707361,
              499720579610303128776791, 28785866289100396890228041]


def section_smooth(exe):
    log_("smooth version")
    res = {}
    # regressions: three independent classical constants
    assert abs(li(SOLDNER)) < D(10) ** -55
    assert abs(li(2) - LI2) < D(10) ** -55
    e = D(1).exp()
    res["constants"] = {"soldner_mu": sig(SOLDNER, 12), "li_2": sig(li(2), 12), "li_e": sig(li(e), 12),
                        "e_minus_li_e": sig(e - li(e), 12), "time_from_one_half_to_zero": sig(-li(D("0.5")), 12)}
    # inverse checks
    for t in ("-40", "-3", "0", "1", "2", "25", "1e15"):
        assert abs(li(li_inv(D(t))) - D(t)) < D(10) ** -40 * max(1, abs(D(t)))
    for t in ("-40", "-3", "-0.01"):
        x = li_inv_low(D(t))
        assert 0 < x < 1 and abs(li(x) - D(t)) < D(10) ** -40
    # x - li(x) >= e - li(e) on (1, infinity): spot check on a grid
    floor_ = e - li(e)
    for i in range(1, 400):
        x = 1 + D(i) / 40
        assert x - li(x) >= floor_ - D(10) ** -50
    # the reciprocal is a symmetry of the flow to first order only
    rec = []
    for eps in ("0.1", "0.01", "0.001", "0.0001"):
        x = 1 + D(eps)
        t = D(1)
        prod = flow(x, t) * flow(1 / x, t)
        coeff = (1 - prod) / (D(eps) ** 2)
        rec.append({"x_minus_1": eps, "product_at_t_1": sig(prod, 12), "one_minus_product_over_eps2": sig(coeff, 8)})
    exact_coeff = 2 * e * (e - 1)
    res["reciprocal_under_flow"] = {"rows": rec, "limit_2e(e-1)": sig(exact_coeff, 8)}
    assert abs(D(rec[-1]["one_minus_product_over_eps2"]) / exact_coeff - 1) < D("0.001")
    # the exact mirror sigma on (1, mu): li(sigma(x)) = li(x), sigma(x) in (0, 1)
    mir = []
    for eps in ("0.4", "0.1", "0.01", "0.001", "0.0001"):
        x = 1 + D(eps)
        sx = li_inv_low(li(x))
        # sigma commutes with the flow where both sides are defined
        t = D("-0.5")
        assert abs(li_inv_low(li(flow(x, t))) - flow(sx, t)) < D(10) ** -40
        mir.append({"x": sig(x, 6), "sigma": sig(sx, 10), "x_times_sigma": sig(x * sx, 10),
                    "one_minus_product_over_eps2": sig((1 - x * sx) / D(eps) ** 2, 8)})
    res["mirror"] = mir
    assert abs(D(mir[-1]["one_minus_product_over_eps2"]) - 2) < D("0.001")
    res["mirror_at_1.45"] = sig(li_inv_low(li(D("1.45"))), 6)
    # index tending to minus infinity: li^{-1}(s) = 1 + exp(s - gamma) (1 + o(1))
    res["negative_index"] = [{"s": s, "li_inv_minus_1": sig(li_inv(D(s)) - 1, 8),
                              "ratio_to_exp(s-gamma)": sig((li_inv(D(s)) - 1) / (D(s) - GAMMA).exp(), 8)}
                             for s in ("0", "-1", "-2", "-5", "-10", "-20")]
    assert abs(D(res["negative_index"][-1]["ratio_to_exp(s-gamma)"]) - 1) < D("1e-6")
    assert abs(li_inv(D(0)) - SOLDNER) < D(10) ** -40
    # towers
    tw = helper(exe, "tower", 10**6)
    assert tw["tower"] == TOWER_OEIS[:12]
    assert tw["height_exceeds_level"] == 0
    assert P(P(P(P(P(P(P(P(P(P(1)))))))))) == 648391 and P(648391) == 9737333
    res["discrete_tower_recomputed"] = tw["tower"]
    res["discrete_tower_quoted_from_OEIS_A007097"] = TOWER_OEIS[12:]
    res["tree_height_vs_level"] = {"N": tw["N"], "height_exceeds_level": tw["height_exceeds_level"],
                                   "height_equals_level": tw["height_equals_level"],
                                   "largest_level_minus_height": tw["largest_level_minus_height"]}
    theta = [D(1)]
    for _ in range(len(TOWER_OEIS) + 4):
        theta.append(li_inv(theta[-1]))
    res["smooth_tower"] = [sig(v, 8) for v in theta]
    def smooth_level(x):
        x = D(x)
        m = 0
        while x > 1:
            x = li(x)
            m += 1
        return m
    rows = []
    for m, t in enumerate(TOWER_OEIS):
        lam = smooth_level(t)
        assert lam == sum(1 for v in theta if v < t)
        rows.append([m, t, sig(theta[m], 8), lam, sig(D(t) / theta[m + 2], 4)])
        if m >= 6:
            assert lam == m + 3 and theta[m + 2] < t <= theta[m + 3]
    res["tower_table_columns"] = ["m", "discrete tower", "smooth tower", "smooth level of the discrete tower value",
                                  "discrete tower at m over smooth tower at m+2"]
    res["tower_table"] = rows
    res["smooth_level_examples"] = {str(x): smooth_level(x) for x in (2, 3, 10, 100, 10**6, 10**12, 10**18)}
    # translated lookups n -> P(n - D): direction and fixed points
    gaps = [P(m) - m for m in range(1, 200001)]
    assert all(gaps[i + 1] - gaps[i] >= 1 for i in range(1, len(gaps) - 1)) and gaps[0] == gaps[1] == 1
    tl = []
    for Dd in (1, 2, 3, 4, 5, 6, 10, 100, 1000):
        mstar = next(m for m in range(1, 200001) if gaps[m - 1] >= Dd)
        fixed = [m + Dd for m in range(1, 300) if gaps[m - 1] == Dd]
        lo, hi = e, D(10) ** 7     # upper root of n - li(n) = D
        for _ in range(200):
            mid = (lo + hi) / 2
            if mid - li(mid) > Dd:
                hi = mid
            else:
                lo = mid
        upper = (lo + hi) / 2
        row = {"D": Dd, "first_index_not_moved_down": mstar + Dd, "discrete_fixed_points": fixed,
               "smooth_repelling_fixed_point": sig(upper, 8), "slope_at_repelling": sig(upper.ln(), 5)}
        # the lower root is 1 + exp(1 - gamma - D)(1 + o(1)); it is computed only while it is
        # far above the working precision
        row["lower_root_minus_1_leading_term"] = format((1 - GAMMA - Dd).exp(), ".4e")
        if Dd <= 10:
            lo, hi = D(1) + D(10) ** -60, e
            for _ in range(200):
                mid = (lo + hi) / 2
                if mid - li(mid) > Dd:
                    lo = mid
                else:
                    hi = mid
            lower = (lo + hi) / 2
            row["smooth_attracting_fixed_point"] = sig(lower, 8)
            row["slope_at_attracting"] = sig(lower.ln(), 5)
        tl.append(row)
    res["translated_lookup"] = tl
    return res


# ------------------------------------------------------------------ 2b. drops and means
def section_drops(exe, xd):
    log_("means: constants")
    res = {}
    # A_k = sum over primes p of ln(P(i+k)/P(i)) / (p - 1): the exact mean of ln(S_k(n)/n)
    # C_k = heuristic mean of ln(L_k(y)/y) for y = U_c(S_k(n)), n uniform
    consts = {}
    npr = len(PRIMES)
    for k in (1, 2):
        A_terms, C_terms = [], []
        for i in range(1, npr - k + 1):
            p = PRIMES[i - 1]
            A_terms.append(log(PRIMES[i - 1 + k] / p) / (p - 1))
            if i >= 3:
                q = p
                below = PRIMES[i - 1 - k] if i - k >= 1 else None
                weight = (1 - 1 / below) if below else 1.0
                target = below if below else 1
                C_terms.append(-weight * q / (q - 1) ** 2 * log(q / target))
        tail = k / PRIMES[-1]   # sum over p > x of ln(p'/p)/(p-1) is about k/x
        A = fsum(A_terms) + tail
        C = fsum(C_terms) - tail
        consts[k] = (A, C)
    # at level 2 the prime 3 never divides y, and 5 = P(3) maps to P(1) = 2 with no source prime below it
    ln34 = log(3 / 4)
    res["constants"] = {"ln_3_over_4": r6(ln34), "half_ln_27_over_32": r6(0.5 * log(27 / 32)),
                        "A1": r6(consts[1][0]), "C1": r6(consts[1][1]), "A2": r6(consts[2][0]),
                        "C2": r6(consts[2][1]),
                        "predicted_mean_level1": r6(consts[1][0] + ln34 + consts[1][1]),
                        "predicted_mean_level2": r6(consts[2][0] + ln34 + consts[2][1]),
                        "tail_added": [r6(1 / PRIMES[-1]), r6(2 / PRIMES[-1])]}
    # original coordinates: exact limits
    xo = {}
    for sgn in ("+1", "-1"):
        v = xd["signs"][sgn]
        xo[sgn] = {k: v[k] for k in ("odd_x", "coprime_to_6", "mean_log_step_odd", "mean_log_level1_odd",
                                      "mean_log_step_coprime6", "mean_log_level1_coprime6",
                                      "mean_log_level2_coprime6", "mean_halvings_coprime6")}
        assert abs(v["mean_log_step_coprime6"] - ln34) < 1e-4
        assert abs(v["mean_log_level1_coprime6"] - ln34) < 1e-4
        assert abs(v["mean_log_level2_coprime6"] - ln34) < 1e-4
        assert abs(v["mean_log_level1_odd"] - 0.5 * log(27 / 32)) < 1e-4
    res["original_coordinates"] = {"X": XDENS_X, "signs": xo}
    # shifted coordinates
    dr = {}
    for k in (1, 2):
        log_("drops: level %d" % k)
        d = helper(exe, "drops", k, DROPS_N)
        dk = {}
        for sgn in ("+1", "-1"):
            v = d["signs"][sgn]
            last = v["one_step_means"][-1]
            assert last["n_max"] == DROPS_N
            assert abs(last["mean_log_shift_up"] - consts[k][0]) < 2e-3
            assert abs(last["mean_log_step"] - ln34) < 2e-3
            assert abs(last["mean_log_shift_down"] - consts[k][1]) < 3e-3
            assert abs(last["mean_log_total"] - (consts[k][0] + ln34 + consts[k][1])) < 4e-3
            n = v["both_finite"]
            v["mean_original"] = r6(v["sum_original"] / n)
            v["mean_shifted"] = r6(v["sum_shifted"] / n)
            v["share_same_time"] = r6(v["same_time"] / n)
            v["share_different_time"] = r6(1 - v["same_time"] / n)
            v["share_shifted_later"] = r6(v["shifted_later"] / n)
            v["share_shifted_earlier"] = r6(v["shifted_earlier"] / n)
            v["share_first_step_original"] = r6(v["drop_at_first_step_original"] / n)
            v["share_first_step_shifted"] = r6(v["drop_at_first_step_shifted"] / n)
            dk[sgn] = v
        assert dk["+1"]["never_drop_original"] == 0 and dk["+1"]["never_drop_shifted"] == 0
        # for 3x-1 the starts that never drop are the cycle minima, which differ between the coordinates
        cyc_min_orig = sorted(L(min(cy), k) for cy in CYCLES[-1][1:])
        cyc_min_shift = sorted(min(L(x, k) for x in cy) for cy in CYCLES[-1][1:])
        assert dk["-1"]["never_drop_original_list"] == cyc_min_orig
        assert dk["-1"]["never_drop_shifted_list"] == cyc_min_shift
        dr[str(k)] = dk
    res["shifted_coordinates"] = {"N": DROPS_N, "levels": dr}
    # independent recomputation of both first-drop times for small n
    log_("drops: independent recomputation for n <= 3000")
    chk = {}
    for k in (1, 2):
        for c in (1, -1):
            tot_o = tot_s = cnt = 0
            cyc_vals = {x for cy in CYCLES[c] for x in cy}
            for n in range(2, 3001):
                x0 = S(n, k)
                x, to, ts = x0, None, None
                on_cycle_steps = 0
                for i in range(1, 2000):
                    x = U(x, c)[0]
                    if to is None and x < x0:
                        to = i
                    if ts is None and L(x, k) < n:
                        ts = i
                    if to is not None and ts is not None:
                        break
                    if x in cyc_vals:
                        on_cycle_steps += 1
                        if on_cycle_steps > 8:
                            break
                if to is not None and ts is not None:
                    tot_o += to
                    tot_s += ts
                    cnt += 1
            chk["k=%d,c=%+d" % (k, c)] = [cnt, tot_o, tot_s]
    res["independent_small_range"] = chk
    small = {}
    for k in (1, 2):
        d = helper(exe, "drops", k, 3000)
        for sgn, c in (("+1", 1), ("-1", -1)):
            v = d["signs"][sgn]
            small["k=%d,c=%+d" % (k, c)] = [v["both_finite"], v["sum_original"], v["sum_shifted"]]
    assert small == chk
    return res


# ------------------------------------------------------------------ 2c. shift squares
def python_squares(K, X, J):
    """Independent census of the squares, by trial division."""
    hits = []
    for c in (1, -1):
        for x in range(1, X + 1, 2):
            if K == 2 and x % 3 == 0:
                continue
            y, a = x, S(x, K)
            vy = va = 0
            for j in range(1, J + 1):
                y, v1 = U(y, c)
                a, v2 = U(a, c)
                vy += v1
                va += v2
                if a >= y and S(y, K) == a:
                    hits.append((c, x, j, y, a, va - vy))
    return hits


def section_squares(exe, tmp):
    res = {}
    for K in (1, 2):
        log_("squares: level %d, x <= %d" % (K, SQUARES_X))
        d = helper(exe, "squares", K, SQUARES_X, SQUARES_J)
        for sgn, c in (("+1", 1), ("-1", -1)):
            v = d["signs"][sgn]
            decided = (v["decided_by_size"] + v["decided_by_primes_to_251"] + v["decided_after_small_primes"]
                       + v["decided_by_full_factorisation"])
            assert decided == v["pairs"]                      # every pair is decided, none skipped
            count_x = sum(1 for x in range(1, 61, 2) if K == 1 or x % 3) * (SQUARES_X // 60)
            count_x += sum(1 for x in range(1, SQUARES_X % 60 + 1, 2) if K == 1 or x % 3)
            assert v["pairs"] == count_x * SQUARES_J
            assert v["hits"] == v["terminal_hits"] + v["nonterminal_hits"]
            assert sum(n for _, n in v["nonterminal_by_halving_difference"]) == v["nonterminal_hits"]
            assert sum(sum(cl.values()) for cl in v["classes"].values()) == v["nonterminal_hits"]
            assert v["max_orbit_value_of_shift"] < 2**61
            # every listed hit is rechecked here with independent arithmetic
            listed = 0
            for name, lst in v.items():
                if not name.startswith("first_"):
                    continue
                for x, j, y, a, dd in lst:
                    ox, oa = x, S(x, K)
                    vy = va = 0
                    for _ in range(j):
                        ox, v1 = U(ox, c)
                        oa, v2 = U(oa, c)
                        vy += v1
                        va += v2
                    assert (ox, oa, va - vy) == (y, a, dd) and S(y, K) == a
                    listed += 1
            v["listed_hits_rechecked"] = listed
            cl = v["classes"]
            by_d = dict((dd, n) for dd, n in v["nonterminal_by_halving_difference"])
            v["note_summary"] = {
                "d_negative": sum(n for dd, n in by_d.items() if dd < 0),
                "d_zero": by_d.get(0, 0), "d_1": by_d.get(1, 0), "d_2": by_d.get(2, 0),
                "d_3_or_more": sum(n for dd, n in by_d.items() if dd >= 3),
                "parallel": sum(cl["parallel"].values()),
                "balanced_not_parallel": sum(cl["balanced_not_parallel"].values()),
                "prime_x_d_negative": cl["d_negative"]["x_prime_y_prime"] + cl["d_negative"]["x_prime_y_composite"],
                "d_negative_with_y_prime": cl["d_negative"]["x_prime_y_prime"]
                + cl["d_negative"]["x_composite_y_prime"],
                "decided_by_small_primes_total": v["decided_by_primes_to_251"] + v["decided_after_small_primes"]}
            assert v["note_summary"]["parallel"] + v["note_summary"]["balanced_not_parallel"] == by_d.get(0, 0)
            v["prime_x_summary"] = {
                "balanced_or_parallel_with_y_prime": cl["parallel"]["x_prime_y_prime"]
                + cl["balanced_not_parallel"]["x_prime_y_prime"],
                "balanced_or_parallel_with_y_composite": cl["parallel"]["x_prime_y_composite"]
                + cl["balanced_not_parallel"]["x_prime_y_composite"],
                "d_positive": sum(cl[kk]["x_prime_y_prime"] + cl[kk]["x_prime_y_composite"]
                                  for kk in ("d_1", "d_2", "d_3_or_more"))}
        res[str(K)] = d
    # statements of the note that hold in all four cases
    cases = [res[K]["signs"][sgn] for K in ("1", "2") for sgn in ("+1", "-1")]
    for v in cases:
        assert v["prime_x_summary"]["balanced_or_parallel_with_y_composite"] == 0
        assert v["prime_x_summary"]["d_positive"] == 0
    for sgn in ("+1", "-1"):
        assert res["1"]["signs"][sgn]["note_summary"]["d_negative_with_y_prime"] == 0
    assert all(res[K]["signs"]["+1"]["terminal_hits_with_shift_off_cycle"] == 0 for K in ("1", "2"))
    res["note_totals"] = {
        "prime_x_balanced_y_prime_all_cases": sum(v["prime_x_summary"]["balanced_or_parallel_with_y_prime"]
                                                  for v in cases),
        "level1_d_negative_both_signs": sum(res["1"]["signs"][sgn]["note_summary"]["d_negative"]
                                            for sgn in ("+1", "-1")),
        "listed_hits_rechecked": sum(v["listed_hits_rechecked"] for v in cases),
        "largest_orbit_value": max(max(v["max_orbit_value_of_shift"], v["max_orbit_value_of_x"]) for v in cases)}
    # independent census on a small range, compared hit by hit with the helper's dump
    log_("squares: independent census for x <= 4001")
    ind = {}
    for K in (1, 2):
        dump = os.path.join(tmp, "dump_%d.txt" % K)
        helper(exe, "squares", K, 4001, SQUARES_J, dump)
        with open(dump) as fh:
            rows = [tuple(int(t) for t in line.split()) for line in fh]
        mine = python_squares(K, 4001, SQUARES_J)
        assert sorted(rows) == sorted(mine)
        ind[str(K)] = {"x_up_to": 4001, "hits_both_signs": len(mine)}
    res["independent_census"] = ind
    # growth of the level-1 census with the bound
    growth = []
    for X in (10**4, 10**5, 10**6):
        d = helper(exe, "squares", 1, X, SQUARES_J)
        growth.append({"X": X, "+1": [d["signs"]["+1"]["terminal_hits"], d["signs"]["+1"]["nonterminal_hits"]],
                       "-1": [d["signs"]["-1"]["terminal_hits"], d["signs"]["-1"]["nonterminal_hits"]]})
    growth.append({"X": SQUARES_X,
                   "+1": [res["1"]["signs"]["+1"]["terminal_hits"], res["1"]["signs"]["+1"]["nonterminal_hits"]],
                   "-1": [res["1"]["signs"]["-1"]["terminal_hits"], res["1"]["signs"]["-1"]["nonterminal_hits"]]})
    res["growth_level1"] = growth
    res["growth_level1_nonterminal_ratio_per_decade"] = {
        sgn: [float("%.2f" % (growth[i + 1][sgn][1] / growth[i][sgn][1])) for i in range(3)]
        for sgn in ("+1", "-1")}
    # the size relation behind the classes, on the listed hits of level 1, c = +1
    v = res["1"]["signs"]["+1"]
    rel = []
    for name in ("first_parallel", "first_balanced_not_parallel", "first_d_negative", "first_d_1", "first_d_2",
                 "first_d_3_or_more"):
        worst = 0.0
        for x, j, y, a, dd in v[name]:
            lhs = log(a / y)
            rhs = log(S(x, 1) / x) - dd * log(2)
            worst = max(worst, abs(lhs - rhs))
        rel.append([name, r6(worst)])
    res["size_relation_largest_log_error_listed"] = rel
    return res


def main():
    tmp, exe = build_helper()
    try:
        st = helper(exe, "selftest")
        assert st["miller_rabin_mismatches"] == 0 and st["pseudoprimes_accepted"] == 0
        assert st["factor_failures"] == 0 and st["neighbour_prime_failures"] == 0
        OUT["selftest"] = st
        OUT["structure"] = section_structure(exe)
        OUT["tables"] = section_tables()
        OUT["patterns"], xd = section_patterns(exe)
        OUT["reflect"] = section_reflect()
        OUT["smooth"] = section_smooth(exe)
        OUT["drops"] = section_drops(exe, xd)
        OUT["squares"] = section_squares(exe, tmp)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    json.dump(OUT, sys.stdout, indent=1, sort_keys=True)
    sys.stdout.write("\n")
    log_("done")


if __name__ == "__main__":
    main()
