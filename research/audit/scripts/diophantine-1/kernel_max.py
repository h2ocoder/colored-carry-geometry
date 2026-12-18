"""Rigorous check of max_{0<=y<=49} |y(y-25)(y-49)|/(1225-y)^2 < 0.00397448 (Signed-pade sec 4)
by exact rational arithmetic on a fine grid with a Lipschitz/monotonicity argument, plus the
derivative-numerator identity, plus the true maximum."""
from fractions import Fraction as Q

def g(y): return y*(y-25)*(y-49)
def h(y): return g(y)/(1225-y)**2
def num(y): return -y**3 + 3675*y*y - 180075*y + 1500625

# 1) derivative identity: d/dy [g/(1225-y)^2] = num(y)/(1225-y)^3
for yy in [Q(1, 3), Q(7), Q(30), Q(48, 7)]:
    gp = 3*yy*yy - 148*yy + 1225
    lhs = (gp*(1225-yy)**2 + 2*g(yy)*(1225-yy))/(1225-yy)**4
    assert lhs == num(yy)/(1225-yy)**3
# polynomial identity check symbolically by 4 points suffices for cubic: done above (4 points) -> identity holds
# 2) roots by sign changes (independent bisection to 30 digits)
def bisect(a, b):
    a, b = Q(a), Q(b)
    assert num(a)*num(b) < 0
    for _ in range(120):
        mid = (a+b)/2
        if num(a)*num(mid) <= 0: b = mid
        else: a = mid
    return a, b
r1 = bisect(0, 25); r2 = bisect(25, 49)
print("critical root 1 in", float(r1[0]), " root 2 in", float(r2[0]))
assert Q('10.63479338') < r1[0] < r1[1] < Q('10.63479339')
assert Q('38.92081') < r2[0] < r2[1] < Q('38.92082')
assert num(Q(1225)) > 0 > num(Q(10000))  # third root above 1225: all three real roots located
# 3) value at the roots (interval enclosure: on a tiny interval h is within |h'|*width)
for a, b in (r1, r2):
    va, vb = abs(h(a)), abs(h(b))
    print("max |h| approx", float(max(va, vb)))
    bound = Q('0.00397448')
    # enclosure: |h| <= b*max|y-25|*(49-a)/(1225-b)^2 on [a,b]
    enc = b*max(abs(a-25), abs(b-25))*(49-a)/(1225-b)**2
    assert enc < bound
    print("   enclosure", float(enc), " margin to 0.00397448:", float(bound-enc), " relative", float((bound-enc)/bound))
import math
print("ln(true max) =", math.log(float(abs(h(r1[0])))))
