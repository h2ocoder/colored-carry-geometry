"""Finite-range check of psi(d) = ln lcm(1..d) against 1.0101 d (d>=2000) and 1.00135 d (d>=488000),
and against Buethe's |psi(x)-x| <= 0.94 sqrt(x). Float accumulation (math.log), so evidence only;
error of the running sum is far below the observed margins. Also an exact check for d<20000."""
import math, sys, heapq
from math import lcm
X = int(sys.argv[1]) if len(sys.argv) > 1 else 10**8
sieve = bytearray([1])*(X+1); sieve[0] = sieve[1] = 0
for p in range(2, int(X**0.5)+1):
    if sieve[p]: sieve[p*p::p] = bytearray(len(range(p*p, X+1, p)))
heap = []   # higher prime powers (q, p)
psi = 0.0; comp = 0.0
max1 = (0, 0); max2 = (0, 0); maxB = (0, 0)
def add(v):
    global psi, comp
    yv = v - comp; t = psi + yv; comp = (t - psi) - yv; psi = t
def check(q):
    global max1, max2, maxB
    r = psi/q
    if q >= 2000 and r > max1[0]: max1 = (r, q)
    if q >= 488000 and r > max2[0]: max2 = (r, q)
    if q > 11:
        b = (psi-q)/math.sqrt(q)
        if abs(b) > maxB[0]: maxB = (abs(b), q)
p = 2
for p in range(2, X+1):
    while heap and heap[0][0] < p:
        q, pp = heapq.heappop(heap); add(math.log(pp)); check(q)
        if q*pp <= X: heapq.heappush(heap, (q*pp, pp))
    if sieve[p]:
        add(math.log(p)); check(p)
        if p*p <= X: heapq.heappush(heap, (p*p, p))
while heap:
    q, pp = heapq.heappop(heap); add(math.log(pp)); check(q)
    if q*pp <= X: heapq.heappush(heap, (q*pp, pp))
print(f"range up to {X}: psi(X)/X = {psi/X:.8f}")
print(f"max psi(d)/d over 2000<=d<=X: {max1[0]:.8f} at d={max1[1]}  (claim < 1.0101)")
print(f"max psi(d)/d over 488000<=d<=X: {max2[0]:.8f} at d={max2[1]}  (claim < 1.00135)")
print(f"max |psi(x)-x|/sqrt(x) over 11<x<=X (at prime powers): {maxB[0]:.5f} at {maxB[1]}  (Buethe: <= 0.94)")
# exact cross-check for small d using integer lcm
ell = 1; worst = 0
for d in range(1, 20000):
    ell = lcm(ell, d)
    if d >= 2000:
        # ln(ell) < 1.0101 d  <=>  ell < e^{1.0101 d}; compare via bit length bound and log of mantissa
        lg = (ell.bit_length()-60)*math.log(2) + math.log(ell >> (ell.bit_length()-60))
        worst = max(worst, lg/d)
print(f"exact-lcm max ln(L_d)/d for 2000<=d<20000: {worst:.8f}")
