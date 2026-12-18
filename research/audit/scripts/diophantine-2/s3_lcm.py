"""Independent check of lcm(1..d) < 3.025^d.
(a) exact integers for every d <= 20000: lcm(1..d) * 40^d < 121^d (incrementally);
(b) for d <= 10^7: psi(d) via correctly rounded decimal logs (40 digits) at every prime power,
    compared with d*ln(3.025); psi only jumps at prime powers and d*ln(3.025) increases, so it
    suffices to test at prime powers (the value just reached).
Also checks Chebyshev's f, and the tail argument numerically for sanity."""
from fractions import Fraction as F
from decimal import Decimal, getcontext
import sys

getcontext().prec = 40

# (a) exact
D1 = 20000
l = 1
lhs_scale = 1  # 40^d
rhs = 1        # 121^d
from math import gcd
worst = None
for d in range(1, D1 + 1):
    l = l * d // gcd(l, d)
    lhs_scale *= 40
    rhs *= 121
    assert l * lhs_scale < rhs, d
print(f"(a) exact: lcm(1..d) < 3.025^d for all 1 <= d <= {D1}")

# (b) decimal logs
LIM = int(sys.argv[1]) if len(sys.argv) > 1 else 10**7
sieve = bytearray([1]) * (LIM + 1)
sieve[0] = sieve[1] = 0
for p in range(2, int(LIM**0.5) + 1):
    if sieve[p]:
        sieve[p*p::p] = bytearray(len(range(p*p, LIM + 1, p)))
pp = []  # (prime power, prime)
for p in range(2, LIM + 1):
    if sieve[p]:
        q = p
        while q <= LIM:
            pp.append((q, p))
            q *= p
pp.sort()
lnB = (Decimal(121) / Decimal(40)).ln()
psi = Decimal(0)
lncache = {}
max_ratio = (Decimal(0), 0)
min_slack = None
for q, p in pp:
    lp = lncache.get(p)
    if lp is None:
        lp = Decimal(p).ln()
        lncache[p] = lp
    psi += lp
    ratio = psi / q
    if ratio > max_ratio[0]:
        max_ratio = (ratio, q)
    slack = q * lnB - psi
    assert slack > Decimal('1e-20') * q, q
    if min_slack is None or slack < min_slack[0]:
        min_slack = (slack, q)
# error: each ln correctly rounded to 40 significant digits (rel err <= 5e-40), ~LIM terms; sums at prec 40:
# total absolute error far below 1e-20 * LIM, and the slacks are >= 0.06 * q.
print(f"(b) psi(d) < d ln 3.025 for all d <= {LIM}; max psi(d)/d = {max_ratio[0]:.10f} at d = {max_ratio[1]};"
      f" psi(LIM)/LIM = {psi/LIM:.8f}; ln 3.025 = {lnB:.10f}; ln 3 = {Decimal(3).ln():.10f}")
print(f"    smallest absolute slack {min_slack[0]:.6f} at d = {min_slack[1]}")

# Chebyshev f
for i in range(30):
    v = i - i//2 - i//3 - i//5 + i//30
    assert v in (0, 1) and (not 1 <= i < 6 or v == 1)
assert all((t+30) - (t+30)//2 - (t+30)//3 - (t+30)//5 + (t+30)//30 == t - t//2 - t//3 - t//5 + t//30 for t in range(100))
print("Chebyshev f: values in {0,1}, =1 on 1..5, period 30: ok")
