#!/usr/bin/env python3
"""Exact checks and entropy curves for research/Collapse-and-prime-modes.md.

The shortened Collatz map T is n/2 on even n and (3n+1)/2 on odd n. The note reads
one step as "branch, then keep the branch divisible by 2", and reads the parity
word as a record kept by the dynamics. This program checks the exact identities
and computes the tables quoted there.

  A  selection rule: one integral branch among 2^k (scalar) or 4^k (colored)
  B  coherence lifetime v_2(a-b) and the pinching formula for the channel
  C  entanglement between the number and its parity record        [numpy]
  D  survival law of the first drop
  E  what each place sees: 2, 3, spectator primes                 [numpy for spectra]
  F  does the multiplicative shape predict the first drop?        [numpy]
  G  three clocks and the falling phase                           [numpy]

Sections A, B, D and the exact parts of E use only the standard library.

    python3 experiments/collapse_prime_modes.py > reproduced.json
    python3 experiments/collapse_prime_modes.py --deep      # larger sizes, several GB of memory
    python3 experiments/collapse_prime_modes.py --stdlib    # exact standard-library parts only

Recorded output: experiments/collapse_prime_modes_results.json (default sizes) and
experiments/collapse_prime_modes_deep_results.json (--deep).
Entropies are in bits. Eigenvalue computations use floating point and are rounded
to six decimals. All counts are exact integers.
"""
import json
import math
import random
import sys
import time
from fractions import Fraction
from itertools import product

SEED = 20261218
UNITS = ((1, 0), (0, 1), (-1, -1))          # 1, omega, omega^2 in the basis 1, omega


def T(n):
    return n >> 1 if n % 2 == 0 else (3 * n + 1) >> 1


def v2(n):
    n = abs(n)
    return (n & -n).bit_length() - 1


def TE(a, b):
    """Colored map F on a + b*omega."""
    if a % 2 == 0 and b % 2 == 0:
        return a // 2, b // 2
    u, v = {(1, 0): (1, 0), (0, 1): (0, 1), (1, 1): (-1, -1)}[a % 2, b % 2]
    return (3 * a + u) // 2, (3 * b + v) // 2


def parity_word(n, k):
    w = []
    for _ in range(k):
        w.append(n % 2)
        n = T(n)
    return tuple(w), n


def carry_weights(w):
    pos = [j for j, b in enumerate(w) if b]
    s = len(pos)
    return [3 ** (s - 1 - i) * 2 ** j for i, j in enumerate(pos)]


def common_prefix(u, w):
    c = 0
    for x, y in zip(u, w):
        if x != y:
            break
        c += 1
    return c


def factor(n):
    out, p = [], 2
    while p * p <= n:
        while n % p == 0:
            out.append(p)
            n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out


# --------------------------------------------------------------------------- A
def section_selection():
    res = {}
    # A1  C = mu_2^* (1 + S mu_3): of n and 3n+1 exactly one is even, and its half is T(n)
    for n in range(1, 200001):
        even = [x for x in (n, 3 * n + 1) if x % 2 == 0]
        assert len(even) == 1 and even[0] // 2 == T(n)
    res["one_step_checked_up_to"] = 200000

    # A2  C^k = mu_{2^k}^* (1 + S^{2^{k-1}} mu_3) ... (1 + S mu_3)
    checks = wrong = 0
    for k in range(0, 11):
        words = list(product((0, 1), repeat=k))
        for n in range(1, 400):
            true_word, end = parity_word(n, k)
            good = 0
            for w in words:
                x = n
                for j, b in enumerate(w):
                    if b:
                        x = 3 * x + 2 ** j
                # the same numerator from the carry weights of the manuscript
                assert x == 3 ** sum(w) * n + sum(carry_weights(w))
                if x % 2 ** k == 0:
                    good += 1
                    assert w == true_word and x // 2 ** k == end
                else:
                    # a virtual branch is divisible by 2 exactly as long as it agreed with the true word
                    assert v2(x) == common_prefix(w, true_word)
                    wrong += 1
            assert good == 1
            checks += 1
    res["scalar_product_formula"] = {"k_max": 10, "n_max": 399, "cases": checks,
                                     "virtual_branches_with_v2_equal_common_prefix": wrong}

    # A3  colored: F^k = mu_{2^k}^* sum_w C_w(S) mu_{3^s}; 4^k branches, one divisible by 2^k
    cases = branches = 0
    for k in range(0, 6):
        for a in range(-9, 10):
            for b in range(-9, 10):
                p, labels = (a, b), []
                for _ in range(k):
                    labels.append((p[0] % 2, p[1] % 2))
                    p = TE(*p)
                good = 0
                for w in product((0, 1), repeat=k):
                    h = carry_weights(w)
                    s = len(h)
                    pos = [j for j, bit in enumerate(w) if bit]
                    for colors in product(range(3), repeat=s):
                        x = 3 ** s * a + sum(hi * UNITS[c][0] for hi, c in zip(h, colors))
                        y = 3 ** s * b + sum(hi * UNITS[c][1] for hi, c in zip(h, colors))
                        branches += 1
                        lab = [(0, 0)] * k
                        for j, c in zip(pos, colors):
                            lab[j] = (UNITS[c][0] % 2, UNITS[c][1] % 2)
                        if x % 2 ** k == 0 and y % 2 ** k == 0:
                            good += 1
                            assert (x // 2 ** k, y // 2 ** k) == p and lab == labels
                        else:
                            val = min(v2(t) if t else 10 ** 9 for t in (x, y))
                            assert val == common_prefix(lab, labels)
                assert good == 1
                cases += 1
    res["colored_product_formula"] = {"k_max": 5, "box": "[-9,9]^2", "cases": cases,
                                      "branches_enumerated": branches}

    # A4  the diagonal of C_F^k: fixed points of F^k are the zero point and the integral candidates
    trace = []
    for k in range(1, 7):
        found = {(0, 0)}
        for w in product((0, 1), repeat=k):
            h = carry_weights(w)
            s = len(h)
            if s == 0:
                continue
            D = 2 ** k - 3 ** s
            for colors in product(range(3), repeat=s):
                x = sum(hi * UNITS[c][0] for hi, c in zip(h, colors))
                y = sum(hi * UNITS[c][1] for hi, c in zip(h, colors))
                if x % D == 0 and y % D == 0:
                    z = (x // D, y // D)
                    assert z != (0, 0) and z not in found      # one point per integral coloring
                    p = z
                    for _ in range(k):
                        p = TE(*p)
                    assert p == z
                    found.add(z)
        assert max(max(abs(a), abs(b)) for a, b in found) <= 25
        direct = 0
        for a in range(-25, 26):
            for b in range(-25, 26):
                p = (a, b)
                for _ in range(k):
                    p = TE(*p)
                direct += p == (a, b)
        assert direct == len(found)
        trace.append({"k": k, "fixed_points_of_F^k": direct})
    res["colored_trace"] = trace

    # A5  the worked example used in the figure: n = 7, k = 3
    n, k = 7, 3
    true_word, end = parity_word(n, k)
    rows = []
    for w in product((0, 1), repeat=k):
        x = 3 ** sum(w) * n + sum(carry_weights(w))
        rows.append({"word": "".join(map(str, w)), "numerator": x, "v2": v2(x),
                     "factors": factor(x), "selected": x % 2 ** k == 0})
    res["example"] = {"n": n, "k": k, "true_word": "".join(map(str, true_word)),
                      "T^k(n)": end, "branches": rows}
    return res


# --------------------------------------------------------------------------- B
def first_disagreement(a, b, cap=4000):
    for k in range(cap):
        if (a - b) % 2:
            return k
        a, b = T(a), T(b)
    raise AssertionError("no disagreement")


def section_decoherence():
    res = {}
    rng = random.Random(SEED)
    pairs = 0
    for a in range(1, 600):
        for b in range(a + 1, 600):
            assert first_disagreement(a, b) == v2(b - a)
            pairs += 1
    for _ in range(20000):
        a, b = rng.randrange(1, 10 ** 30), rng.randrange(1, 10 ** 30)
        if a != b:
            assert first_disagreement(a, b) == v2(a - b)
            pairs += 1
    res["scalar_lifetime_equals_v2_pairs"] = pairs

    merged = 0
    for a in range(1, 400):
        for b in range(a + 1, 400):
            x, y = a, b
            for k in range(1, 301):
                x, y = T(x), T(y)
                if x == y:
                    assert v2(b - a) < k      # the record separates them before they meet
                    merged += 1
                    break
    res["merging_pairs_with_lifetime_below_merge_time"] = merged

    colored = 0
    for _ in range(20000):
        z = (rng.randrange(-10 ** 12, 10 ** 12), rng.randrange(-10 ** 12, 10 ** 12))
        y = (rng.randrange(-10 ** 12, 10 ** 12), rng.randrange(-10 ** 12, 10 ** 12))
        if z == y:
            continue
        d = min(v2(t) if t else 10 ** 9 for t in (z[0] - y[0], z[1] - y[1]))
        p, q, k = z, y, 0
        while (p[0] - q[0]) % 2 == 0 and (p[1] - q[1]) % 2 == 0:
            p, q, k = TE(*p), TE(*q), k + 1
        assert k == d
        colored += 1
    res["colored_lifetime_equals_v2_pairs"] = colored

    # explicit channel: rho -> K0 rho K0* + K1 rho K1*, started from the uniform superposition on 1..64
    N = 64
    rho = {(a, b): 1 for a in range(1, N + 1) for b in range(1, N + 1)}
    purity = []
    for k in range(0, 9):
        expect = {}
        for a in range(1, N + 1):
            for b in range(1, N + 1):
                if (a - b) % 2 ** k == 0:
                    key = (parity_word(a, k)[1], parity_word(b, k)[1])
                    expect[key] = expect.get(key, 0) + 1
        assert rho == expect
        assert sum(v for (a, b), v in rho.items() if a == b) == N
        purity.append(str(Fraction(sum(v * v for v in rho.values()), N * N)))
        new = {}
        for (a, b), v in rho.items():
            if (a - b) % 2 == 0:               # same Kraus operator on both sides
                key = (T(a), T(b))
                new[key] = new.get(key, 0) + v
        rho = new
    res["channel_on_uniform_64"] = {"steps_checked": 8, "purity_by_step": purity}
    return res


# --------------------------------------------------------------------------- C
def shannon(np, p):
    p = p[p > 1e-13]
    return float(-(p * np.log2(p)).sum())


def entanglement_curve(np, q, L, kmax):
    """S_k for the uniform superposition on 1..2^L under the (qx+1)/2 map with parity record."""
    N = 1 << L
    x = list(range(1, N + 1))
    rec = [0] * N
    out, distinct = [], []
    for k in range(kmax + 1):
        index = {}
        cols = [index.setdefault(v, len(index)) for v in x]
        M = len(index)
        if k >= L:                              # one record per start: the state is diagonal
            S = shannon(np, np.bincount(np.array(cols), minlength=M) / N)
        else:
            R = 1 << k
            A = np.zeros((R, M), dtype=np.float32)
            A[rec, cols] = 1.0
            G = A @ A.T if R <= M else A.T @ A
            S = shannon(np, np.linalg.eigvalsh(G.astype(np.float64) / N))
        out.append(S)
        distinct.append(M)
        if k < L:
            rec = [r | ((v & 1) << k) for r, v in zip(rec, x)]
        x = [(q * v + 1) >> 1 if v & 1 else v >> 1 for v in x]
    return out, distinct


def limit_entropy(np, q, k):
    """Entropy of the L -> infinity record state: G = q^-|s-s'| [a = a' mod q^min(s,s')] / 2^k."""
    R = 1 << k
    a, s = [], []
    for r in range(1, R + 1):
        x, c = r, 0
        for _ in range(k):
            if x & 1:
                c += 1
                x = (q * x + 1) >> 1
            else:
                x >>= 1
        a.append(x)
        s.append(c)
    order = sorted(range(R), key=lambda i: s[i])
    a = [a[i] for i in order]
    s = np.array([s[i] for i in order])
    G = np.zeros((R, R))
    idx = {j: np.nonzero(s == j)[0] for j in range(k + 1)}
    for j in range(k + 1):
        resid = np.array([v % q ** j for v in a], dtype=np.int64)
        I = idx[j]
        for j2 in range(j, k + 1):
            J = idx[j2]
            block = (resid[I][:, None] == resid[J][None, :]) * float(q) ** (j - j2)
            G[np.ix_(I, J)] = block
            if j2 > j:
                G[np.ix_(J, I)] = block.T
    ev = np.linalg.eigvalsh(G / R)
    return shannon(np, ev), int((ev > 1e-14).sum())


def digit_chain(np, kmax):
    """Exact law Q_k of (s, a mod 3^s): start (0,0); even (s,r)->(s,r/2); odd (s,r)->(s+1,(3r+1)/2)."""
    def half_mod(x, M):
        return np.where(x & 1 == 0, x >> 1, (x + M) >> 1)

    levels = {0: (np.array([0], dtype=np.int64), np.array([1], dtype=np.int64))}
    rows = []
    for k in range(1, kmax + 1):
        new = {}
        for s, (r, c) in levels.items():
            new.setdefault(s, []).append((half_mod(r, 3 ** s) if s else r, c))
            new.setdefault(s + 1, []).append((half_mod(3 * r + 1, 3 ** (s + 1)), c))
        levels, H, Hs, states = {}, 0.0, 0.0, 0
        total = float(2 ** k)
        for lev, parts in new.items():
            r = np.concatenate([p[0] for p in parts])
            c = np.concatenate([p[1] for p in parts])
            o = np.argsort(r, kind="stable")
            r, c = r[o], c[o]
            start = np.nonzero(np.concatenate(([True], r[1:] != r[:-1])))[0]
            r, c = r[start], np.add.reduceat(c, start)
            levels[lev] = (r, c)
            p = c / total
            H -= float((p * np.log2(p)).sum())
            ps = float(c.sum()) / total
            Hs -= ps * math.log2(ps)
            states += len(r)
        rows.append({"k": k, "classes": states, "H": round(H, 6), "H_s": round(Hs, 6),
                     "H_given_s": round(H - Hs, 6)})
    return rows


def section_entanglement(np, deep):
    res = {}
    curves = {}
    for L in (8, 10, 12) + ((14,) if deep else ()):
        S, distinct = entanglement_curve(np, 3, L, 13 * L)
        peak = max(range(len(S)), key=lambda i: S[i])
        curves[str(L)] = {
            "S": [round(v, 6) for v in S],
            "peak_k": peak,
            "S_at_L": round(S[L], 6),
            "S_at_L_over_L": round(S[L] / L, 6),
            "nondecreasing_up_to_L": all(S[i + 1] >= S[i] - 1e-9 for i in range(L)),
            "nonincreasing_after_L": all(S[i + 1] <= S[i] + 1e-9 for i in range(L, len(S) - 1)),
            "final_S": round(S[-1], 6),
            "final_distinct_values": distinct[-1],
        }
    res["finite_L_q3"] = curves

    control = {}
    for q in (3, 5, 7):
        S, distinct = entanglement_curve(np, q, 12, 156)
        control[str(q)] = {
            "S": [round(v, 6) for v in S],
            "peak_k": max(range(len(S)), key=lambda i: S[i]),
            "S_at_156": round(S[156], 6),
            "distinct_at_156": distinct[156],
            "place_q_rate": round(0.5 * math.log2(q), 6),
            "archimedean_rate": round(0.5 * math.log2(q) - 1, 6),
        }
    res["control_L12"] = control

    limit = {}
    for q, kmax in ((3, 12 if deep else 11), (5, 10), (7, 10)):
        rows = []
        for k in range(1, kmax + 1):
            S, rank = limit_entropy(np, q, k)
            rows.append({"k": k, "S": round(S, 6), "rank": rank})
        limit[str(q)] = rows
    res["limit_L_infinity"] = limit

    chain = digit_chain(np, 29 if deep else 26)
    res["digit_chain_q3"] = chain
    by_k = {r["k"]: r for r in chain}
    sandwich = []
    for r in limit["3"]:
        k = r["k"]
        lo, hi = by_k[k]["H_given_s"], by_k[k]["H"]
        assert lo - 1e-6 <= r["S"] <= hi + 1e-6
        assert r["rank"] == by_k[k]["classes"]
        sandwich.append({"k": k, "lower": lo, "S_limit": r["S"], "upper": hi})
    res["sandwich"] = sandwich
    res["half_log2_3"] = round(0.5 * math.log2(3), 6)
    return res


# --------------------------------------------------------------------------- D
def section_survival(deep):
    K = 3000 if deep else 1000
    theta = math.log(2) / math.log(3)
    eta = 1 + theta * math.log2(theta) + (1 - theta) * math.log2(1 - theta)
    counts = [1]                 # a_k = #{words of length k with 3^{s_j} > 2^j for 1 <= j <= k}
    state, pow3, two = {0: 1}, [1], 1
    for k in range(1, K + 1):
        two *= 2
        new = {}
        for s, c in state.items():
            for t in (s, s + 1):
                while len(pow3) <= t:
                    pow3.append(pow3[-1] * 3)
                if pow3[t] > two:
                    new[t] = new.get(t, 0) + c
        state = new
        counts.append(sum(state.values()))
    mean = sum(Fraction(c, 2 ** k) for k, c in enumerate(counts))

    # sandwich  b_k / k <= a_k <= b_k <= 2^{k H(theta)},  b_k = #{words with 3^s > 2^k}
    row, checked, s0 = [1], 0, 0
    for k in range(1, K + 1):
        row = [1] + [row[i - 1] + row[i] for i in range(1, k)] + [1]
        while 3 ** s0 <= 2 ** k:
            s0 += 1                              # least s with 3^s > 2^k
        if k <= 400 or k % 100 == 0:
            b = sum(row[s0:])
            assert b <= k * counts[k] and counts[k] <= b
            assert math.log2(b) <= k * (1 - eta) + 1e-9
            checked += 1

    def lg(k):
        return math.log2(counts[k]) - k

    allowed = [k for k in range(1, 41) if any(2 ** (k - 1) <= 3 ** s < 2 ** k for s in range(0, 41))]
    hazard = [1 - Fraction(counts[k], 2 * counts[k - 1]) for k in range(1, 41)]
    assert [k for k in range(1, 41) if hazard[k - 1] > 0] == allowed

    res = {
        "a_k_for_k_0_to_30": counts[:31],
        "mean_of_limiting_law": round(float(mean), 12),
        "K": K,
        "theta": round(theta, 12),
        "eta": round(eta, 12),
        "rate_minus_log2P_over_k": {str(k): round(-lg(k) / k, 6) for k in (100, 500, 1000, 2000, 3000) if k <= K},
        "local_rate_over_100_steps": {str(k): round(-(lg(k + 100) - lg(k)) / 100, 6)
                                      for k in (100, 500, 900, 1900, 2900) if k + 100 <= K},
        "sandwich_checked_at_k_values": checked,
        "allowed_drop_times_up_to_40": allowed,
        "hazard_k_1_to_14": [str(h) for h in hazard[:14]],
    }

    # actual first drops below 2^20 against the word prediction
    X = 1 << 20
    p3, p2 = [3 ** i for i in range(400)], [2 ** i for i in range(400)]
    hist, total, worst = {}, 0, 0
    for n in range(2, X + 1):
        x, k, s = n, 0, 0
        coefficient_time = None
        while True:
            if x & 1:
                x = (3 * x + 1) >> 1
                s += 1
            else:
                x >>= 1
            k += 1
            if coefficient_time is None and p3[s] < p2[k]:
                coefficient_time = k
            if x < n:
                break
        assert coefficient_time == k           # first drop = first coefficient contraction in this range
        hist[k] = hist.get(k, 0) + 1
        total += k
        worst = max(worst, k)
    res["first_drops_2_to_2^20"] = {
        "mean": round(total / (X - 1), 6),
        "max": worst,
        "equal_to_coefficient_stopping_time": True,
        "frequency_vs_density": {str(k): [round(hist.get(k, 0) / (X - 1), 6),
                                          round(float(Fraction(2 * counts[k - 1] - counts[k], 2 ** k)), 6)]
                                 for k in (1, 2, 4, 5, 7, 8, 10, 12, 13)},
    }
    return res


# --------------------------------------------------------------------------- E
def mat_mul(A, B):
    n = len(A)
    cols = list(zip(*B))
    return [[sum(a * b for a, b in zip(row, col) if a and b) for col in cols] for row in A]


def mat_pow(A, e):
    n = len(A)
    R = [[int(i == j) for j in range(n)] for i in range(n)]
    while e:
        if e & 1:
            R = mat_mul(R, A)
        A = mat_mul(A, A)
        e >>= 1
    return R


def section_places(np):
    res = {}
    # place 3: exact block identity (2P)^D - I has identical rows, D = 2*3^(m-1)
    block = []
    for m in (1, 2, 3, 4):
        M, D = 3 ** m, 2 * 3 ** (m - 1)
        h = (M + 1) // 2
        A = [[0] * M for _ in range(M)]
        for x in range(M):
            A[x][(h * x) % M] += 1
            A[x][(h * (3 * x + 1)) % M] += 1
        AD = mat_pow(A, D)
        for x in range(M):
            for y in range(M):
                assert AD[x][y] - int(x == y) == AD[0][y] - int(y == 0)
        block.append({"m": m, "D": D})
    res["place3_block_identity_exact"] = block

    # place 2: for fixed n mod 2^m the m unseen binary digits make T^m(n) mod 2^m uniform
    for m in range(1, 9):
        for x in range(1 << m):
            seen = {parity_word(x + (j << m) + (1 << (2 * m)), m)[1] % (1 << m) for j in range(1 << m)}
            assert len(seen) == 1 << m
    res["place2_uniform_after_m_steps_checked_m"] = 8

    # spectators stay thermal: inside each parity class exactly one n in a period has q^j | T^k(n)
    spect = 0
    for q in (5, 7, 11):
        for j in (1, 2):
            for k in range(0, 7):
                hits = {}
                for n in range(1, 2 ** k * q ** j + 1):
                    w, end = parity_word(n, k)
                    if end % q ** j == 0:
                        hits[w] = hits.get(w, 0) + 1
                assert len(hits) == 2 ** k and set(hits.values()) == {1}
                spect += 1
    res["spectator_occupation_exact_cases"] = spect
    for k in range(0, 9):
        assert [n for n in range(1, 3 * 2 ** k + 1) if parity_word(n, k)[1] % 3 == 0] == [3 * 2 ** k]
    res["mode3_occupied_only_on_all_even_history_checked_k"] = 8

    if np is None:
        return res
    spectrum = []
    for m in (1, 2, 3, 4):
        M = 3 ** m
        h = (M + 1) // 2
        P = np.zeros((M, M))
        for x in range(M):
            P[x, (h * x) % M] += 0.5
            P[x, (h * (3 * x + 1)) % M] += 0.5
        ev = np.linalg.eigvals(P)
        predicted = [1.0 + 0j] + [0.5 * complex(math.cos(2 * math.pi * j / D), math.sin(2 * math.pi * j / D))
                                  for D in (2 * 3 ** (t - 1) for t in range(1, m + 1)) for j in range(D)]
        left = list(ev)
        err = 0.0
        for z in predicted:                      # greedy matching of the two multisets
            i = min(range(len(left)), key=lambda i: abs(left[i] - z))
            err = max(err, abs(left[i] - z))
            left.pop(i)
        # eigenvalues of this non-normal matrix are ill conditioned, so the tolerance is loose
        assert err < 1e-3 and not left
        spectrum.append({"m": m, "eigenvalues": M, "eigenvalue_one": 1, "modulus_half": M - 1})
    res["place3_spectrum_is_half_times_roots_of_unity"] = spectrum

    second = {}
    for q in (5, 7, 11, 13, 17, 19, 23, 25, 29, 31, 35, 37, 41, 43, 47, 49, 101, 257):
        h = pow(2, -1, q)
        P = np.zeros((q, q))
        for x in range(q):
            P[x, (h * x) % q] += 0.5
            P[x, (h * (3 * x + 1)) % q] += 0.5
        mod = np.sort(np.abs(np.linalg.eigvals(P)))[::-1]
        assert abs(mod[0] - 1) < 1e-9 and mod[1] < 1 - 1e-6
        second[str(q)] = round(float(mod[1]), 6)
    res["spectator_second_eigenvalue_modulus"] = second
    res["cos_pi_over_5"] = round(math.cos(math.pi / 5), 6)
    return res


# --------------------------------------------------------------------------- F
def section_shape(np, deep):
    bits = 21 if deep else 20
    X = 1 << bits
    spf = list(range(X + 1))
    for p in range(2, int(X ** 0.5) + 1):
        if spf[p] == p:
            for m in range(p * p, X + 1, p):
                if spf[m] == m:
                    spf[m] = p
    pidx, c = [0] * (X + 1), 0
    for n in range(2, X + 1):
        if spf[n] == n:
            c += 1
            pidx[n] = c
    Om, om, g, ht = [0] * (X + 1), [0] * (X + 1), [0] * (X + 1), [0] * (X + 1)
    for n in range(2, X + 1):
        p = spf[n]
        m = n // p
        Om[n] = Om[m] + 1
        om[n] = om[m] + (spf[m] != p)
        j = pidx[p]
        g[n] = g[m] + 1 + g[j]                   # Matula edge count: g(P(j)) = 1 + g(j)
        ht[n] = max(ht[m], 1 + ht[j])            # height of the Matula tree
    Om, om, g, ht = (np.array(a) for a in (Om, om, g, ht))

    n0 = np.arange(3, X, 2, dtype=np.int64)
    x = n0.copy()
    sig = np.zeros(len(n0), dtype=np.int64)
    alive = np.ones(len(n0), dtype=bool)
    k = 0
    while alive.any():
        k += 1
        xa = x[alive]
        xa = np.where(xa & 1 == 1, (3 * xa + 1) >> 1, xa >> 1)
        x[alive] = xa
        dropped = alive.copy()
        dropped[alive] = xa < n0[alive]
        sig[dropped] = k
        alive &= ~dropped

    def mutual(a, b):
        ua, ia = np.unique(a, return_inverse=True)
        ub, ib = np.unique(b, return_inverse=True)
        J = np.zeros((len(ua), len(ub)))
        np.add.at(J, (ia, ib), 1)
        P = J / J.sum()
        outer = P.sum(1)[:, None] * P.sum(0)[None, :]
        nz = P > 0
        return float((P[nz] * np.log2(P[nz] / outer[nz])).sum())

    sb = np.minimum(sig, 13)
    rng = np.random.default_rng(SEED)
    feats = [
        ("Omega(n), number of prime factors", np.minimum(Om[n0], 8)),
        ("omega(n), number of distinct primes", om[n0]),
        ("g(n), edges of the Matula tree", np.minimum(g[n0], 30)),
        ("height of the Matula tree", ht[n0]),
        ("n mod 3", n0 % 3),
        ("n mod 5", n0 % 5),
        ("n mod 35", n0 % 35),
        ("n mod 4", n0 % 4),
        ("n mod 8", n0 % 8),
        ("n mod 64", n0 % 64),
    ]
    rows = []
    for name, f in feats:
        null = [mutual(sb, rng.permutation(f)) for _ in range(20)]
        rows.append({"feature": name, "mutual_information": round(mutual(sb, f), 6),
                     "shuffled_mean": round(float(np.mean(null)), 6),
                     "shuffled_sd": round(float(np.std(null)), 6)})
    return {"odd_n_range": f"[3, 2^{bits})", "count": int(len(n0)),
            "mean_first_drop": round(float(sig.mean()), 6), "max_first_drop": int(sig.max()),
            "entropy_of_binned_first_drop": round(mutual(sb, sb), 6), "features": rows}


# --------------------------------------------------------------------------- G
def section_clocks(np):
    res = {}
    for L in (12, 16, 20):
        N = 1 << L
        n0 = np.arange(1, N + 1, dtype=np.int64)
        x, s = n0.copy(), np.zeros(N, dtype=np.int64)
        drop = np.zeros(N, dtype=np.int64)
        total = np.zeros(N, dtype=np.int64)
        done = x == 1
        peak, k, rows = int(x.max()), 0, []
        while True:
            if k >= L and (k <= L + 20 or (k - L) % 10 == 0):
                cx = np.unique(x, return_counts=True)[1]
                cj = np.unique(x * 1024 + s, return_counts=True)[1]
                cs = np.unique(s, return_counts=True)[1]
                Hx, Hj, Hs = (shannon(np, c / N) for c in (cx, cj, cs))
                rows.append({"k": k, "H": round(Hx, 6), "H_given_s": round(Hj - Hs, 6), "distinct": int(len(cx))})
            if done.all() and (drop[1:] > 0).all():
                break
            s += x & 1
            x = np.where(x & 1 == 1, (3 * x + 1) >> 1, x >> 1)
            k += 1
            if k == 1:                           # one step on a uniform box loses about 1/3 bit
                first_loss = L - shannon(np, np.unique(x, return_counts=True)[1] / N)
            peak = max(peak, int(x.max()))
            newdrop = (drop == 0) & (x < n0)
            drop[newdrop] = k
            new1 = (~done) & (x == 1)
            total[new1] = k
            done |= new1
        cx = np.unique(x, return_counts=True)[1]
        res[str(L)] = {
            "mean_first_drop_n_ge_2": round(float(drop[1:].mean()), 6),
            "max_first_drop": int(drop.max()),
            "mean_steps_to_reach_1": round(float(total.mean()), 6),
            "mean_steps_over_L": round(float(total.mean()) / L, 6),
            "sd_steps_to_reach_1": round(float(total.std()), 6),
            "max_steps_to_reach_1": int(total.max()),
            "largest_value_visited": peak,
            "entropy_lost_in_first_step": round(first_loss, 6),
            "entropy_after_L": rows,
            "final_step": k,
            "final_entropy": round(shannon(np, cx / N), 6),
            "final_distinct_values": int(len(cx)),
        }
    mu = 1 - 0.5 * math.log2(3)                  # mean loss of log2 size per step
    var = 0.25 * math.log2(3) ** 2               # variance of one step of log2 size
    res["archimedean_rate"] = round(mu, 6)
    res["steps_per_bit"] = round(1 / mu, 6)
    res["random_walk_sd_of_arrival_per_sqrt_L"] = round(math.sqrt(var / mu ** 3), 6)
    return res


def main():
    deep = "--deep" in sys.argv
    stdlib_only = "--stdlib" in sys.argv
    np = None
    if not stdlib_only:
        try:
            import numpy as np
        except ImportError:
            print("numpy not found: running the standard-library sections only", file=sys.stderr)
    out = {"deep": deep, "numpy": np is not None}
    plan = [("A_selection", section_selection), ("B_decoherence", section_decoherence),
            ("D_survival", lambda: section_survival(deep)), ("E_places", lambda: section_places(np))]
    if np is not None:
        plan += [("C_entanglement", lambda: section_entanglement(np, deep)),
                 ("F_shape", lambda: section_shape(np, deep)), ("G_clocks", lambda: section_clocks(np))]
    for name, fn in plan:
        t = time.time()
        out[name] = fn()
        print(f"{name}: {time.time() - t:.1f}s", file=sys.stderr)
    print(json.dumps(dict(sorted(out.items())), indent=1))


if __name__ == "__main__":
    main()
