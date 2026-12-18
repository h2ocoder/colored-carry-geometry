"""Certified continued fraction of rho = log_2(3/2) = ln(3/2)/ln 2.

Independent of the repository checker: uses the series
  ln 2     = sum_{k>=1} 1/(k 2^k)
  ln(3/2)  = sum_{k>=1} 1/(k 3^k)        (= -ln(1-1/3))
with exact integer floors scaled by 2^N and explicit error bounds:
each retained term loses < 1, tail after K terms < 2 * first omitted term.
Then the CF is expanded simultaneously for the lower and upper rational
bounds; a partial quotient is accepted only if both agree and both
remainders are positive.

Reports: number of partial quotients (with a_0 = 0 counted) needed to reach
the first convergent denominator > 2^16384, max partial quotient and its
index, and checks q_{k+1} <= 8229 q_k throughout.
"""
import sys
import time

NBITS = 33600  # precision 2^-NBITS; need ~2*16384 + margin


def ln2_bounds(N):
    # sum_{k=1}^{K} floor(2^N/(k 2^k)) ; stop when 2^(N-k)/k < 1
    lo = 0
    k = 1
    while True:
        t = (1 << (N-k))//k if k <= N else 0
        if t == 0:
            break
        lo += t
        k += 1
    K = k-1  # retained terms
    # tail: sum_{k>K} 2^(N-k)/k < 2^(N-K-1)/(K+1) * 2 <= 2 (since 2^(N-K)/(K+1)... )
    # first omitted term value 2^(N-K-1)/(K+1) < 1 (it floored to 0), tail < 2
    return lo, lo+K+2


def ln32_bounds(N):
    lo = 0
    k = 1
    p3 = 3
    S = 1 << N
    while True:
        t = S//(k*p3)
        if t == 0:
            break
        lo += t
        k += 1
        p3 *= 3
    K = k-1
    # first omitted term < 1, ratio <= 1/3, tail < 1.5
    return lo, lo+K+2


def main():
    t0 = time.time()
    N = NBITS
    l2lo, l2hi = ln2_bounds(N)
    l3lo, l3hi = ln32_bounds(N)
    # rho in (l3lo/l2hi, l3hi/l2lo)
    x, y = l3lo, l2hi   # lower bound x/y
    z, w = l3hi, l2lo   # upper bound z/w
    assert x*w < z*y
    target = 1 << 16384
    qs = [0, 1]   # q_{-2}=1? use standard q_{-1}=0, q_{-2}=1 -> we keep (qq, q)
    qprev, q = 0, 1  # q_{-1}=0, q_{-2}=1 => after a_0, q_0 = a_0*... standard
    # standard: q_{-1}=0, q_{-2}=1 ; q_n = a_n q_{n-1} + q_{n-2}
    qm2, qm1 = 1, 0
    terms = []
    ratio_ok = True
    while True:
        u = x//y
        assert u == z//w, ("precision exhausted at term", len(terms))
        terms.append(u)
        qn = u*qm1+qm2
        qm2, qm1 = qm1, qn
        # complete quotient update: lower<->upper swap
        x, y, z, w = w, z-u*w, y, x-u*y
        assert y > 0 and w > 0
        if qn > target:
            break
    print("precision bits:", N, "time %.1fs" % (time.time()-t0))
    print("number of partial quotients incl. a_0:", len(terms))
    print("first terms:", terms[:25])
    mx = max(terms)
    print("max partial quotient:", mx, "at index", terms.index(mx),
          "(a_0 is index 0)")
    srt = sorted(terms, reverse=True)[:6]
    print("six largest:", srt)
    # recompute denominators and check q_{k+1} <= (a_{k+1}+1) q_k <= 8229 q_k
    qm2, qm1 = 1, 0
    qlist = []
    for a in terms:
        qn = a*qm1+qm2
        qlist.append(qn)
        qm2, qm1 = qm1, qn
    # qlist[n] = q_n ; q_0 = 1 (a_0=0), q_1 = a_1
    assert qlist[0] == 1
    for n in range(len(qlist)-1):
        assert qlist[n+1] <= 8229*qlist[n] or qlist[n] == 0
    print("last denominator bits:", qlist[-1].bit_length(),
          " previous:", qlist[-2].bit_length(), "(target 2^16384 -> 16385 bits)")
    assert qlist[-2] <= target < qlist[-1]
    # remaining precision margin: width of final interval
    print("max PQ among terms a_1..a_K used for q_{k+1}, k+1<=K:", max(terms[1:]))
    with open(__import__("os").path.join(__import__("os").path.dirname(__import__("os").path.abspath(__file__)), "cf_terms.txt"), "w") as f:
        f.write(" ".join(map(str, terms)))


if __name__ == "__main__":
    main()
