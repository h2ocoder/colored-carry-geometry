"""Numerical constants and counts of research/One-circuit-case.md.  Own code.

Inequalities between logarithms are decided by comparing integers; floats are used only where
the output says so.

Usage (from the repository root):  python3 research/audit/scripts/notes-audit-8/check5_constants.py
"""
import json
from math import comb, log


def main():
    out = {}

    # Corollary 4:  2 log2(3) - 3 > 0.1699   <=>   9^10000 > 2^31699
    out['slope_above_0.1699'] = 9 ** 10000 > 2 ** 31699
    out['slope_below_0.1700'] = 9 ** 100 < 2 ** 317
    #               2 log2(3.02) < 3.19      <=>   302^200 < 2^319 * 100^200
    out['offset_below_3.19'] = 302 ** 200 < 2 ** 319 * 100 ** 200
    out['offset_above_3.18'] = 302 ** 200 > 2 ** 318 * 100 ** 200
    # direct form: for every a <= 20001 and the least beta with 3^a/2^beta < 3 + 1/50,
    #   2 beta - 3 a > 0.1699 a - 3.19   <=>   10000 (2 beta - 3a) > 1699 a - 31900
    ok = True
    least_margin = None
    P = 1
    for a in range(1, 20002):
        P *= 3
        beta = P.bit_length() - 3
        while not 50 * P < 151 * 2 ** beta:
            beta += 1
        m = 10000 * (2 * beta - 3 * a) - (1699 * a - 31900)
        ok = ok and m > 0
        if least_margin is None or m < least_margin[0]:
            least_margin = (m, a, beta)
    out['v_bound_for_all_a_up_to_20001'] = ok
    out['least_margin_times_10000'] = least_margin

    # "at a = 20001 the required partial quotient has more than 5,300 bits";
    # "the requirement at a = 6000 has more than 1,400 bits more" than a 25-bit quotient
    for a in (20001, 6000):
        P = 3 ** a
        L = P.bit_length()
        rows = []
        for beta in range(L - 4, L + 5):
            Q = 2 ** beta
            if not (Q < 4 * P and P < 4 * Q):
                continue
            v_lo = max(1, 2 * beta - 3 * a)
            if v_lo <= beta - a - 1 and a - v_lo >= 2:
                rows.append(dict(beta=beta, v_lo=v_lo, bits_of_requirement=(3 ** v_lo - 2).bit_length(),
                                 theta_below_3_02=50 * P < 151 * Q))
        out['admissible_pairs_a_%d' % a] = rows

    # Section 5:  0.58^n = 2^(-eps n)  with  0.78 < eps < 0.79
    out['eps_for_0.58_between_0.78_and_0.79'] = (58 ** 100 * 2 ** 79 > 100 ** 100
                                                 and 58 ** 100 * 2 ** 78 < 100 ** 100)
    # Section 5, "what is needed": with v > 0.1699 a - 3.19 and 2^beta > 3^a / 3.02 the bound
    #   k |Delta| > 2^((1 - eps) beta), eps = 0.169, contradicts k |Delta| < 3^(a - v) as soon as
    #   (1 - eps)(a log2 3 - log2 3.02) >= (0.8301 a + 3.19) log2 3.          (floats)
    l3 = log(3) / log(2)
    l302 = log(3.02) / log(2)
    eps = 0.169
    a = 1
    while (1 - eps) * (a * l3 - l302) < (0.8301 * a + 3.19) * l3:
        a += 1
    out['eps_0.169_suffices_from_a (floats)'] = a
    out['eps_needed_in_the_limit (floats)'] = 2 * l3 - 3
    # deficit of section 4: bits of 3^v_lo per unit of a
    out['deficit_slope_bits_per_a (floats)'] = (2 * l3 - 3) * l3
    # abc: exponent 1 + eps gives v < 2 eps S + O(1); eps = 3/4 gives the coefficient
    out['abc_coefficient_for_exponent_7_4'] = 2 * 0.75
    out['crude_coefficient_from_3^(S+v) < (6 * 9^S)^(7/4)'] = 2 * 1.75 - 1

    # counts
    fib = [0, 1]
    while len(fib) < 25:
        fib.append(fib[-1] + fib[-2])
    out['words_S_le_18'] = sum(comb(S - r - 1, r - 1) for S in range(2, 19)
                               for r in range(1, S // 2 + 1))
    out['words_S_le_18_fibonacci'] = fib[19] - 1
    out['two_label_ordered_pairs_S_le_250'] = sum((S - 3) * (S - 4) for S in range(4, 251))
    out['two_label_ordered_pairs_S_le_160'] = sum((S - 3) * (S - 4) for S in range(4, 161))
    out['F_of_closest_pair'] = 4 ** 2 * 2 ** 7 * 67 - 3 ** 2 * 3 ** 5 * 61
    out['67_times_largest_gcd'] = 67 * 2896979
    # sums over the three saved quotient runs
    with open('experiments/one_circuit_case_results.json') as f:
        q0 = json.load(f)['quotients']
    runs = [q0]
    with open('experiments/one_circuit_case_runs.txt') as f:
        lines = f.read().split('\n')
    for u, w in zip(lines, lines[1:]):
        if 'quotients' in u and w.startswith('{'):
            runs.append(json.loads(w))
    out['quotient_runs'] = [r['a_range'] for r in runs]
    out['fractions_total'] = sum(r['fractions'] for r in runs)
    out['partial_quotients_total'] = sum(r['partial_quotients'] for r in runs)
    out['largest_partial_quotient'] = max(r['largest_partial_quotient']['value'] for r in runs)
    out['block_gaps'] = [b['least_gap_bits'] for r in runs for b in r['blocks']]
    print(json.dumps(out, indent=1))


if __name__ == '__main__':
    main()
