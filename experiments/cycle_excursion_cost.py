"""Integer certificate for research/Cycle-excursion-cost.md. Python 3.10+."""
from fractions import Fraction as F
from math import gcd, isqrt
from bisect import bisect_left
from cycle_product_band import log_bounds

D = 4096
Q = 10**14
G = 665
H = 128
BLOCK = 1 << 20
DELTA = F(1, 125)
BLO, BHI = F(58496, 100000), F(58497, 100000)


def ceildiv(x,y):
    return -((-x)//y)


def tables():
    # Rounded bounds on Q*2**(j/D).
    lo, hi = [Q], [Q]
    a = b = 2*Q
    for _ in range(D.bit_length()-1):
        a = isqrt(Q*a)
        b = isqrt(Q*b)+1
    assert 1 << (D.bit_length()-1) == D
    for _ in range(12*D):
        lo.append(lo[-1]*a//Q)
        hi.append(ceildiv(hi[-1]*b, Q))
    return lo, hi


LO, HI = tables()


def exp_upper(j):
    """Q times 2**(j/D), rounded up."""
    return HI[j] if j >= 0 else ceildiv(Q*Q, LO[-j])


def log_upper(x):
    """D times log2(x/Q), rounded up. Here x>=Q."""
    assert Q <= x <= LO[-1]
    return bisect_left(LO, x)


def cost(c, lower, lam, b, mode):
    # All costs and exponent rewards in units 1/D. b is scaled by ten.
    def weight(y):
        if mode == 'loss':
            penalty = (lower*((1 << y)-1)) >> y
        else:
            penalty = D*int(y >= 2 or (y == 1 and lower))
        return exp_upper(ceildiv(4*D, 5)*int(y >= 2)-lam*penalty)
    row = best = 0
    for y in range(11):
        row = ceildiv(row*10, b)+weight(y)
        if y >= c:
            best = max(best, row)
    # Subsequent terms are bounded by a geometric sum.
    best = max(best, ceildiv(b*weight(10), b-10))
    if c:
        best = ceildiv(best*b, 10)
    return log_upper(best)


def average(lam, b, mode='loss', num=0):
    total = 0
    for j in range(G):
        l = max(F(0), F(j, G)-F(1, 10000))
        h = min(F(1), F(j+1, G)+F(1, 10000))
        amb = l <= DELTA or h >= 1-DELTA or (
            l <= BHI+DELTA and h >= BLO-DELTA)
        if mode == 'loss':
            upper = 1 if l <= DELTA else min(1, h+DELTA)
            p = ceildiv(upper.numerator*D, upper.denominator)
            lower = Q*D//HI[p]
        else:
            # A label 1 is penalized only if the entire prediction arc
            # lies above the target threshold and does not wrap.
            p = int(max(0, l-DELTA)*D)
            lower = int(h+DELTA < 1 and 200*LO[p] > num*Q)
        c = int(l <= BHI)
        base = cost(c, lower, lam, b, mode)
        if l <= BHI and h >= BLO:
            base = max(base, cost(0, lower, lam, b, mode))
        total += base+D*int(amb)
    return F(total, D*G)+F(7, BLOCK)


def base_checks():
    a,b = log_bounds(5, 128)
    c,d = log_bounds(3, 128)
    assert F(c,1 << 127) > F(693,1000) and F(d,1 << 127)<F(7,10)
    assert BLO < F(a,d) < F(b,c) < BHI
    assert gcd(389,G)==1 and F(389,G)<F(a,d)
    assert (G-1)*(F(b,c)-F(389,G)+F(1,1 << 72)) < F(1,10000)
    assert F(1,H)+F(BLOCK,1 << 72)<DELTA
    assert 4*F(7,10)*DELTA<F(1,40)
    assert 80*3**40 < 1 << 71
    assert (80*3**40)**5 > (4115**5)*(1 << (7*41))
    assert 3**5 > 2**7
    assert 3**21000 > 1 << 32781 and 7*21000 < 10*16384
    assert (1+F(1,10000))*(F(500,693)+F(1,2*G)) < F(723,1000)
    assert F(1,10)*41 > F(1000,693)



if __name__ == '__main__':
    base_checks()
    # target times 100 (zero for reciprocal loss), lambda, 10*b,
    # upper mean cost times 100000, lower mean penalty times 1000
    for num, lam, b, cap, target in [
        (0, 7, 14, 19224, 44),
        (200, 3, 14, 18887, 105),
        (210, 3, 14, 26170, 81),
        (220, 4, 13, 26851, 59),
        (225, 4, 13, 30453, 50),
        (230, 4, 13, 33891, 41),
        (235, 4, 13, 37330, 32),
        (240, 4, 13, 40605, 24),
        (245, 4, 13, 43880, 16),
        (250, 5, 13, 45580, 9),
    ]:
        bound = F(cap,100000)
        assert average(lam,b,'loss' if not num else 'high',num) < bound
        assert F(7,10)-F(8,41)-bound > lam*F(target,1000)
        print(num, bound, F(target,1000))
    assert F(723-44,2079) < F(327,1000)
