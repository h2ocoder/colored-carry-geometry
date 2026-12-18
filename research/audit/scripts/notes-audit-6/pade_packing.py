"""Independent checks of Pade-height-cap.md section 2 and 3 constants (auditor's script)."""
from mpmath import iv, mpf, mp
import mpmath
iv.dps = 50; mp.dps = 50
from fractions import Fraction as Fr
from math import gcd

ln2 = iv.log(2); ln3 = iv.log(3)
p = ln2/ln3
b, q = 10590737, 16785921
assert gcd(b, q) == 1
diff = p - mpf(b)/q
print('|p-b/q|*q^2 in', mpmath.nstr(diff.a*q*q, 8), mpmath.nstr(diff.b*q*q, 8))
assert abs(diff.b) < mpf(1)/q**2 and abs(diff.a) < mpf(1)/q**2
# continued fraction of p to see whether b/q is a convergent
mp.dps = 50
x = mpmath.log(2)/mpmath.log(3)
cf = []; y = x
for _ in range(25):
    a = int(mpmath.floor(y)); cf.append(a); y = 1/(y-a)
h0, h1, k0, k1 = 0, 1, 1, 0
convs = []
for a in cf:
    h0, h1 = h1, a*h1+h0; k0, k1 = k1, a*k1+k0
    convs.append((h1, k1))
print('b/q a convergent of log_3 2:', (b, q) in convs)

Y0 = 4096
# error budget, using ln3>1 dropped as in the note, and also exactly
n0 = mpf(2)**4096
print('4/q =', mpmath.nstr(mpf(4)/q, 6))
tot = mpf(4)/q + 8*q/(3*n0*mpmath.log(3)) + mpf(q)/n0
print('arc error total', mpmath.nstr(tot, 6), '< 1e-6:', tot < mpf('1e-6'))
# l/n and eps bounds at A<=10
for A in ['9.35', '5.235', '5.054323765']:
    Am = mpf(A)
    l = mpmath.ceil(Am*Y0)+6
    print('A', A, 'l at Y=4096:', l, ' 4l/(3n ln3)=', mpmath.nstr(4*l/(3*n0*mpmath.log(3)), 5))

def packing(A, H):
    A = iv.mpf(A); H = iv.mpf(H)
    beta = iv.log(H)/ln3 - 1
    M = A*Y0+8
    rhs = iv.log(4*M)/ln2 + M*(beta+iv.mpf('5e-6')) + iv.mpf('0.001')
    return beta, rhs

for A, H in [('9.35', '3.372'), ('5.235', '3.697'), ('5.054323765', '3.724')]:
    beta, rhs = packing(A, H)
    print('A', A, 'H', H, 'beta in', beta, ' RHS at Y=4096 <=', rhs, ' margin', 4096-rhs.b)
    assert rhs.b < 4096
    # how large could H be at this A?
    lo, hi = mpf(3), mpf(4)
    for _ in range(60):
        mid = (lo+hi)/2
        if packing(A, str(mid))[1].b < 4096: lo = mid
        else: hi = mid
    print('   largest H passing at this A ~', mpmath.nstr(lo, 8))

# monotonicity of RHS/Y for Y >= 4096 (numerical spot check)
mp.dps = 30
for A, H in [('9.35', '3.372')]:
    A = mpf(A); beta = mpmath.log(mpf(H))/mpmath.log(3)-1
    f = lambda Y: (mpf('0.001')+mpmath.log(4*(A*Y+8), 2)+(A*Y+8)*(beta+mpf('5e-6')))/Y
    vals = [f(mpf(Y)) for Y in (4096, 5000, 10**4, 10**6, 10**9)]
    print('RHS/Y samples', [mpmath.nstr(v, 10) for v in vals])
    assert all(vals[i] > vals[i+1] for i in range(len(vals)-1))

# section 3 arithmetic
print('4.235*0.46057 =', 4.235*0.46057, ' 2 ln 3 =', float(2*mpmath.log(3)))
print('ln(4/3) =', float(mpmath.log(mpf(4)/3)), '> 1/9')
# section 2: 16*3+4/3 < 64 etc
assert 16*3+Fr(4, 3) < 64
# H<4 => m >= n/4 from (n-1)/(H-1)
print('ok')
