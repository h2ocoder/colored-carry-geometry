"""Exponent arithmetic of Drop-reset-height sections 2-6 (auditor script),
in high precision (mpmath, 50 digits; all margins reported are >= 1e-4 so
float-level precision is ample), plus the explicit constant in (1)."""
import mpmath as mp
mp.mp.dps = 50
l3 = mp.log(3)/mp.log(2)
g = 2*l3-3
sig = mp.mpf(219)/20
kappa = 13+(4/g-10)*l3
a = 10*l3-13
kappa0 = 3+3*(1/g-2)+l3
d = mp.mpf(77)/400
x = mp.mpf(1067)/100
rows = [
 ("g", g), ("kappa", kappa), ("a", a), ("kappa+a", kappa+a), ("kappa0", kappa0),
 ("x/kappa  (<0.31, sec3)", x/kappa),
 ("(s-x)/(1+s)+x/(kappa+a) (<0.31)", (sig-x)/(1+sig)+x/(kappa+a)),
 ("s/(kappa+a) (<0.30)", sig/(kappa+a)),
 ("4a (>s=10.95, sec4)", 4*a),
 ("8.1/kappa (<0.24, sec5)", mp.mpf('8.1')/kappa),
 ("(s-8.1)/(1+s) (<0.24)", (sig-mp.mpf('8.1'))/(1+sig)),
 ("10 log2(9/4) (>s)", 10*mp.log(mp.mpf(9)/4, 2)),
 ("3.2 log2 10/kappa0 (<0.66)", mp.mpf('3.2')*mp.log(10, 2)/kappa0),
 ("(s-3.2)/(1+s) (<0.66)", (sig-mp.mpf('3.2'))/(1+sig)),
 ("6-1/g (<0.116)", 6-1/g),
 ("3.31 d (<0.64, sec6)", mp.mpf('3.31')*d),
 ("(10.95-3.31)/11.95 (<0.64)", (sig-mp.mpf('3.31'))/(1+sig)),
 ("2.074 d (<0.4, BLS)", mp.mpf('2.074')*d),
 ("(4.12-2.074)/5.12 (<0.4)", (mp.mpf('4.12')-mp.mpf('2.074'))/mp.mpf('5.12')),
 ("3.59/kappa (<0.105)", mp.mpf('3.59')/kappa),
 ("(4.12-3.59)/5.12 (<0.105)", (mp.mpf('4.12')-mp.mpf('3.59'))/mp.mpf('5.12')),
 ("stopping depth coeff 3.31/kappa0 (<=10 needed)", mp.mpf('3.31')/kappa0),
]
for name, val in rows:
    print("%-45s %s" % (name, mp.nstr(val, 10)))


def W(b):
    t = (3*mp.mpf(2)**(3+3*b))**(-d)
    for p in range(b+1):
        t += (1+(p < b))*(mp.mpf(2)**(2+3*p)*mp.mpf(3)**(2*(b-p+1)))**(-d)
    return t


print("W_3 =", mp.nstr(W(3), 10), " W_4 =", mp.nstr(W(4), 10))
th = 6-1/g
print("W_3^theta W_4^(1-theta) at true theta:", mp.nstr(W(3)**th*W(4)**(1-th), 10))
print("1.181^0.116*0.976^0.884 =", mp.nstr(mp.mpf('1.181')**mp.mpf('0.116')*mp.mpf('0.976')**mp.mpf('0.884'), 10))
# contribution per layer: extra-S vs others
for b in (3, 4):
    base = 3+3*b+l3
    others = min(2+3*p+2*(b-p+1)*l3 for p in range(b+1))
    print("b=%d: extra-S log2 modulus %s, min other %s" % (b, mp.nstr(base, 8), mp.nstr(others, 8)))
# Explicit constant in (1): |Lambda| >= 1/(2*3.025*r*C^2*14^sigma') j^-sigma'
E = mp.mpf(146)/10**10
C = 6*mp.mpf(10)**85
sp = mp.log(C)/mp.log(1/E)
const = 1/(2*mp.mpf('3.025')*mp.mpf('2.6')*C**2*mp.mpf(14)**sp)
print("sigma' = log C/log(1/E) =", mp.nstr(sp, 12), "; explicit constant in (1) ~", mp.nstr(const, 6))
