"""Offsets B (intercept/slope) of the bare words O A^p S A^(b-p) H, 0<=p<=b<=4 (Drop-middle-interval §2, used by Drop-phase-lock §2)."""
from fractions import Fraction as Fr
def aff(word):
    a, c = Fr(1), Fr(0)
    for bit in word:
        a, c = (3*a/2, (3*c+1)/2) if bit == '1' else (a/2, c/2)
    return a, c
best = max((aff('11'+'110'*p+'1'+'110'*(b-p)+'1000')[1]/aff('11'+'110'*p+'1'+'110'*(b-p)+'1000')[0], b, p) for b in range(5) for p in range(b+1))
K = 5-4*Fr(8, 9)**5
print('max offset', float(best[0]), 'at b,p =', best[1:], ' K0 =', float(5*K/9), best[0] == 5*K/9)
