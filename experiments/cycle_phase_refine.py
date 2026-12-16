"""Integer certificate for research/Cycle-phase-refine.md, Python 3.10+."""
from fractions import Fraction as F
from functools import lru_cache

from cycle_four_band import L, W, o, params, upper
from cycle_phase_pair import preliminary, threshold, words
from cycle_product_band import P, Q, continued_fraction

K = 100000
TRIM = 10**6
# Entries are numerator of the height ratio over 100, phase width over
# 10000, current period cutoff in bits, new coarse cutoff in bits.
STAGES = [(425, 1497, 16384, 2100), (420, 1205, 2100, 800),
          (410, 611, 800, 220)]


def cube_upper(value):
    """Strict integer upper bound on the cube root of value."""
    x = 1 << ((value.bit_length()+2)//3)
    while True:
        t = (2*x+value//(x*x))//3
        if t >= x:
            assert x**3 <= value < (x+1)**3
            return x+1
        x = t


@lru_cache(None)
def occupancy(n, eps):
    """Maximal occupancy of a closed arc enlarged by TRIM/P."""
    assert 1 <= n <= 20000 and 0 <= eps < 10000
    xs = sorted((i*Q) % P for i in range(n))
    xs += [x+P for x in xs]
    low = best = 0
    for end, x in enumerate(xs):
        while 10000*(x-xs[low]-TRIM) > eps*P:
            low += 1
        best = max(best, end+1-low)
    return best


def numerator(A, B, g, h):
    # Reverse norm cubed, with cost for g eligible pairs in the past
    # and h in the middle and future combined.
    assert min(A, B, g, h) >= 0
    return (8**A * 27**B * 16**h * 1638**(3*g),
            3**A * 7**B * 9**h * 1000**(3*g))


@lru_cache(None)
def coarse_group(n, eps):
    # params checks all four separation cases in the factor-four proof.
    b = params(n)[0]
    assert 0 < b < n and n+b <= 20000
    A, B = 2*b-o(b)-1, o(b)+1-b
    num, den = numerator(A, B, occupancy(b, eps), occupancy(n, eps))
    return b, cube_upper(W(n)**2 * num // den)


def coarse(M, n, eps):
    H = (4*M+(1 << L(n))-1) >> L(n)
    if H > 10**6:
        return None
    assert H >= 1 and 123*M <= 31*H*(1 << L(n))
    b, group = coarse_group(n, eps)
    z = F(5849, 10000)*(1-4*F(5*eps+1, 50000))-F(4, K)
    assert z > 0
    cost = (n+b)*(F(48, 1 << 20) + F(40, K*z))
    group <<= -(-cost.numerator//cost.denominator)
    return ((H+n+b)*group*z.denominator)//z.numerator


def min_bound(s):
    # upper() uses 3/8. Replace by 0.348 in the phase estimate.
    if s.bit_length() > 700:
        return 4115*s*s
    return 116*(upper(s)+1)//125


def run_stage(R, eps, start, stop):
    assert R**10000 * 2**(eps-1) < 400**10000 * 3**(eps-1)
    M = (1 << 32781) if start == 16384 else min_bound(1 << start)
    for i in range(1, 1000):
        bits = M.bit_length()
        n = ((bits-bits.bit_length()+4)*10000)//27095
        ns = ([n+1] if bits > 2000 else
              range(n-1, n+2) if bits > 650 else range(n-3, n+4))
        s = min(y for r in ns if (y := coarse(M, r, eps)) is not None)
        if i == 1:
            assert s < 1 << 16384
        if s < 1 << stop:
            print("R*100 =", R, "steps", i, "period below 2^", stop, flush=True)
            return
        new = min_bound(s)
        assert 0 < new < M
        M = new
    raise AssertionError("coarse cutoff")


# The triples (n, b, j) are search witnesses, validated below.
CELLS = [
    (158, 80, 1), (153, 78, 0), (147, 75, 1), (143, 73, 0), (139, 71, -1),
    (135, 68, 2), (130, 66, 2), (128, 65, 0), (123, 63, 0), (120, 61, -1),
    (117, 60, -1), (112, 57, 1), (109, 56, 0), (105, 54, 1), (104, 53, 0),
    (100, 51, 1), (97, 49, 2), (94, 48, 2), (94, 48, 0), (91, 47, 0),
    (88, 45, 1), (86, 44, 1), (83, 43, 1), (82, 42, 1), (82, 42, 0),
    (80, 41, 0), (78, 40, 0), (76, 39, 0), (74, 38, 1), (74, 38, -1),
    (72, 37, 0), (70, 36, 1), (70, 36, -1), (68, 35, 0), (66, 34, 1),
    (66, 34, 0), (64, 33, 1), (64, 33, 0), (63, 32, 1), (63, 33, -1),
    (60, 31, 1), (58, 30, 2), (58, 30, 1), (58, 30, 0), (58, 30, -1),
]


def focused_bounds(M, n, b, j):
    eps = 611
    a = n-b
    assert 0 < b < n and 0 < b+j < n+j and n+b+j+1 <= 20000
    cuts = sorted([(i*Q) % P for i in range(-n-j, b+1)]+[P])
    for x, y in zip(cuts, cuts[1:]):
        lo, hi = x+TRIM, y-TRIM
        if 50000*(hi-lo) <= P:
            continue

        def S(i):
            return (i*Q-lo+P-1)//P

        def eligible(i):
            return ((lo-i*Q) % P)*10000 < eps*P

        if any(eligible(i) for i in (-n-j, -a, 0, b)):
            continue
        r, v, w = S(-a)-S(-n-j), -S(-a), S(b)
        g = sum(eligible(i) for i in range(-n-j+1, -a))
        h = sum(eligible(i) for i in range(-a+1, b))
        A, B = 2*(b+j)-r, r-b-j
        num, den = numerator(A, B, g, h)
        num *= (words(a, v)*words(b, w))**2
        err = (15*a << (a+v))//16
        limit = threshold(1 << (n+v+w), 3**(v+r), err)
        xnum = 812*M*(2*P+hi)
        xden = 2000*P*P
        width = min(hi-lo, ((limit << (b+w))*xden-1)//xnum)
        for _ in range(2):
            if width*50000 <= P:
                break
            size = width*xnum//xden
            D = size >> (b+w)
            assert D < limit
            T = 1+size//3**(v+r)
            U = 1+2*D//3**v
            c = occupancy(n+b+j+1, (10000*width+P-1)//P)
            z = F(width*50000-P, Q*50000)-F(c, K)
            if z > 0:
                yield cube_upper(T*U*num*z.denominator**3 //
                                 (den*z.numerator**3))-1
            if T*U == 1:
                break
            next_t = (T-1)*3**(v+r)
            next_u = (((U-1)*3**v+1)//2) << (b+w)
            width = (max(next_t, next_u)*xden-1)//xnum


def run_focused():
    M = min_bound(1 << 220)
    for i, row in enumerate(CELLS, 1):
        s = min(focused_bounds(M, *row))
        if s < 1 << 81:
            print("Focused steps", i, "last upper bound", s, flush=True)
            return
        new = min_bound(s)
        assert 0 < new < M
        M = new
    raise AssertionError("focused cutoff")


def check():
    preliminary()
    continued_fraction()
    assert P*10000 > Q*5849 and 638**3*27 > 7*1000**3
    assert 20000*(F(Q, P*(P+1))+F(2, 1 << 71)) + 2*F(1, 10**12) < F(TRIM, P)
    assert F(TRIM, P) < F(1, 10000)
    assert 2*TRIM < P
    for i in range(1, 20001):
        z = o(i)
        assert (i*Q-z*(P+1))*10**8 > P+1
        assert ((z+1)*P-i*Q)*10**8 > P
    for row in STAGES:
        run_stage(*row)
    run_focused()


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    check()
