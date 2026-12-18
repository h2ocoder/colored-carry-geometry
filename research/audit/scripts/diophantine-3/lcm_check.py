"""Check lcm(1..d) < 3.025^d numerically.
Exact integer comparison lcm*40^d < 121^d for d <= 4000; then
psi(d) < d*ln(3.025) for d <= 10^7 via sieve and float logs (the float
error, at most ~1e-6 in absolute terms per 10^7 additions, is far below the
observed margin which is reported)."""
from math import gcd, log
import sys

N_EXACT = 4000
L = 1
num, den = 1, 1
for d in range(1, N_EXACT+1):
    L = L*d//gcd(L, d)
    num *= 121
    den *= 40
    assert L*den < num, d
print("exact: lcm(1..d) < 3.025^d for all 1<=d<=%d" % N_EXACT)

N = 10**7
sieve = bytearray([1])*(N+1)
sieve[0] = sieve[1] = 0
for i in range(2, int(N**0.5)+1):
    if sieve[i]:
        sieve[i*i::i] = bytearray(len(range(i*i, N+1, i)))
inc = [0.0]*(N+1)
for p in range(2, N+1):
    if sieve[p]:
        lp = log(p)
        q = p
        while q <= N:
            inc[q] = lp
            q *= p
c = log(3.025)
psi = 0.0
worst = 0.0
worstd = 0
for d in range(1, N+1):
    psi += inc[d]
    r = psi/d
    if r > worst:
        worst, worstd = r, d
print("max psi(d)/d over d<=1e7 is %.6f at d=%d; ln 3.025 = %.6f" % (worst, worstd, c))
assert worst < c - 0.01
