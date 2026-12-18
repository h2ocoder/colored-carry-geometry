"""Independent checks for Pade-height-cap.md section 1 and 2 (auditor's script)."""
from fractions import Fraction as Fr
import mpmath
from mpmath import iv, mp, mpf
mp.dps = 60
iv.dps = 60

def pmul(a, b):
    out = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        if x == 0: continue
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out

def ppow(a, k):
    r = [1]
    for _ in range(k): r = pmul(r, a)
    return r

# coefficient lists, index = exponent
P = [1]
for fac, e in [([-2, 1], 18), ([-3, 1], 26), ([-4, 1], 17), ([-12, 5], 6), ([48, -35, 6], 2)]:
    P = pmul(P, ppow(fac, e))
deg = len(P)-1
print('deg P', deg)
assert deg == 71
# alternation and nonvanishing
assert all(c != 0 for c in P)
assert all((c > 0) == ((deg-j) % 2 == 0) for j, c in enumerate(P))
# 12^34 | coefficients of P(12X): c_j*12^j divisible by 12^34
assert all((c*12**j) % 12**34 == 0 for j, c in enumerate(P))
# sharper: exact 12-adic content
print('P(12X) divisible by 12^34: ok')

def Fpoly(r):
    return pmul([-3, 1], ppow(P, r))

for r in (1, 2, 3):
    Fp = Fpoly(r); N = 34*r; d = 37*r+1
    dg = len(Fp)-1
    assert dg == 71*r+1
    assert all(c != 0 for c in Fp)
    assert all((c > 0) == ((dg-j) % 2 == 0) for j, c in enumerate(Fp))
    assert all((c*12**j) % 12**N == 0 for j, c in enumerate(Fp))
    assert max(abs(j-N) for j in range(dg+1)) == d
    A = Fp[N]
    assert (A > 0) == ((37*r+1) % 2 == 0)
    # exact integrality check of I_{u,v} - L_d A ln(v/u)
    from math import lcm
    Ld = 1
    for k in range(1, d+1): Ld = lcm(Ld, k)
    for (u, v) in [(2, 3), (3, 4)]:
        z = Fr(0)
        for j, c in enumerate(Fp):
            if j == N: continue
            k = j-N
            z += Fr(c*Ld, k)*(Fr(v)**k - Fr(u)**k)
        assert z.denominator == 1
    # sign of I: numerical integration
    mp.dps = 30
    Pf = lambda x: (x-2)**18*(x-3)**26*(x-4)**17*(5*x-12)**6*(6*x*x-35*x+48)**2
    f = lambda x: (x-3)*Pf(x)**r*x**(-N-1)
    I23 = mpmath.quad(f, [2, 3]); I34 = mpmath.quad(f, [3, 4])
    assert (I23 > 0) == ((r+1) % 2 == 0) and (I34 > 0) == (r % 2 == 0)
    mp.dps = 60
print('F(X) structure, integrality of z_{u,v}, signs: ok for r=1,2,3')

# sup |P|/x^34 on [2,4]: numerical max and rigorous interval enclosure
def W(x):
    return abs((x-2)**18*(x-3)**26*(x-4)**17*(5*x-12)**6*(6*x*x-35*x+48)**2)/x**34
mp.dps = 40
best = max((W(mpf(2)+mpf(k)/20000), k) for k in range(40001))
xs = mpf(2)+mpf(best[1])/20000
xm = mpmath.findroot(lambda x: mpmath.diff(lambda t: mpmath.log(W(t)), x), xs)
print('numerical sup |P|/x^34 ~', mpmath.nstr(W(xm), 12), 'at x =', mpmath.nstr(xm, 10))
print('ln sup =', mpmath.nstr(mpmath.log(W(xm)), 12), ' ln(34e-25)=', mpmath.nstr(mpmath.log(mpf(34)*mpf(10)**-25), 12))
# rigorous: adaptive interval arithmetic (bisection until the enclosure is below the bound)
iv.dps = 30
bound = mpf(34)*mpf(10)**-25
def encl(a, b):
    X = iv.mpf([a, b])
    Q2 = 6*(X-mpf(35)/12)**2 - mpf(73)/24
    Q = 6*X*X-35*X+48
    lo = max(Q.a, Q2.a); hi = min(Q.b, Q2.b)
    Qabs = max(abs(lo), abs(hi))
    return (abs(X-2)**18*abs(X-3)**26*abs(X-4)**17*abs(5*X-12)**6).b*Qabs**2/(X.a)**34
stack = [(mpf(2)+mpf(i)/1024, mpf(2)+mpf(i+1)/1024) for i in range(2048)]
worst = 0; pieces = 0
while stack:
    a, b = stack.pop()
    val = encl(a, b)
    if val < bound:
        pieces += 1; worst = max(worst, val)
    else:
        assert b-a > mpf(2)**-40, (a, b)
        m = (a+b)/2; stack += [(a, m), (m, b)]
print('pieces used', pieces)
print('rigorous adaptive enclosure: max upper bound', mpmath.nstr(worst, 10), '< 34e-25')

mp.dps = 60
t = Fr(13, 5)
coef = (t+2)**18*(t+3)**26*(t+4)**17*(5*t+12)**6*(6*t*t+35*t+48)**2/t**34
lc = mpmath.log(mpf(coef.numerator))-mpmath.log(mpf(coef.denominator))
print('ln |P(-13/5)|/(13/5)^34 =', mpmath.nstr(lc, 15), ' vs 139-37*1.007 =', 139-37*1.007, 'margin', mpmath.nstr(139-37*mpf('1.007')-lc, 6))
assert lc < 139-37*mpf('1.007')
e1 = mpmath.log(mpf(34)*mpf(10)**-25)+37*mpf('1.007')
print('ln(34e-25)+37*1.007 =', mpmath.nstr(e1, 12), '(< -16.77, margin', mpmath.nstr(-mpf('16.77')-e1, 6), ')')
assert e1 < -mpf('16.77')
print('ln(13/5+3)+1.007 =', mpmath.nstr(mpmath.log(mpf('5.6'))+mpf('1.007'), 10))
print('exp(1.007-2) =', mpmath.nstr(mpmath.exp(mpf('1.007')-2), 10), '(< 1/2)')
# final exponent: need (139 r + 4) < 8.35 ln n for r < (ln n+2)/16.77+1, ln n > 4096 ln 2
lnn0 = 4096*mpmath.log(2)
print('4096 ln 2 =', mpmath.nstr(lnn0, 10))
val = 139*(1/mpf('16.77')+(1+2/mpf('16.77'))/lnn0)+4/lnn0
print('exponent bound at ln n = 4096 ln2:', mpmath.nstr(val, 10), 'vs 8.35')
# smallest ln n at which the claim's final step works
lnmin = (139*(1+2/mpf('16.77'))+4)/(mpf('8.35')-139/mpf('16.77'))
print('final step works for ln n >', mpmath.nstr(lnmin, 8))
# minimal d
import math
rmin = math.ceil((float(lnn0)+2)/16.77)
print('r_min =', rmin, 'd_min =', 37*rmin+1)

# psi(d)/d for 6200 <= d < 20000, and beyond to 2*10^6 (evidence only)
Nmax = 2_000_001
sieve = bytearray([1])*(Nmax)
sieve[0] = sieve[1] = 0
for p in range(2, int(Nmax**0.5)+1):
    if sieve[p]:
        sieve[p*p::p] = bytearray(len(sieve[p*p::p]))
import math
lnp = [0.0]*Nmax
for p in range(2, Nmax):
    if sieve[p]:
        lp = math.log(p); q = p
        while q < Nmax:
            lnp[q] = lp; q *= p
psi = 0.0; worst1 = 0; worst1d = 0; worst2 = 0; worst2d = 0
for dd in range(1, Nmax):
    psi += lnp[dd]
    if 6200 <= dd < 20000 and psi/dd > worst1: worst1, worst1d = psi/dd, dd
    if dd >= 20000 and psi/dd > worst2: worst2, worst2d = psi/dd, dd
print('max psi(d)/d on [6200,20000):', worst1, 'at', worst1d)
print('max psi(d)/d on [20000,2e6]:', worst2, 'at', worst2d, '(float evidence)')
