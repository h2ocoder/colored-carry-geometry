"""Independent exact check of Signed-pade sec 1-3 (and the y-100 variant of Period-thinning sec 5)
for small k: partial fractions computed by polynomial division (not by the checker's route),
exact integration, integrality with T, and comparison with high-precision quadrature."""
from fractions import Fraction as Q
from math import lcm, comb
import mpmath as m
m.mp.dps = 60

def pmul(a, b):
    r = [0]*(len(a)+len(b)-1)
    for i, u in enumerate(a):
        if u:
            for j, v in enumerate(b):
                r[i+j] += u*v
    return r
def padd(a, b):
    n = max(len(a), len(b)); return [(a[i] if i < len(a) else 0)+(b[i] if i < len(b) else 0) for i in range(n)]
def ppow(a, e):
    r = [1]
    for _ in range(e): r = pmul(r, a)
    return r
def peval(a, x): return sum(c*x**i for i, c in enumerate(a))
def trim(a):
    while len(a) > 1 and a[-1] == 0: a = a[:-1]
    return a

y = [1225, -70, 1]            # (x-35)^2
z = [0, 70, -1]               # x(70-x)
def ypoly(const): return [1225-const, -70, 1]

def run(k, extra100):
    c = 25 if k % 2 == 0 else 49
    d = 2*k+1
    num = pmul(ypoly(c), ppow(pmul(pmul(y, ypoly(25)), ypoly(49)), k))
    if extra100: num = pmul(num, ypoly(100))
    # principal part at 0: Laurent coefficients of num/(x^d (70-x)^d); series of (70-x)^{-d}
    ser = [Q(comb(d-1+j, j), 70**(d+j)) for j in range(d)]
    prod = [Q(0)]*d
    for i in range(d):
        for j in range(d-i):
            prod[i+j] += num[i]*ser[j] if i < len(num) else 0
    A = {ell: prod[d-ell] for ell in range(1, d+1)}
    # P * z^d = num - sum_ell A_ell (x^{d-ell}(70-x)^d + x^d (70-x)^{d-ell})
    rhs = [Q(v) for v in num]
    om = [70, -1]
    for ell in range(1, d+1):
        t1 = pmul([0]*(d-ell)+[1], ppow(om, d))
        t2 = pmul([0]*d+[1], ppow(om, d-ell))
        rhs = padd(rhs, [-A[ell]*v for v in padd(t1, t2)])
    rhs = trim(rhs)
    # divide by z^d exactly
    zd = ppow(z, d)
    # long division
    R = list(rhs); P = [Q(0)]*max(1, len(R)-len(zd)+1)
    for i in range(len(R)-len(zd), -1, -1):
        q = Q(R[i+len(zd)-1], zd[-1]); P[i] = q
        for j, v in enumerate(zd): R[i+j] -= q*v
    assert all(v == 0 for v in R), "partial fraction identity fails"
    P = trim(P)
    degP = len(P)-1
    assert all(v.denominator == 1 for v in P), "P not integral"
    # symmetry check: P(70-x) == P(x) at a few points
    assert all(peval(P, Q(t)) == peval(P, Q(70-t)) for t in (1, 3, 17))
    Lsize = 2*k+3 if extra100 else d
    T = 70 * 2**k * lcm(*range(1, Lsize+1))
    def ratpart(a, b):
        s = sum(Q(cf, i+1)*(Q(b)**(i+1)-Q(a)**(i+1)) for i, cf in enumerate(P))
        for ell in range(2, d+1):
            # int x^-l = x^{1-l}/(1-l); int (70-x)^-l = (70-x)^{1-l}/(l-1)
            s += A[ell]*((Q(b)**(1-ell)-Q(a)**(1-ell))/(1-ell) + (Q(70-b)**(1-ell)-Q(70-a)**(1-ell))/(ell-1))
        return s
    Rm, Rp = ratpart(35, 40), ratpart(40, 42)
    ints = [(T*A[1]).denominator, (T*Rm).denominator, (T*Rp).denominator]
    assert ints == [1, 1, 1], ints
    # Is the factor 2^k needed?  report the minimal denominator actually occurring
    from math import gcd
    need = lcm(A[1].denominator, Rm.denominator, Rp.denominator)
    # check A_ell scaling claim
    for ell in range(1, d+1):
        assert (70*2**k*A[ell]/Q(840)**(ell-1)).denominator == 1
    # numerical integrals
    def F(x):
        yy = (x-35)**2
        v = (yy-c)*(yy*(yy-25)*(yy-49))**k/(x*(70-x))**d
        return v*(yy-100) if extra100 else v
    Jm = m.quad(F, [35, 40]); Jp = m.quad(F, [40, 42])
    A1 = m.mpf(A[1].numerator)/A[1].denominator
    errm = Jm - (A1*m.log(m.mpf(4)/3) + m.mpf(Rm.numerator)/Rm.denominator)
    errp = Jp - (A1*m.log(m.mpf(9)/8) + m.mpf(Rp.numerator)/Rp.denominator)
    rel = max(abs(errm), abs(errp))/max(abs(A1), 1)
    assert rel < m.mpf(10)**-40, rel
    # residue formula of sec 3 (t-variable), exact
    co = [Q(1)]
    for j in range(1, 2*k+1): co.append(co[-1]*(k-Q(1, 2)-j+1)/j)   # (1+t)^{k-1/2}
    lins = [[1200, 1225]]*k + [[1176, 1225]]*k + [[1225-c, 1225]] + ([[1125, 1225]] if extra100 else [])
    for l in lins: co = pmul(co, l)
    assert co[2*k]/(70*1225**k) == A[1], "residue formula mismatch"
    maj = Q(3625-c, 70)*Q('8101.875')**k*(3525 if extra100 else 1)
    maj2 = Q(3675-c, 70)*8103**k*(Q(1125+2450) if extra100 else 1)
    delta = Q('0.00397448')
    jb = Q(49*(100 if extra100 else 1), 1176)*m.mpf(delta.numerator)/delta.denominator**1
    jb = (m.mpf(49*(100 if extra100 else 1))/1176)*(m.mpf(397448)/10**8)**k
    sgn_ok = (Jm < 0 < Jp) if not extra100 else (Jp < 0 < Jm)
    print(f"k={k:2d} c={c} y-100={extra100!s:5s} degP={degP:2d} A1>0:{A[1]>0} A1<=maj(t0=2400/1225):{A[1]<=maj} "
          f"A1<=maj(t0=2):{A[1]<=maj2} A1/8103^k={float(A[1]/8103**k):.3e} "
          f"J-={m.nstr(Jm,5)} J+={m.nstr(Jp,5)} signs_ok={sgn_ok} |J-|/5,|J+|/2 <= bound: "
          f"{abs(Jm)/5 <= jb and abs(Jp)/2 <= jb} minDen|T:{T % need == 0} T/need={T//need}")
    assert A[1] > 0 and A[1] <= maj and A[1] <= maj2 and sgn_ok and abs(Jm)/5 <= jb and abs(Jp)/2 <= jb
    assert degP <= (2*k+2 if extra100 else 2*k)
    return T, A[1], Rm, Rp, Jm, Jp

def toy(k, extra100):
    """sign argument on actual (n,s): N = I - T A1 lambda must be an integer of the predicted sign."""
    T, A1, Rm, Rp, Jm, Jp = run(k, extra100)
    p = m.log(2)/m.log(3)
    cnt = 0
    for n in range(2, 400):
        for s in range(n//2+1, -(-2*n//3)):
            if 3*s >= 2*n or 2*s <= n: continue
            lam = n*m.log(2) - s*m.log(3)
            if (lam > 0) == extra100: continue   # positive case uses base kernel, negative uses y-100
            Ival = T*((2*n-3*s)*Jm + (n-2*s)*Jp)
            N = Ival - T*A1*lam
            exact = T*((2*n-3*s)*Rm + (n-2*s)*Rp)
            assert exact.denominator == 1 and abs(N - exact) < m.mpf(10)**-20
            assert (exact < 0) if not extra100 else (exact > 0)
            cnt += 1
    print(f"   toy (n<400) sign test k={k} y-100={extra100}: {cnt} pairs, integer N has predicted sign")

for k in range(1, 11):
    run(k, False)
for k in range(1, 9):
    run(k, True)
toy(4, False); toy(5, False); toy(4, True); toy(5, True)
