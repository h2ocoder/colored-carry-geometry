"""Independent certified continued fraction of alpha = log2 3.
Uses different series from the note: ln2 = sum_{k>=1} 1/(k 2^k), ln(3/2) = 2 atanh(1/5),
in exact integer arithmetic scaled by 2^BITS with explicit error bounds; ln3 = ln2 + ln(3/2).
Then the CF of every number in [lo, hi] is expanded until the digits of lo and hi differ."""
import sys
from fractions import Fraction as F

BITS = int(sys.argv[1]) if len(sys.argv) > 1 else 20000
TARGET = int(sys.argv[2]) if len(sys.argv) > 2 else 8192
S = 1 << BITS


def ln2_bounds():
    # sum_{k>=1} S/(k 2^k): floor each term, error < 1 per term; tail after K terms < 2*S/((K+1)2^(K+1))*... bounded by 1 once term < 1
    lo = 0
    k = 1
    while True:
        t = (S >> k) // k  # floor(S/(k 2^k)) exactly since S is a power of two (floor(floor(a)/k) = floor(a/k))
        if t == 0:
            break
        lo += t
        k += 1
    # true sum < lo + (k-1) [floor errors] + tail; tail = sum_{j>=k} S/(j 2^j) <= S/(k 2^k) * 2 < 2
    return lo, lo + (k - 1) + 2


def atanh_bounds(m):
    # 2 * sum_{i>=0} S/((2i+1) m^(2i+1)), m=5
    lo = 0
    i = 0
    x = (2 * S) // m  # floor(2S/m^(2i+1)) maintained exactly by nested floors
    while True:
        t = x // (2 * i + 1)
        if t == 0:
            break
        lo += t
        x //= m * m
        i += 1
    # floor errors < 1 each (i terms); tail < t_i/(1-1/25) < 2
    return lo, lo + i + 2


a2, b2 = ln2_bounds()
a32, b32 = atanh_bounds(5)
a3, b3 = a2 + a32, b2 + b32
lo = F(a3, b2)  # alpha lower
hi = F(b3, a2)  # alpha upper
# expand CF of the interval
xn, xd, yn, yd = lo.numerator, lo.denominator, hi.numerator, hi.denominator
digits = []
q_prev, q = 0, 1  # q_{-2}=1? use standard: q_{-1}=0, q_{-2}=1
qm2, qm1 = 1, 0
qs = []
first_above = None
while True:
    d1 = xn // xd
    d2 = yn // yd
    if d1 != d2:
        break
    r1 = xn - d1 * xd
    r2 = yn - d2 * yd
    if r1 == 0 or r2 == 0:
        break
    digits.append(d1)
    qn = d1 * qm1 + qm2
    qm2, qm1 = qm1, qn
    qs.append(qn)
    if first_above is None and qn > 2 ** TARGET:
        first_above = len(digits)
    # reciprocal swaps the order of the endpoints
    xn, xd, yn, yd = yd, r2, xd, r1
print(f"BITS={BITS}: certified CF digits: {len(digits)}; last certified denominator has {qs[-1].bit_length()} bits")
print("first digits:", digits[:20])
if first_above is not None:
    used = digits[:first_above]
    mx = max(used)
    print(f"first convergent denominator > 2^{TARGET} is the {first_above}-th (count incl. a0); max partial quotient through it: {mx} at index {used.index(mx)}")
    # also: max of a_{n+1} over n with q_n <= 2^TARGET (the digits actually used in the separation bound)
    top = sorted(set(used), reverse=True)[:5]
    print("largest five partial quotients in range:", top)
    # check q' <= (a+1) q <= 8229 q for consecutive denominators with q>=1
    ratio = max(F(qs[i + 1], qs[i]) for i in range(1, first_above - 1))
    print("max q_{n+1}/q_n in range:", float(ratio))
else:
    print("precision insufficient for target")
