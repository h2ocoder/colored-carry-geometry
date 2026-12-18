"""Exact/interval decisions of every numerical inequality in sections 1-3 and 5, with margins."""
from fractions import Fraction as F
import mpmath as mp
from mpmath import iv

mp.mp.dps = 60
iv.dps = 60

B = F(121, 40)                 # 3.025
A = 128 * B**11
PEAK = F(4023, 10**12)
C = F(5**7 * 6**11 * 7**4, 3**11)


def lg(x):  # mpmath log10 of a Fraction
    return mp.log10(mp.mpf(x.numerator)) - mp.log10(mp.mpf(x.denominator))


print("Test 1: A*4.023e-9 < 1/10 :", A * PEAK < F(1, 10),
      " value =", mp.nstr(mp.mpf((A * PEAK).numerator) / (A * PEAK).denominator, 12),
      " relative margin =", mp.nstr(1 - 10 * mp.mpf((A * PEAK).numerator) / (A * PEAK).denominator, 6))
x = (A * C) ** 50
print("Test 2: (AC)^50 < 10^949 :", x < 10**949, " 50*log10(AC) =", mp.nstr(50 * lg(A * C), 15),
      " margin in log10 =", mp.nstr(949 - 50 * lg(A * C), 6),
      " log10(AC) vs 18.98 relative margin =", mp.nstr((18.98 - lg(A * C)) / 18.98, 6))
print("   log10 A =", mp.nstr(lg(A), 10), " log10 C =", mp.nstr(lg(C), 10))

# true maximum of g on [2,4] via interval bisection on the derivative
def gfun(x):
    return abs((x - 2) ** 7 * (x - 3) ** 11 * (x - 4) ** 4 / x ** 11)

for lo, hi in ((mp.mpf(2.1), mp.mpf(2.9)), (mp.mpf(3.1), mp.mpf(3.9))):
    D = lambda t: 7 * t / (t - 2) + 11 * t / (t - 3) + 4 * t / (t - 4) - 11
    r = mp.findroot(D, (lo + hi) / 2)
    print(f"critical point {mp.nstr(r, 15)}, g = {mp.nstr(gfun(r), 15)}")
# rigorous: interval enclosure of g on the note's brackets
for a, b in ((F(2304911, 10**6), F(2304912, 10**6)), (F(3746838, 10**6), F(3746839, 10**6))):
    X = iv.mpf([mp.mpf(a.numerator) / a.denominator, mp.mpf(b.numerator) / b.denominator])
    # exact rationals for the bracket ends (they are exact decimals); evaluate derivative signs exactly
    der = lambda t: 7 * t / (t - 2) + 11 * t / (t - 3) + 4 * t / (t - 4) - 11
    assert der(a) > 0 > der(b)
    G = abs((X - 2) ** 7 * (X - 3) ** 11 * (X - 4) ** 4 / X ** 11)
    print("interval enclosure of g on", float(a), float(b), ":", G, "< 4.023e-9:", G.b < mp.mpf('4.023e-9'))
    # the note's cruder exact bound, as in the checker
    up = (b - 2) ** 7 * max(abs(a - 3), abs(b - 3)) ** 11 * (4 - a) ** 4 / a ** 11
    print("   note-style exact bound:", float(up), " relative margin to 4.023e-9:", float(1 - up / PEAK))

# derivative monotonicity: each summand 7+14/(x-2), 11+33/(x-3), 4+16/(x-4) is decreasing; trivial.

# Section 1 constants
print("(2/3)*200^18.98 < 2^145 :  log2 lhs =", mp.nstr(mp.log(mp.mpf(2) / 3, 2) + 18.98 * mp.log(200, 2), 12))
print("   checker version (2/3)*200^19 < 2^145:", F(2, 3) * 200**19 < 2**145)
print("2^145 s^19.98 < s^20 iff s > 2^7250;  7250 < 8192")

# Section 3 constants with intervals
l2, l3, l5 = iv.log(2), iv.log(3), iv.log(5)
c = iv.mpf(7) / 15 * l2 + iv.mpf(3) / 10 * l3 + iv.mpf(1) / 6 * l5
print("c =", c, " < 0.9213:", c.b < mp.mpf('0.9213'), " margin:", mp.nstr(mp.mpf('0.9213') - c.b, 6))
lhs = F(6, 5) * F(9213, 10000) + F(6 * 14**2, 10**6)
print("6/5*0.9213 + 6*196/1e6 =", float(lhs), "< 1.1068:", lhs < F(11068, 10000))
lb = iv.log(iv.mpf(121) / 40)
print("ln 3.025 =", lb, " > 1.1068:", lb.a > mp.mpf('1.1068'), " margin:", mp.nstr(lb.a - mp.mpf('1.1068'), 6),
      " relative:", mp.nstr((lb.a - mp.mpf('1.1068')) / lb.a, 6))
print("true 6/5 c =", mp.nstr((6 * c / 5).a, 12), "; (6/5)c + 6(ln 1e6)^2/1e6 =",
      mp.nstr((6 * c / 5 + 6 * iv.log(10**6) ** 2 / 10**6).b, 12))
print("ln(1e6) =", iv.log(10**6), " < 14 ; 1+ln y/ln 6 < ln y at y=1e6:",
      (1 + iv.log(10**6) / iv.log(6)).b < iv.log(10**6).a)
print("2+5 ln(1e6+1) < 6 ln(1e6):", (2 + 5 * iv.log(10**6 + 1)).b < (6 * iv.log(10**6)).a)
# monotonicity of 6 ln y - 5 ln(y+1) - 2 and of ln y (1 - 1/ln6) - 1 for y >= 1e6: both increasing (derivatives positive)

# Section 4: final step
print("ln 2 > 2/3:", iv.log(2).a > mp.mpf(2) / 3, "; 8230/(2*3*(2/3))... m < s/(3*ln2*|N-s a|) < s*8230 s/(3*(2/3)) = 4115 s^2")
print("4115 < 2^18:", 4115 < 2**18)

# Section 5
print("9^25 > 2^79:", 9**25 > 2**79, " ; log2(9/8) =", mp.nstr(mp.log(F(9, 8).numerator / mp.mpf(8), 2), 10))
print("log2(2*(400*128)^19) =", mp.nstr(1 + 19 * mp.log(400 * 128, 2), 10), " < 300")
print("3 - 12*128/5 =", 3 - F(12 * 128, 5), " < -300 ;  (4/5)log2 9 =", mp.nstr(F(4, 5).numerator / mp.mpf(5) * mp.log(9, 2), 10), "> 12/5")
print("(129/128)^19 =", mp.nstr(mp.mpf(129) ** 19 / mp.mpf(128) ** 19, 10), " < 2 < 2^(12/5)")
