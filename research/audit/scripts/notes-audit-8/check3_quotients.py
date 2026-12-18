"""Independent recomputation of the partial quotients of 3^a / 2^beta (note, sections 2 and 4).

Own code.  For every admissible pair (a, beta) in the sense of the Reduction paragraph,
    1/4 < 3^a/2^beta < 4,   v_lo = max(1, 2 beta - 3a) <= beta - a - 1,   a - v_lo >= 2,
the Euclidean continued fraction [a_0; a_1, ..., a_m] of 3^a/2^beta is computed and compared
with the requirement of statement Q:  a_j < 3^v_lo - 2  for all j >= 1.

Reported:
  * number of admissible pairs and of partial quotients a_j, j >= 1;
  * the largest partial quotient;
  * every admissible pair that violates Q, and the last one in the order (a, beta);
  * per block of 500 values of a: least  bits(3^v_lo - 3) - bits(max_j a_j);
  * a comparison with the remainder inequality of the previous note,
        2^beta r_{j+1} < 2 * 3^(a - v_lo) * r_j     (r_0 = 3^a, r_1 = 2^beta, j >= 1, r_{j+1} != 0),
    which says zeta_j = r_j / r_{j+1} > 3^v_lo / (2 theta): the last a at which some step passes
    it, and how many steps pass one test and fail the other;
  * for a <= 40: the partial quotients agree with the floor recursion xi -> 1/frac(xi) on exact
    rationals (the recursion of Mathlib's Real.convergent), the last one is >= 2, the convergents
    satisfy |q_n theta - p_n| = 1/(q_n zeta_{n+1} + q_{n-1}) with q_{-1} = 0 for 0 <= n < m, and
    q_{n-1} <= q_n for n >= 1.

Usage (from the repository root):

    python3 research/audit/scripts/notes-audit-8/check3_quotients.py 600
    python3 research/audit/scripts/notes-audit-8/check3_quotients.py 2000

    python3 research/audit/scripts/notes-audit-8/check3_quotients.py 2001 4000     # lean mode
    python3 research/audit/scripts/notes-audit-8/check3_quotients.py 4001 6000

With A = 2000 the result is compared with experiments/one_circuit_case_results.json; with two
arguments (only counts, largest quotient, violations of Q, block gaps) with the saved line
`quotients lo hi` of experiments/one_circuit_case_runs.txt.
"""
import json
import sys
from fractions import Fraction as Fr


def admissible_betas(a):
    P = 3 ** a
    L = P.bit_length()
    out = []
    for beta in range(max(1, L - 6), L + 7):
        Q = 2 ** beta
        if not (Q < 4 * P and P < 4 * Q):
            continue
        v_lo = max(1, 2 * beta - 3 * a)
        if v_lo <= beta - a - 1 and a - v_lo >= 2:
            out.append((beta, v_lo))
    assert len(out) <= 4
    return out


def euclid(P, Q):
    """partial quotients a_0, a_1, ..., a_m and remainders r_0 = P, r_1 = Q, ..., r_{m+2} = 0."""
    quots = []
    rem = [P, Q]
    while rem[-1] != 0:
        q, r = divmod(rem[-2], rem[-1])
        quots.append(q)
        rem.append(r)
    return quots, rem


def floor_recursion(x):
    out = []
    while True:
        f = x.numerator // x.denominator
        out.append(f)
        x -= f
        if x == 0:
            return out
        x = 1 / x


def check_identity(a, beta, quots):
    theta = Fr(3 ** a, 2 ** beta)
    assert floor_recursion(theta) == quots
    m = len(quots) - 1
    if m >= 1:
        assert quots[-1] >= 2
    p_prev, q_prev, p, q = 1, 0, quots[0], 1          # (p_{-1}, q_{-1}), (p_0, q_0)
    n_checked = 0
    for n in range(0, m):
        # complete quotient zeta_{n+1} = [a_{n+1}; ..., a_m]
        z = Fr(quots[m])
        for j in range(m - 1, n, -1):
            z = quots[j] + 1 / z
        assert z > 1 and z.numerator // z.denominator == quots[n + 1]
        assert abs(q * theta - p) == 1 / (q * z + q_prev)
        if n >= 1:
            assert q_prev <= q
        assert Fr(p, q).denominator == q
        n_checked += 1
        p_prev, q_prev, p, q = p, q, quots[n + 1] * p + p_prev, quots[n + 1] * q + q_prev
    assert Fr(p, q) == theta
    return n_checked


def lean(lo, hi):
    """only the quantities of the saved runs `quotients lo hi`, for a comparison beyond a = 2000."""
    fractions = 0
    npq = 0
    largest = (0, 0, 0, 0)
    violations = []
    blocks = {}
    for a in range(lo, hi + 1):
        P = 3 ** a
        for beta, v_lo in admissible_betas(a):
            fractions += 1
            need = 3 ** v_lo - 2
            x, y = P, 2 ** beta
            x, y = y, x % y                      # drop a_0
            top = 0
            j = 0
            while y:
                q = x // y
                x, y = y, x - q * y
                j += 1
                if q > top:
                    top = q
                    if q > largest[0]:
                        largest = (q, a, beta, j)
            npq += j
            if top >= need:
                violations.append((a, beta, v_lo, top))
            gap = (need - 1).bit_length() - top.bit_length()
            key = 500 * ((a - 1) // 500)
            if key not in blocks or gap < blocks[key]:
                blocks[key] = gap
    out = dict(a_range=[lo, hi], admissible_pairs=fractions, partial_quotients=npq,
               largest_partial_quotient=dict(value=largest[0], bits=largest[0].bit_length(),
                                             a=largest[1], beta=largest[2], index=largest[3]),
               pairs_violating_Q=violations,
               blocks={k + 1: blocks[k] for k in sorted(blocks)})
    print(json.dumps(out))
    try:
        with open('experiments/one_circuit_case_runs.txt') as f:
            lines = f.read().split('\n')
        for u, w in zip(lines, lines[1:]):
            if u.strip().endswith('quotients %d %d' % (lo, hi)) and w.startswith('{'):
                sv = json.loads(w)
                cmp = dict(
                    fractions=sv['fractions'] == fractions,
                    partial_quotients=sv['partial_quotients'] == npq,
                    largest=(sv['largest_partial_quotient']['value'],
                             sv['largest_partial_quotient']['a'],
                             sv['largest_partial_quotient']['b'],
                             sv['largest_partial_quotient']['index']) == largest,
                    none_above_requirement=(
                        sv['last_fraction_with_a_partial_quotient_above_the_requirement'] is None
                        and violations == []),
                    blocks=[x['least_gap_bits'] for x in sv['blocks']] ==
                           [blocks[k] for k in sorted(blocks)])
                print(json.dumps(dict(agreement_with_saved_run=cmp)))
    except FileNotFoundError:
        pass


def main():
    if len(sys.argv) == 3:
        lean(int(sys.argv[1]), int(sys.argv[2]))
        return
    A = int(sys.argv[1]) if len(sys.argv) > 1 else 600
    fractions = 0
    npq = 0
    largest = None
    violations = []
    blocks = {}
    last_old = None
    new_not_old = 0
    old_not_new = 0
    both = 0
    identity_checks = 0
    for a in range(3, A + 1):
        P = 3 ** a
        for beta, v_lo in admissible_betas(a):
            Q = 2 ** beta
            quots, rem = euclid(P, Q)
            fractions += 1
            if a <= 40:
                identity_checks += check_identity(a, beta, quots)
            need = 3 ** v_lo - 2                    # Q fails iff some a_j >= need, j >= 1
            top = 0
            for j in range(1, len(quots)):
                x = quots[j]
                npq += 1
                if x > top:
                    top = x
                if largest is None or x > largest[0]:
                    largest = (x, a, beta, j)
                new = x >= need
                # remainder inequality of the previous note at the step with zeta_j = r_j / r_{j+1}
                old = rem[j + 1] != 0 and Q * rem[j + 1] < 2 * 3 ** (a - v_lo) * rem[j]
                if old:
                    last_old = (a, beta, j)
                if new and old:
                    both += 1
                elif new:
                    new_not_old += 1
                elif old:
                    old_not_new += 1
            if top >= need:
                violations.append((a, beta, v_lo, top))
            gap = (need - 1).bit_length() - top.bit_length()
            key = 500 * ((a - 1) // 500)
            b = blocks.get(key)
            if b is None or gap < b[0]:
                blocks[key] = (gap, a, beta)
    out = dict(
        a_max=A, admissible_pairs=fractions, partial_quotients=npq,
        largest_partial_quotient=dict(value=largest[0], bits=largest[0].bit_length(),
                                      a=largest[1], beta=largest[2], index=largest[3]),
        pairs_violating_Q=len(violations),
        last_pair_violating_Q=violations[-1] if violations else None,
        pairs_violating_Q_with_a_at_least_30=[x for x in violations if x[0] >= 30],
        blocks=[dict(a_from=k + 1, a_to=k + 500, least_gap_bits=blocks[k][0], at=blocks[k][1:])
                for k in sorted(blocks)],
        previous_note_remainder_inequality=dict(
            last_step_passing=last_old, steps_passing_both=both,
            steps_passing_new_requirement_only=new_not_old,
            steps_passing_old_inequality_only=old_not_new),
        identity_checks_a_le_40=identity_checks)
    print(json.dumps(out))
    if A == 2000:
        with open('experiments/one_circuit_case_results.json') as f:
            sv = json.load(f)['quotients']
        lf = sv['last_fraction_with_a_partial_quotient_above_the_requirement']
        cmp = dict(
            fractions=sv['fractions'] == fractions,
            partial_quotients=sv['partial_quotients'] == npq,
            largest=(sv['largest_partial_quotient']['value'], sv['largest_partial_quotient']['a'],
                     sv['largest_partial_quotient']['b'],
                     sv['largest_partial_quotient']['index']) == largest,
            last=(lf['a'], lf['b'], lf['v_lo'], lf['largest_partial_quotient']) == violations[-1],
            blocks=[x['least_gap_bits'] for x in sv['blocks']] ==
                   [blocks[k][0] for k in sorted(blocks)])
        print(json.dumps(dict(agreement_with_saved_default_run=cmp)))


if __name__ == '__main__':
    main()
