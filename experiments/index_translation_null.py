"""Null model for prime-index returns under index translation.  Python 3, standard library only.

Driver and analytic companion of index_translation_null.cpp.  See
research/Index-translation-null.md.

    python3 experiments/index_translation_null.py            # full run, about 7 minutes, 2.6 GB
    python3 experiments/index_translation_null.py --quick    # reduced cutoffs, regression only
    python3 experiments/index_translation_null.py --reuse DIR  # reassemble from saved mode outputs
    python3 experiments/index_translation_null.py --squares  # side scan for commuting squares

The full run rewrites experiments/index_translation_null_results.json.  The quick run
checks the pilot lists and the exact identities and writes nothing.
"""
import json
import math
import os
import shutil
import subprocess
import sys
import tempfile
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
CPP = os.path.join(HERE, "index_translation_null.cpp")
OUT = os.path.join(HERE, "index_translation_null_results.json")
COMMIT = "0ad3f3b"
LN2, LN3 = math.log(2.0), math.log(3.0)

PILOT_PLUS = [2, 4, 5, 10, 14, 19, 20, 23, 46, 61, 94, 227, 235, 466, 788, 940, 974, 5630, 6436,
              17452, 19996, 19997, 308951, 308975, 308978, 627625, 627626, 1323577, 3602674,
              3602675, 3602887, 6710168, 8401010]
PILOT_MINUS = [2, 22, 23, 35, 76, 98, 134, 248, 250, 479, 1592, 2636, 10454, 11890, 17063, 52769,
               520595, 627623, 627793, 627847, 1323755, 1323778, 3602885]


# ---------------------------------------------------------------- scale-free constants
def first_drop_stats(K=2500):
    """First-drop words in the scale-free model (prefix ratios 3^s/2^i above 1, last below).

    Returns E[tau], E[H] with H = k log 2 - s log 3, the tail mass beyond K, and q_odd,
    the mass of words that begin with an odd step and end in an odd number of halvings.
    State: (s, r) with r = 0 after an odd step, 1 or 2 for an odd or even run of halvings.
    """
    alive = {(0, 0): 1}          # counts of prefixes of length i that have not dropped
    e_tau = Fraction(0)
    e_k = Fraction(0)
    e_s = Fraction(0)
    q_odd = Fraction(0)
    mass = Fraction(0)
    pow3 = [1]
    for i in range(K):
        nxt = {}
        den = 1 << (i + 1)
        for (s, r), c in alive.items():
            while len(pow3) <= s + 1:
                pow3.append(pow3[-1] * 3)
            # odd step
            key = (s + 1, 0)
            nxt[key] = nxt.get(key, 0) + c
            # even step
            if pow3[s] > (1 << (i + 1)):
                r2 = 1 if r in (0, 2) else 2
                key = (s, r2)
                nxt[key] = nxt.get(key, 0) + c
            else:                 # first drop at length i + 1
                w = Fraction(c, den)
                mass += w
                e_tau += w * (i + 1)
                e_k += w * (i + 1)
                e_s += w * s
                run_odd = r in (0, 2)          # this halving makes the final run odd
                if s >= 1 and run_odd:
                    q_odd += w
        alive = nxt
    e_h = float(e_k) * LN2 - float(e_s) * LN3
    return {"K": K, "E_tau": float(e_tau), "E_H": e_h, "kappa": 1.0 / e_h,
            "drift_per_step": -0.5 * math.log(4.0 / 3.0), "tail_mass_beyond_K": float(1 - mass),
            "q_odd": float(q_odd)}


def backward_words(KMAX):
    """tot[(k,s)], lastO[(k,s)]: words from n back to ratio 2^k/3^s, first move a doubling,
    every ratio above 1; lastO counts those whose last backward move is the inverse odd step."""
    tot = {(1, 0): 1}
    lastO = {}
    layer = {0: 1}
    pow3 = [1]
    for k in range(1, KMAX):
        nxt = {}
        for s, v in layer.items():
            nxt[s] = nxt.get(s, 0) + v
            while len(pow3) <= s + 1:
                pow3.append(pow3[-1] * 3)
            if (1 << (k + 1)) > pow3[s + 1]:
                nxt[s + 1] = nxt.get(s + 1, 0) + v
                lastO[(k + 1, s + 1)] = lastO.get((k + 1, s + 1), 0) + v
        for s, v in nxt.items():
            tot[(k + 1, s)] = v
        layer = nxt
    return tot, lastO


def renewal_check(tot, lastO, KMAX):
    """(1/Y) * sum of words * 3^-s over ratios at most Y, against kappa."""
    rows = []
    items = [(k * LN2 - s * LN3, v / 3 ** s, lastO.get((k, s), 0) / 3 ** s) for (k, s), v in tot.items()]
    for j in (4, 8, 12, 16, 20, 24):
        lim = j * LN2
        a = sum(w for lr, w, _ in items if lr <= lim)
        b = sum(w for lr, _, w in items if lr <= lim)
        rows.append({"log2_Y": j, "all_words_over_Y": a / 2 ** j, "odd_start_words_over_Y": b / 2 ** j})
    return rows


# ------------------------------------------------------------------------ smooth model
EULER = 0.5772156649015329


def li(x):
    u = math.log(x)
    tot, term = EULER + math.log(u), 1.0
    for j in range(1, 400):
        term *= u / j
        tot += term / j
        if term / j < 1e-17 * abs(tot):
            break
    return tot


def li_inv(y):
    x = max(3.0, y * math.log(max(y, 3.0)))
    for _ in range(100):
        nx = x - (li(x) - y) * math.log(x)
        if abs(nx - x) < 1e-9 * x:
            return nx
        x = max(nx, 1.5)
    return x


def solve_increasing(f, target, lo, hi):
    for _ in range(200):
        mid = math.sqrt(lo * hi)
        if f(mid) < target:
            lo = mid
        else:
            hi = mid
        if hi / lo < 1 + 1e-13:
            break
    return math.sqrt(lo * hi)


def cross1(R, d=0.0):
    """n with li_inv(n + d) = R n."""
    return solve_increasing(lambda n: li_inv(n + d) / n, R, 30.0, 1e15)


def cross2(R):
    """n with li_inv(li_inv(n)) = R n."""
    return solve_increasing(lambda n: li_inv(li_inv(n)) / n, R, 30.0, 1e13)


def rho(x):
    """First three terms of Riemann's prime-counting approximation."""
    return li(x) - li(math.sqrt(x)) / 2.0 - li(x ** (1.0 / 3.0)) / 3.0


def rho_inv(y):
    x = li_inv(y)
    for _ in range(100):
        nx = x - (rho(x) - y) * math.log(x)
        if abs(nx - x) < 1e-10 * x:
            return nx
        x = max(nx, 8.0)
    return x


def cross1_riemann(R):
    """n with rho_inv(n) = R n."""
    return solve_increasing(lambda n: rho_inv(n) / n, R, 30.0, 1e15)


def cross2_riemann(R):
    """n with rho_inv(rho_inv(n)) = R n."""
    return solve_increasing(lambda n: rho_inv(rho_inv(n)) / n, R, 30.0, 1e13)


def two_term(R):          # formula (2) of Drop-index-returns.md
    return math.exp(R + 1) / R * (1 + 1 / R)


def level2_series(n):     # R as a function of n, heuristic expansion
    L = math.log(n)
    l = math.log(L)
    return L * L + (3 * l - 2) * L + 2 * l * l + l - 4


# ------------------------------------------------------------------------- C++ driver
def run_modes(build, quick):
    exe = os.path.join(build, "index_translation_null")
    subprocess.check_call(["g++", "-O2", "-std=c++17", "-o", exe, CPP])
    jobs = ([("hubs", ["hubs", "24", "10000"]), ("hubs_big", ["hubs", "24", "100000"]),
             ("spot", ["spot", "23", "2000000"]),
             ("level2", ["level2", "200000"]), ("window", ["window", "400000000", "20000000"])]
            if quick else
            [("hubs", ["hubs", "28", "10000"]), ("hubs_big", ["hubs", "28", "1000000"]),
             ("spot", ["spot", "23", "20000000"]),
             ("level2", ["level2", "3000000"]), ("window", ["window", "1000000000", "50000000"])])
    for name, args in jobs:
        sys.stderr.write("running %s %s\n" % (name, " ".join(args)))
        with open(os.path.join(build, name + ".json"), "w") as fh:
            subprocess.check_call([exe] + args, stdout=fh)


def load(build, name):
    with open(os.path.join(build, name + ".json")) as fh:
        return json.load(fh)


def rank_of(values, i):
    """1-based rank of values[i] from the top, ties counted against it."""
    return 1 + sum(1 for v in values if v > values[i])


def assemble(build, quick):
    hubs, hubs_big = load(build, "hubs"), load(build, "hubs_big")
    win, lev2 = load(build, "window"), load(build, "level2")
    res = {"date": "2026-12-17", "starting_commit": COMMIT, "quick": quick}

    # constants
    const = first_drop_stats(1200 if quick else 2500)
    KB = 400
    tot, lastO = backward_words(KB)
    const["renewal_check"] = renewal_check(tot, lastO, KB)
    const["class_mean_prediction"] = {"n_equiv_c_mod_3": const["kappa"] * (1 + 2 * const["q_odd"]),
                                      "n_equiv_minus_c_mod_3": const["kappa"] * (2 - 2 * const["q_odd"])}
    res["constants"] = const
    kappa = const["kappa"]

    # hubs
    hb = {}
    for tag in ("plus", "minus"):
        hb[tag] = {
            "mean_n_h_n_le_10000": hubs["mean_nh_" + tag],
            "mean_n_h_big": hubs_big["mean_nh_" + tag],
            "class_means_big": {str(m): hubs_big["class_mean_nh_%s_mod%d" % (tag, m)] for m in (2, 3, 4, 8, 9, 27)},
            "sum_h": hubs["sum_h_" + tag],
            "h_small_n_h_spread": hubs["h_%s_small" % tag],
            "top_hubs_n_h_nh": hubs["top_hubs_" + tag],
            "h_23": hubs["h_%s_23" % tag],
            "ratio_profile": hubs["profile_" + tag],
            "F_undefined": hubs["F_undefined_" + tag],
        }
    hb["X2"], hb["NH_big"] = hubs["X2"], hubs_big["NH"]
    # forward-sampling check of the hub weight at 23 (uniform density on single octaves)
    spot = load(build, "spot")
    hb["spot_check_23"] = {"samples_per_octave": spot["samples"], "rows": spot["rows"]}
    res["hubs"] = hb

    # window
    D = win["D"]
    wsum = {"LIM": win["LIM"], "NMAX": win["NMAX"], "D": D}
    small_prime = bytearray([1]) * 50001
    small_prime[0] = small_prime[1] = 0
    for i in range(2, 224):
        if small_prime[i]:
            small_prime[i * i::i] = bytearray(len(range(i * i, 50001, i)))
    for tag, pilot in (("plus", PILOT_PLUS), ("minus", PILOT_MINUS)):
        s = win[tag]
        got = [n for n in s["returns_d0"] if n <= 20000000]
        cps = []
        for cp in s["checkpoints"]:
            O = cp["O"]
            mean = sum(O) / len(O)
            var = sum((v - mean) ** 2 for v in O) / (len(O) - 1)
            exp_single = cp["sum_q_nonprime"]
            cps.append({
                "N": cp["N"], "O_by_d": O, "O_d0": O[D], "O_min": min(O), "O_max": max(O), "O_mean": mean,
                "O_sample_variance": var, "rank_of_d0_from_top": rank_of(O, D),
                "model_window_all_coprime6": cp["sum_q"], "model_window_nonprime": exp_single,
                "model_variance": cp["var_q_nonprime"],
                "z_d0": (O[D] - exp_single) / math.sqrt(cp["var_q_nonprime"]) if cp["var_q_nonprime"] > 0 else None,
                "renewal_estimate_kappa_log": kappa * math.log(cp["N"] / 20.0),
                "prime_hits_all_d": cp["prime_hits"], "prime_starts": cp["prime_starts"],
                "expected_prime_hits_from_nonprime_rate": cp["expected_prime_hits_from_nonprime_rate"],
                "prime_over_nonprime_ratio": cp["prime_hits"] / cp["expected_prime_hits_from_nonprime_rate"],
                "O_prime_n_by_d": cp["O_prime_n"],
                "model_mass_at_multiples_of_3": cp["sum_q_at_multiples_of_3"],
            })
        hits = s["hits"]
        wsum[tag] = {
            "returns_d0": s["returns_d0"], "returns_d0_prime": s["returns_d0_prime"],
            "pilot_list_reproduced": got == pilot if win["NMAX"] >= 20000000 else None,
            "forward_matches_table": s["forward_matches_table"], "forward_capped": s["forward_capped"],
            "all_hits_satisfy_band_inequality": s["all_hits_satisfy_band_inequality"],
            "no_hit_at_multiple_of_3": all(h[0] % 3 for h in hits if h[0] > 3),
            "class_rate_mod6": s["class_rate_mod6"], "checkpoints": cps,
            "hits_n_d_k_s": hits, "q_small_n_num_den_primehits_primes": s["q_small"],
            "offsets_with_23": sorted(h[1] for h in hits if h[0] == 23),
        }
        # residues of the return indices (all 25 lookups, n >= 20) against the hub class means
        big = [h[0] for h in hits if h[0] >= 20]
        cm3, cm9 = hb[tag]["class_means_big"]["3"], hb[tag]["class_means_big"]["9"]
        wsum[tag]["residue_census"] = {
            "hits_n_ge_20": len(big),
            "mod3_counts": [sum(1 for n in big if n % 3 == r) for r in range(3)],
            "mod3_predicted": [len(big) * cm3[r] / (cm3[1] + cm3[2]) if r else 0.0 for r in range(3)],
            "mod9_counts": [sum(1 for n in big if n % 9 == r) for r in range(9)],
            "mod9_predicted": [len(big) * cm9[r] / sum(cm9[t] for t in (1, 2, 4, 5, 7, 8)) if r % 3 else 0.0
                               for r in range(9)],
            "mod8_counts": [sum(1 for n in big if n % 8 == r) for r in range(8)],
            "distinct_n": len(set(big)),
            "mod8_counts_distinct_n": [sum(1 for n in set(big) if n % 8 == r) for r in range(8)],
            "most_repeated_n": sorted(((big.count(n), n) for n in set(big)), reverse=True)[:6],
        }
        # the control of Drop-index-returns.md, section 5: prime targets 5 <= n <= 50000
        if win["NMAX"] >= 50000:
            wsum[tag]["prime_targets_5_to_50000_by_d"] = [
                sum(1 for h in hits if h[1] == d and 5 <= h[0] <= 50000 and small_prime[h[0]])
                for d in range(-D, D + 1)]
    wsum["double"] = win["double"]
    wsum["double"]["poisson_chance_at_least_one_from_20"] = 1 - math.exp(-win["double"]["from_20"])
    obs = win["double"]["observed_doubles_by_d"]
    wsum["double"]["offsets_with_a_double_from_20"] = sum(1 for d, lst in obs if any(n >= 20 for n in lst))
    wsum["bands_level1"] = [b for b in win["bands_level1"] if b["returns_plus"] or b["returns_minus"] or b["weight"] >= 0.25]
    res["window"] = wsum

    # staircase prediction from signatures and the smooth crossing index
    stair = []
    sigs = sorted(((k * LN2 - s * LN3, k, s, lastO[(k, s)] / 3 ** s) for (k, s) in lastO), key=lambda t: t[0])
    lo_ratio = 71 / 20.0
    for cp in wsum["plus"]["checkpoints"]:
        N = cp["N"]
        hi_ratio = li_inv(N) / N
        tot_w, tot_adj = 0.0, 0.0
        for lr, k, s, w in sigs:
            R = math.exp(lr)
            if lo_ratio < R <= hi_ratio:
                nst = cross1(R)
                tot_w += 2 * w
                tot_adj += 2 * w / (1 + 1 / math.log(nst))
        stair.append({"N": N, "smooth_ratio_at_N": hi_ratio, "sum_2w": tot_w, "sum_2w_over_1_plus_1_over_log_n": tot_adj})
    res["staircase"] = {"truncation_k": KB, "rows": stair}

    # smooth model: locations
    cr = {tuple(c[:2]): c for c in win["crossings_level1"]}
    loc1 = []
    for b in win["bands_level1"]:
        if not (b["returns_plus"] or b["returns_minus"]):
            continue
        k, s, R = b["k"], b["s"], b["R"]
        c = cr.get((k, s))
        rp = [h[0] for h in win["plus"]["hits"] if h[1] == 0 and h[2] == k and h[3] == s]
        rm = [h[0] for h in win["minus"]["hits"] if h[1] == 0 and h[2] == k and h[3] == s]
        loc1.append({"k": k, "s": s, "R": R, "weight": b["weight"], "smooth_li_inverse": cross1(R),
                     "riemann_corrected": cross1_riemann(R), "two_term_formula": two_term(R), "first_n_above": c[3] if c else None,
                     "last_n_below": c[4] if c else None, "band_plus": b["band_plus"], "band_minus": b["band_minus"],
                     "returns_plus": rp, "returns_minus": rm})
    loc2 = []
    for b in lev2["bands_level2"]:
        if not (b["returns_plus"] or b["returns_minus"]):
            continue
        k, s, R = b["k"], b["s"], b["R"]
        rp = [n for n, kk, ss in lev2["plus"]["signatures_d0"] if (kk, ss) == (k, s)]
        rm = [n for n, kk, ss in lev2["minus"]["signatures_d0"] if (kk, ss) == (k, s)]
        n2 = cross2(R)
        loc2.append({"k": k, "s": s, "R": R, "weight": b["weight"], "smooth_li_inverse_twice": n2,
                     "riemann_corrected_twice": cross2_riemann(R),
                     "series_value_at_first_return": level2_series(min(rp + rm)) if min(rp + rm) > 20 else None,
                     "band_plus": b["band_plus"], "band_minus": b["band_minus"], "returns_plus": rp, "returns_minus": rm})
    # translated lookups: location against offset within a signature
    shift = []
    for tag in ("plus", "minus"):
        by = {}
        for n, d, k, s in win[tag]["hits"]:
            if n >= 1000:
                by.setdefault((k, s), []).append((d, n))
        for (k, s), pts in sorted(by.items()):
            if len(pts) < 8 or len(set(d for d, _ in pts)) < 5:
                continue
            R = 2.0 ** k / 3.0 ** s
            md = sum(d for d, _ in pts) / len(pts)
            mn = sum(n for _, n in pts) / len(pts)
            sxx = sum((d - md) ** 2 for d, _ in pts)
            slope = sum((d - md) * (n - mn) for d, n in pts) / sxx
            n0 = cross1(R)
            lp = math.log(R * n0)
            shift.append({"sign": tag, "k": k, "s": s, "R": R, "hits": len(pts), "fitted_slope_n_per_d": slope,
                          "predicted_slope": -lp / (lp - R), "smooth_slope": cross1(R, 1.0) - n0,
                          "intercept_at_d0": mn - slope * md, "smooth_crossing": n0})
    ratios = sorted(e["fitted_slope_n_per_d"] / e["predicted_slope"] for e in shift)
    hits_all = sum(e["hits"] for e in shift)
    shift_summary = {"fits": len(shift), "ratio_min": ratios[0], "ratio_max": ratios[-1],
                     "ratio_median": ratios[len(ratios) // 2],
                     "ratio_mean_weighted_by_hits":
                         sum(e["hits"] * e["fitted_slope_n_per_d"] / e["predicted_slope"] for e in shift) / hits_all}
    res["smooth"] = {"level1": loc1, "level2": loc2, "translation_shift": shift,
                     "translation_shift_summary": shift_summary}

    # level 2 summary
    l2 = {"N2": lev2["N2"], "double_d0": lev2["double_d0"]}
    for tag in ("plus", "minus"):
        s = lev2[tag]
        cps = []
        for cp in s["checkpoints"]:
            Oo, Oi = cp["O_outer"], cp["O_inner"]
            ex = cp["control_expected_per_lookup"]
            cps.append({"N": cp["N"], "O_outer_by_d": Oo, "O_inner_by_e": Oi, "O_d0": Oo[D],
                        "outer_min": min(Oo), "outer_max": max(Oo), "outer_mean": sum(Oo) / len(Oo),
                        "inner_min": min(Oi), "inner_max": max(Oi), "inner_mean": sum(Oi) / len(Oi),
                        "rank_of_d0_from_top_outer": rank_of(Oo, D),
                        "control_hits": cp["control_hits"], "control_starts": cp["control_starts"],
                        "control_expected_per_lookup": ex, "z_d0": (Oo[D] - ex) / math.sqrt(ex) if ex > 0 else None})
        l2[tag] = {"returns_d0": s["returns_d0"], "signatures_d0_n_k_s": s["signatures_d0"], "capped": s["capped"], "checkpoints": cps}
    res["level2"] = l2
    return res


def regression(res):
    ok = True
    def check(name, cond):
        nonlocal ok
        print(("ok   " if cond else "FAIL ") + name)
        ok = ok and bool(cond)
    w = res["window"]
    if w["NMAX"] >= 20000000:
        check("pilot list c=+1 to 20,000,000", w["plus"]["pilot_list_reproduced"])
        check("pilot list c=-1 to 20,000,000", w["minus"]["pilot_list_reproduced"])
    for tag in ("plus", "minus"):
        check("table pass equals forward iteration, " + tag, w[tag]["forward_matches_table"])
        check("band inequality on every hit, " + tag, w[tag]["all_hits_satisfy_band_inequality"])
        check("no hit at a multiple of 3, " + tag, w[tag]["no_hit_at_multiple_of_3"])
        check("window model has no mass at multiples of 3, " + tag,
              all(cp["model_mass_at_multiples_of_3"] == 0 for cp in w[tag]["checkpoints"]))
    check("23 returns for 12 of 25 offsets under c=+1", len(w["plus"]["offsets_with_23"]) == 12)
    if "prime_targets_5_to_50000_by_d" in w["plus"]:
        check("prime targets to 50,000: 3, 6, 2 hits for P(n-1), P(n), P(n+1), as in the return census",
              w["plus"]["prime_targets_5_to_50000_by_d"][w["D"] - 1:w["D"] + 2] == [3, 6, 2])
    for tag, c in (("plus", 1), ("minus", -1)):
        table = res["hubs"][tag]["h_23"][0]
        rows = [r for r in res["hubs"]["spot_check_23"]["rows"] if r["c"] == c]
        check("sampled h(23) within 3 percent of the table value, " + tag,
              all(abs(r["fraction"] / table - 1) < 0.03 for r in rows))
    k = res["constants"]["kappa"]
    check("mean n h(n) within 1 percent of kappa, both signs",
          all(abs(res["hubs"][t]["mean_n_h_big"]["n_100_to_NH"] / k - 1) < 0.01 for t in ("plus", "minus")))
    return ok


def squares_scan(nmax=300000):
    """Side scan for section 6 of the note (not a census; the square census and proofs
    are in research/Index-ladders.md and its checker).  Lists n <= nmax and j >= 1 with
    T^j(P(n)) = P(T^j(n)), image index T^j(n) >= 3, neither state on a cycle,
    split by a - b, the difference of the odd-step counts of n and of P(n)."""
    lim = 80000000
    sieve = bytearray([1]) * (lim + 1)
    sieve[0] = sieve[1] = 0
    for i in range(2, int(lim ** 0.5) + 1):
        if sieve[i]:
            sieve[i * i::i] = bytearray(len(range(i * i, lim + 1, i)))
    pr = [i for i in range(lim + 1) if sieve[i]]
    cyc = {1: {1, 2}, -1: {1, 2, 5, 7, 10, 17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34}}
    for c in (1, -1):
        res, stop = [], cyc[c]
        for n in range(3, nmax + 1):
            x, y, a, b, j = n, pr[n - 1], 0, 0, 0
            while x not in stop and y not in stop:
                if x & 1:
                    x, a = (3 * x + c) >> 1, a + 1
                else:
                    x >>= 1
                if y & 1:
                    y, b = (3 * y + c) >> 1, b + 1
                else:
                    y >>= 1
                j += 1
                if 3 <= x <= len(pr) and pr[x - 1] == y and x not in stop and y not in stop:
                    res.append((n, j, x, a, b))
        eq = [t for t in res if t[3] == t[4]]
        print("c=%+d  n <= %d: %d squares, %d with equal odd-step counts" % (c, nmax, len(res), len(eq)))
        print("   equal counts (n, j, image index, a, b):", eq)
        for N in (1000, 10000, 100000, nmax):
            sub = [t for t in res if t[0] <= N]
            print("   n <= %d: equal %d, unequal %d, distinct n %d"
                  % (N, sum(1 for t in sub if t[3] == t[4]), sum(1 for t in sub if t[3] != t[4]),
                     len(set(t[0] for t in sub))))


def main():
    if "--squares" in sys.argv:
        squares_scan()
        return
    quick = "--quick" in sys.argv
    made = None
    if "--reuse" in sys.argv:
        build = sys.argv[sys.argv.index("--reuse") + 1]
    else:
        build = made = tempfile.mkdtemp(prefix="index_translation_null_")
        run_modes(build, quick)
    res = assemble(build, quick)
    if made:
        shutil.rmtree(made, ignore_errors=True)
    ok = regression(res)
    if not quick:
        with open(OUT, "w") as fh:
            json.dump(res, fh, indent=None, separators=(",", ":"))
            fh.write("\n")
        print("wrote", OUT)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
