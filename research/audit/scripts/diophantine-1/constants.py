"""Independent interval check of every numerical inequality in Signed-pade.md sec 4-5
and Period-thinning.md sec 5.  Uses mpmath interval arithmetic (outward rounding)."""
from mpmath import iv, mp
from fractions import Fraction as Q
iv.dps = 50

def I(x):
    if isinstance(x, Q):
        return iv.mpf(x.numerator) / iv.mpf(x.denominator)
    return iv.mpf(x)

def show(name, lhs, rhs):
    """check lhs < rhs rigorously, print margin"""
    ok = lhs.b < rhs.a
    print(f"{name:60s} lhs<= {mp.nstr(lhs.b,12):>18s} rhs>= {mp.nstr(rhs.a,12):>14s} margin {mp.nstr((rhs.a-lhs.b),4):>10s} {'OK' if ok else 'FAIL'}")
    assert ok

ln = iv.log
ln2 = ln(I(2)); delta = I(Q('0.00397448'))
# identities
assert 3675*3650*3626 == 8103*2450**2
assert Q(3625*3600*3576, 2400**2) == Q('8101.875')
assert 2*28*30*35*35*40*42 == 70**2*840**2
print("ln n lower bound for n>2^4096:", mp.nstr((4096*ln2).a, 12))
show("4096 ln2 > 2838", I(2838), 4096*ln2)
print("== Signed-pade sec 4 (C=1.0101, decay 2.814, growth 11.714) ==")
C = I(Q('1.0101'))
show("2C+ln2+ln(delta) < -2.814", 2*C+ln2+ln(delta), I(Q('-2.814')))
show("C+ln(70*7*49/1176) < 4.1", C+ln(I(70*7*49)/1176), I(Q('4.1')))
show("n exp(4.1-5) < 1/2  (ln 2 < 0.9)", ln2, I(Q('0.9')))
show("2C+ln2+ln8103 < 11.714", 2*C+ln2+ln(I(8103)), I(Q('11.714')))
show("C+ln(70*53) < 9.3", C+ln(I(70*53)), I(Q('9.3')))
show("9.3+ln2 < 10", I(Q('9.3'))+ln2, I(10))
g, dcy = I(Q('11.714')), I(Q('2.814'))
show("final exponent (ln n = 2838) < 4.18", g/dcy + (10+g*(1+5/dcy))/2838, I(Q('4.18')))
show("(3675-25)/70 < 53", I(3650)/70, I(53))
print("== Signed-pade sec 5 (C=1.00135, decay 2.832, growth 11.6958) ==")
show("10^6 ln2 > 693147", I(693147), 10**6*ln2)
import math
k0 = math.ceil(Q(693152)/Q('2.832')); print("k_min =", k0, " d_min=2k+1 =", 2*k0+1)
c = I(Q('1.00135'))
show("0.94/sqrt(488000) < 0.00135", I(Q('0.94'))/iv.sqrt(I(488000)), I(Q('0.00135')))
show("2c+ln2+ln(delta) < -2.832", 2*c+ln2+ln(delta), I(Q('-2.832')))
show("c+ln(70*7*49/1176) < 4.1", c+ln(I(70*7*49)/1176), I(Q('4.1')))
show("2c+ln2+ln8101.875 < 11.6958", 2*c+ln2+ln(I(Q('8101.875'))), I(Q('11.6958')))
show("c+ln(70*53) < 9.3", c+ln(I(70*53)), I(Q('9.3')))
g, dcy = I(Q('11.6958')), I(Q('2.832'))
show("final exponent (ln n = 693147) < 4.13", g/dcy + (10+g*(1+5/dcy))/693147, I(Q('4.13')))
print("   asymptotic exponent growth/decay =", mp.nstr((g/dcy).b, 12))
print("== Period-thinning sec 5 (extra factor y-100, T=70 2^k L_{2k+3}, k=ceil((ln n+12)/2.832)) ==")
k1 = math.ceil(Q(693159)/Q('2.832')); print("k_min =", k1, " 2k+3 =", 2*k1+3)
show("ln100+ln(70*7*49/1176)+3c < 11", ln(I(100))+ln(I(70*7*49)/1176)+3*c, I(11))
show("n exp(11-12) < 1/2", ln2, I(1))
show("ln(70*53*3525)+3c < 20", ln(I(70*53*3525))+3*c, I(20))
show("(3625-25)*3525/70 < 53*3525 (trivial)", I(3600)/70, I(53))
show("20+ln2 < 21", I(20)+ln2, I(21))
show("final exponent (ln n = 693147) < 4.13", g/dcy + (21+g*(1+12/dcy))/693147, I(Q('4.13')))
# Sharper: what does the argument actually give? (uses true constants, not rounded ones)
print("== Unrounded constants ==")
print(" sec4 decay  -(2C+ln2+ln delta) =", mp.nstr(-(2*C+ln2+ln(delta)).b, 10))
print(" sec4 growth  2C+ln2+ln 8103     =", mp.nstr((2*C+ln2+ln(I(8103))).b, 10))
print(" sec5 decay                      =", mp.nstr(-(2*c+ln2+ln(delta)).b, 10))
print(" sec5 growth                     =", mp.nstr((2*c+ln2+ln(I(Q('8101.875')))).b, 10))
