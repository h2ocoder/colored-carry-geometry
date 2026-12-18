"""Independent checks of Drop-reset-height.md section 1 (auditor script).

1. Structure of P: degree, roots, strict sign alternation of coefficients of
   P^k for k=1,3,5; valuation claims v2(c_i)>=94k-2i, v3(c_i)>=47k-i.
2. Integrality: for k=1,3 and several (j,l), compute the rational part
   R = S - c_{d-e} Lambda exactly and check L*R is an integer, and that the
   log part of S is exactly c_{d-e}*(l ln2 - j ln3) (coefficient bookkeeping).
3. Exact check of E^219 C^20 < 1 and of A|P(-r)|/r^47 < C.
4. Adaptive-bisection rigorous bound A*max_{[2,4]}|P|/x^47 < E (different
   subdivision from the repository checker).
5. High-precision (mpmath) values of the true maxima, for margins.
"""
from fractions import Fraction as F
from math import gcd
import sys

sys.setrecursionlimit(10000)

FACT = [((1, -2), 26), ((1, -3), 37), ((1, -4), 24), ((5, -12), 8)]
QUAD = ((6, -35, 48), 2)


def pmul(a, b):
    r = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                r[i+j] += x*y
    return r


def ppow(a, n):
    r = [1]
    for _ in range(n):
        r = pmul(r, a)
    return r


def Ppoly():
    r = [1]
    for (a, b), e in FACT:
        r = pmul(r, ppow([b, a], e))
    (a, b, c), e = QUAD
    r = pmul(r, ppow([c, b, a], e))
    return r  # coefficients, index = power


def Pval(x):
    return ((x-2)**26*(x-3)**37*(x-4)**24*(5*x-12)**8*(6*x*x-35*x+48)**2)


def v(n, p):
    if n == 0:
        return 10**9
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def lcm_upto(n):
    L = 1
    for i in range(1, n+1):
        L = L*i//gcd(L, i)
    return L


def structure():
    P1 = Ppoly()
    assert len(P1)-1 == 99
    for k in (1, 3, 5):
        c = ppow(P1, k) if k > 1 else P1
        deg = 99*k
        assert len(c)-1 == deg
        for i, ci in enumerate(c):
            assert ci != 0
            assert (ci > 0) == ((deg-i) % 2 == 0), (k, i)
            if 94*k-2*i > 0:
                assert v(ci, 2) >= 94*k-2*i, (k, i)
            if 47*k-i > 0:
                assert v(ci, 3) >= 47*k-i, (k, i)
        d = 47*k
        for e in (0, 1):
            # sign of c_{d-e}: positive iff e=0
            assert (c[d-e] > 0) == (e == 0)
    print("structure: degree 99, all c_i nonzero, strictly alternating, "
          "valuations OK for k=1,3,5")
    # roots of quadratic
    disc = 35*35-4*6*48
    print("quadratic discriminant", disc, "(positive: two real roots)")
    return P1


def integrality(P1):
    """For k in (1,3) and (j,l) examples, compute rational part of S."""
    count = 0
    for k in (1, 3):
        c = ppow(P1, k) if k > 1 else P1
        d = 47*k
        L = lcm_upto(52*k+1)
        for (j, l) in [(5, 8), (12, 19), (41, 65), (53, 84), (7, 13), (100, 159), (100, 158)]:
            assert j < l < 2*j
            import math
            Lam = l*math.log(2)-j*math.log(3)
            e = 1 if Lam > 0 else 0
            # antiderivative of x^{e} P^k / x^{d+1} = sum c_i x^{i+e-d-1}
            # rational part of int_a^{a+1}
            def ratpart(a):
                tot = F(0)
                for i, ci in enumerate(c):
                    t = i+e-d
                    if t == 0:
                        continue
                    tot += ci*(F(a+1)**t-F(a)**t)/t
                return tot
            R = (l-2*j)*ratpart(2)+(l-j)*ratpart(3)
            # log part coefficient: c_{d-e}[(l-2j)ln(3/2)+(l-j)ln(4/3)]
            # = c_{d-e}[(-j) ln3 + l ln2]; check exponents of ln2, ln3
            assert (l-2*j)*(-1)+(l-j)*2 == l and (l-2*j)*1+(l-j)*(-1) == -j
            LR = L*R
            assert LR.denominator == 1, (k, j, l)
            # positivity: S - c Lambda = R must be > 0 (S>0, cLambda<0)
            assert R > 0, (k, j, l)
            count += 1
    print("integrality: L*R integer and R>0 in", count, "exact cases (k=1,3)")


def exact_margins():
    E = F(146, 10**10)
    C = 6*10**85
    assert 146**219*6**20 < 10**490
    assert E**219*C**20 < 1
    A = F(121, 40)**52
    r = F(13, 5)
    val = A*abs(Pval(-r))/r**47
    assert val < C
    print("E^219 C^20 < 1 exact; A|P(-r)|/r^47 =", float(val), "< C =", float(C))
    return A, E


def bisect_check(A, E):
    """Rigorous: on [lo,hi] bound |P(x)|/x^47 by product of endpoint maxima
    of each factor (each factor monotone or convex-abs on the piece) divided
    by lo^47. Split [2,4] at 35/12 so the quadratic is monotone on pieces."""
    target = E/A
    nboxes = [0]

    def fmax_lin(a, b, lo, hi):
        return max(abs(a*lo+b), abs(a*hi+b))

    def bound(lo, hi):
        m = F(1)
        for (a, b), e in FACT:
            m *= fmax_lin(a, b, lo, hi)**e
        (a2, b2, c2), e = QUAD
        q = max(abs(a2*lo*lo+b2*lo+c2), abs(a2*hi*hi+b2*hi+c2))
        m *= q**e
        return m/lo**47

    def rec(lo, hi, depth):
        bnd = bound(lo, hi)
        if bnd < target:
            nboxes[0] += 1
            return
        assert depth < 40, (float(lo), float(hi))
        mid = (lo+hi)/2
        rec(lo, mid, depth+1)
        rec(mid, hi, depth+1)

    v_ = F(35, 12)
    rec(F(2), v_, 0)
    rec(v_, F(4), 0)
    print("adaptive bisection: A*max|P|/x^47 < E certified with", nboxes[0], "boxes")


def mp_values():
    try:
        import mpmath as mp
    except ImportError:
        print("mpmath not available")
        return
    mp.mp.dps = 60
    f = lambda x: abs(Pval(x))/x**47
    A = mp.mpf(121)/40
    A = A**52
    best = (0, 0)
    # coarse scan, then refine around each local max
    N = 20000
    xs = [2+2*mp.mpf(i)/N for i in range(N+1)]
    vals = [f(x) for x in xs]
    locs = [i for i in range(1, N) if vals[i] >= vals[i-1] and vals[i] >= vals[i+1]]
    res = []
    for i in locs:
        try:
            xm = mp.findroot(lambda x: mp.diff(lambda y: mp.log(f(y)), x), xs[i])
        except Exception:
            xm = xs[i]
        res.append((f(xm), xm))
    res.sort(reverse=True)
    M, xm = res[0]
    print("local maxima of |P|/x^47 on [2,4] (value, x):")
    for val, x in res:
        print("   ", mp.nstr(val, 12), "at x =", mp.nstr(x, 12))
    Etrue = A*M
    r = mp.mpf(13)/5
    Ctrue = A*abs(Pval(r*-1))/r**47
    print("A*max =", mp.nstr(Etrue, 12), " vs E = 1.46e-8; ratio E/(A max) =", mp.nstr(mp.mpf('1.46e-8')/Etrue, 8))
    print("A|P(-r)|/r^47 =", mp.nstr(Ctrue, 12), " vs C = 6e85; ratio =", mp.nstr(6*mp.mpf(10)**85/Ctrue, 8))
    E = mp.mpf(146)/10**10
    C = 6*mp.mpf(10)**85
    print("log C/log(1/E) =", mp.nstr(mp.log(C)/mp.log(1/E), 15))
    print("with true values: log Ctrue/log(1/Etrue) =", mp.nstr(mp.log(Ctrue)/mp.log(1/Etrue), 15))
    # best r
    g = lambda rr: mp.log(A*abs(Pval(-rr))/rr**47)
    rbest = mp.findroot(lambda rr: mp.diff(g, rr), r)
    print("optimal r =", mp.nstr(rbest, 10), " giving log C/log(1/Etrue) =",
          mp.nstr(g(rbest)/mp.log(1/Etrue), 12))
    # with lcm constant e instead of 3.025 (asymptotic) -- for information
    for base in (mp.mpf(3), mp.e):
        Ab = base**52
        Eb = Ab*M
        Cb = Ab*abs(Pval(-r))/r**47
        print("with lcm base", mp.nstr(base, 6), ": exponent", mp.nstr(mp.log(Cb)/mp.log(1/Eb), 10))


if __name__ == "__main__":
    P1 = structure()
    integrality(P1)
    A, E = exact_margins()
    bisect_check(A, E)
    mp_values()
