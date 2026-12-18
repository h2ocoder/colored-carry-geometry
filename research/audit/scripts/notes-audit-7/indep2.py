# Independent: for a<=A, all beta with 0.3<theta<3.03, every convergent (no remainder filter),
# every v allowed by clocks, apply exact necessary conditions; list survivors of the size test.
import sys
from math import gcd
A = int(sys.argv[1])
def cf_convergents(P, Q):
    # yields (p, q) convergents of P/Q
    p0, q0, p1, q1 = 0, 1, 1, 0
    a, b = P, Q
    while b:
        x, rem = divmod(a, b)
        p0, q0, p1, q1 = p1, q1, x*p1 + p0, x*q1 + q0
        yield p1, q1
        a, b = b, rem
surv = []
nfr = 0
for a in range(3, A+1):
    P = 3**a
    for beta in range(1, 2*a+5):
        Q = 2**beta
        if not (P < 4*Q and Q < 4*P): continue
        # clocks
        vs = [v for v in range(1, a) if (a - v) >= 2 and (beta - a - v) >= 1 and (a - v) >= 2*(beta - a - v)]
        if not vs: continue
        nfr += 1
        for h, k in cf_convergents(P, Q):
            Dl = h*Q - k*P
            if Dl == 0 or h < 5 or k < 5 or gcd(h*k, 6) != 1 or not (h < 3*k and k < 3*h): continue
            assert gcd(h, k) == 1
            tmin = 5 if Dl > 0 else 1
            for v in vs:
                S = a - v; r = beta - a - v
                N, D = 3**S, 2**(S+r)
                if max(h, k)*abs(Dl)*tmin <= N - D:
                    surv.append((a, beta, S, r, v, h, k, Dl))
print('fractions', nfr, 'survivors', len(surv))
for s in sorted(surv): print(s)
