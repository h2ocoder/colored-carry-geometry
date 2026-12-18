#!/usr/bin/env python3
"""Recompute the determinant-bracket and tail arithmetic quoted (from Sparse-expansion-defects.md)
in Heterogeneous-motif-position-bounds.md Sec. 3, with 80-digit interval arithmetic (mpmath iv)."""
import mpmath as mp
from fractions import Fraction as Fr
iv = mp.iv; iv.dps = 80
L2 = iv.log(2); L3 = iv.log(3)
X = 2**71; C = 4*10**15
br = [(206745572560704147, 130441933147714940, 423372672964960618, 267118416222671843, iv.mpf(6*705)/(X-1)),
      (325919355854421968365, 205632218873398596256, 12261796429850908150604, 7736332199829210068325,
       iv.mpf(6*164)/(3**70-1))]
for p, q, r, t, capv in br:
    assert p*t - r*q == 1
    alpha = p*L2 - q*L3; beta = r*L2 - t*L3
    assert beta.b < 0 < alpha.a
    assert alpha.a > capv.b, "bracket must exceed cap"
    print("q+t =", q+t, " alpha/cap lower ratio =", mp.nstr(alpha.a/capv.b, 8))
S0 = 397560349370386783; S1 = 7941964418702608664581
assert br[0][1]+br[0][3] == S0 and br[1][1]+br[1][3] == S1
# H_* > S0/C > 80 log 3
assert (iv.mpf(S0)/C).a > (80*L3).b
print("S0/C =", S0/C, " 80 log3 =", mp.nstr((80*L3).b, 10))
# 12*705/3^80 < 6*164/(3^70-1)
assert Fr(12*705, 3**80) < Fr(6*164, 3**70-1)
# tail: at s=1e21, s/C > 14 log(2s) + log 8460, and s>14C
s = 10**21
lhs = iv.mpf(s)/C; rhs = 14*iv.log(2*s) + iv.log(8460)
assert lhs.a > rhs.b and s > 14*C and S1 > s
print("tail: s/C =", s/C, " 14log(2s)+log8460 <=", mp.nstr(rhs.b, 10))
# upper bases and eta
mu = iv.log(9)/iv.log(8); nu = iv.log(4)/iv.log(3)
assert mu.b < iv.mpf(317)/300 and nu.b < iv.mpf(631)/500 and 3**5 < 2**8
print("mu =", mp.nstr(mu.b, 12), "317/300 margin", mp.nstr(317/300-mu.b, 6))
print("nu =", mp.nstr(nu.b, 12), "631/500 margin", mp.nstr(631/500-nu.b, 6))
# coefficient comparisons used for U < V/2 + 2Q
r1 = (16*iv.log(iv.mpf(9)/8)/(15*iv.log(iv.mpf(4)/3)))
r2 = (16*iv.log(iv.mpf(3)/2)/(15*iv.log(iv.mpf(4)/3)))
assert r1.b < 0.5 and r2.b < 2
print("16/15*log(9/8)/log(4/3) =", mp.nstr(r1.b, 8), " 16/15*log(3/2)/log(4/3) =", mp.nstr(r2.b, 8))
assert 9**32*3**15 < 8**32*4**15 and 3**46 < 2**16*4**30
# log 8 > 2, log 2 > 2/3
assert (3*L2).a > 2 and L2.a > iv.mpf(2)/3
print("all bracket/tail arithmetic confirmed")
