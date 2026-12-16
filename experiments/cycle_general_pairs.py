"""Exact finite application of the local matrix in cycle_pair_matrix.cpp."""
from bisect import bisect_right
from fractions import Fraction as F
from functools import lru_cache

from cycle_phase_pair import P, Q, preliminary, threshold, words
from cycle_phase_refine import K, TRIM, cube_upper, min_bound, occupancy

EPS = 1497
COST = F(5000, 219)*F(7, 72)


@lru_cache(None)
def positions(n):
    return sorted(i*Q % P for i in range(n))


def marked(start, n, lo):
    """Number of eligible positions among start, ..., start+n-1."""
    xs = positions(n)
    last = (lo-start*Q) % P
    first = last-(EPS*P+9999)//10000
    return (bisect_right(xs, last) - bisect_right(xs, first % P)
            + (n if first < 0 else 0))


def focused(M, n, b, j):
    """The interval test of cycle_phase_refine with a new reverse cost."""
    a, c = n-b, b+j
    assert min(a, c, b) > 0 and n+c+1 <= 20000
    cuts = sorted([i*Q % P for i in range(-a-c, b+1)]+[P])
    for x, y in zip(cuts, cuts[1:]):
        lo, hi = x+TRIM, y-TRIM
        if 50000*(hi-lo) <= P:
            continue
        if any(((lo-i*Q) % P)*10000 < EPS*P for i in (-a-c, -a, 0, b)):
            continue
        v, w = (lo+a*Q)//P, -((lo-b*Q)//P)
        r = (lo+(a+c)*Q)//P-v
        A, B = 2*c-r, r-c
        g = marked(1-a-c, c-1, lo)
        h = marked(1-a, n-1, lo)
        assert 0 <= g <= min(A, B)
        assert 0 <= h <= min(2*n-v-w, v+w-n)
        V = words(n, v+w)
        num = V**2 * 8**A * 27**B * COST.numerator**g * 16**h
        den = 3**A * 7**B * COST.denominator**g * 9**h
        err = (15*a << (a+v))//16
        limit = threshold(1 << (n+v+w), 3**(v+r), err)
        xnum, xden = 812*M*(2*P+hi), 2000*P*P
        width = min(hi-lo, ((limit << (b+w))*xden-1)//xnum)
        if width*50000 <= P:
            continue
        X = width*xnum//xden
        D = X >> (b+w)
        assert D < limit
        T = 1+X//3**(v+r)
        U = 1+2*D//3**v
        loss = occupancy(n+c+1, (10000*width+P-1)//P)
        z = F(width*50000-P, Q*50000)-F(loss, K)
        if z > 0:
            yield cube_upper(T*U*num*z.denominator**3 //
                             (den*z.numerator**3))-1


def check():
    preliminary()
    assert 425**10000 * 2**(EPS-1) < 400**10000 * 3**(EPS-1)
    assert 20000*(F(Q, P*(P+1))+F(2, 1 << 71))+F(2, 10**12) < F(TRIM, P)
    assert F(TRIM, P) < F(1, 10000)
    s = 1 << 2100
    for i in range(1, 501):
        M = min_bound(s)
        n0 = (M.bit_length()-8)*P//(P+Q)
        b0 = n0//2+2
        # The search parameters only affect the existence of a witness.
        new = min(focused(M, n0, b0, 0), default=s)
        if new >= s:
            new = min((x for n in range(n0-2,n0+3)
                       for b in range(b0-2,b0+3)
                       for j in (0,1,-1) for x in focused(M,n,b,j)), default=s)
        assert 0 < new < s
        s = new
        if s < 1 << 214:
            print("R=4.25, updates", i, "final period upper bound", s)
            return
    raise AssertionError("period cutoff")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    check()
