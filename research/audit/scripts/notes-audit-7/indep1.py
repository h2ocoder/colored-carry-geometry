# Independent checks (own code) for sections 3.2-3.4, 4
from fractions import Fraction as F
from math import gcd, log
import itertools

def carry(w):
    # direct composition of affine maps, first label first: x -> (3^a x + 3^(a-1)-2^(a-1))/2^(a+1)
    N, c, D = 1, 0, 1
    for a in w:
        # new map: (3^a*(N x + c)/D + ca)/2^(a+1) = (3^a N x + 3^a c + ca D)/(D 2^(a+1))
        ca = 3**(a-1) - 2**(a-1)
        N, c, D = 3**a * N, 3**a * c + ca * D, D * 2**(a+1)
    return c

def words(S, r):
    if r == 1:
        if S >= 2: yield (S,)
        return
    for a in range(2, S - 2*(r-1) + 1):
        for rest in words(S-a, r-1):
            yield (a,) + rest

# 1. census of words and pairs for S<=20? do S<=16 independent brute over all v (not just v*)
nwords = 0; npairs = 0
viol = []
best_pos = None; best_neg = None
for S in range(2, 15):
    for r in range(1, S//2+1):
        ws = list(words(S, r)); nwords += len(ws)
        cs = [carry(w) for w in ws]
        N, D = 3**S, 2**(S+r)
        for c in cs:
            assert c % 2 == 1 and c % 3 != 0 and (c + D) % 3 == 0 and (N-D) < 3*c and c <= N-D
        for i, c in enumerate(cs):
            for j, c2 in enumerate(cs):
                if i == j: continue
                npairs += 1
                g = gcd(c, c2); h, k = c2//g, c//g
                assert h >= 5 and k >= 5
                # all v from 1 to generous bound
                vmax = int(1.4095*S + 1.63) + 3
                for v in range(1, vmax+1):
                    Dl = 4**v * D * h - 3**v * N * k
                    if Dl > 0:
                        if best_pos is None or F(Dl, g) < best_pos[0]: best_pos = (F(Dl, g), ws[i], ws[j], v)
                        if Dl <= g: viol.append(('pos', ws[i], ws[j], v, Dl, g))
                    else:
                        if best_neg is None or F(-Dl, g) < best_neg[0]: best_neg = (F(-Dl, g), ws[i], ws[j], v)
                        if -Dl <= g: viol.append(('neg', ws[i], ws[j], v, Dl, g))
print('S<=14 words', nwords, 'ordered pairs', npairs, 'violations', viol)
print('best pos', best_pos, 'best neg', best_neg)
