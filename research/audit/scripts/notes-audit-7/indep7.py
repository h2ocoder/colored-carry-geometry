import json
from fractions import Fraction as F
from math import gcd
def carry(w):
    N, c, D = 1, 0, 1
    for a in w:
        ca = 3**(a-1) - 2**(a-1); N, c, D = 3**a*N, 3**a*c + ca*D, D*2**(a+1)
    return c
def words(S, r):
    if r == 1:
        if S >= 2: yield (S,)
        return
    for a in range(2, S - 2*(r-1) + 1):
        for rest in words(S-a, r-1): yield (a,) + rest
print('class (8,2):', {w: carry(w) for w in words(8,2)})
print('class (6,2):', {w: carry(w) for w in words(6,2)})
c153 = {carry(w): w for w in words(15,3)}
print('(15,3) carries with 12215:', [(c, w) for c, w in c153.items() if c % 12215 == 0])
c164 = {carry(w): w for w in words(16,4)}
print('(16,4) carries with 78697:', [(c, w) for c, w in c164.items() if c % 78697 == 0])
# sharper form on the 17 size candidates: next partial quotient > 3^v*tmin/theta - 2
d = json.load(open('experiments/two_copies_one_circuit_results.json'))
def cf(P, Q):
    out = []
    while Q:
        x, r = divmod(P, Q); out.append(x); P, Q = Q, r
    return out
for c in d['continued_fraction_scan']['candidates']:
    a, b, S, r, v, h, k, Dl = (c[x] for x in ('a','b','S','r','v','h','k','Delta'))
    P, Q = 3**a, 2**b
    q = cf(P, Q)
    p0, q0, p1, q1 = 0, 1, 1, 0
    idx = None
    for n, x in enumerate(q):
        p0, q0, p1, q1 = p1, q1, x*p1 + p0, x*q1 + q0
        if (p1, q1) == (h, k): idx = n; break
    tmin = 5 if Dl > 0 else 1
    theta = F(P, Q)
    lhs = q[idx+1]; rhs = F(3**v*tmin, 1)/theta - 2
    assert max(h,k)*abs(Dl)*tmin <= 3**S - 2**(S+r)
    assert abs(theta - F(h,k)) < theta/(3**v*max(h,k)*k*tmin)
    assert lhs > rhs, (c, lhs, float(rhs))
    assert 2*k*abs(Dl) < Q
print('sharper-form inequality holds on the 17 size candidates')
