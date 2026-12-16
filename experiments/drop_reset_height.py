"""Integer certificates for the reset survivor count. Python 3.10+."""
from fractions import Fraction as F


def poly(x):
    return ((x-2)**26 * (x-3)**37 * (x-4)**24 * (5*x-12)**8
            * (6*x*x-35*x+48)**2)


def check_height():
    A = F(121, 40)**52
    E, C = F(146, 10**10), 6*10**85
    assert E**219 * C**20 < 1
    r = F(13, 5)
    assert A * abs(poly(-r)) / r**47 < C
    # Worst factor on [j/B,(j+1)/B]. Each quadratic term is
    # bounded after splitting at 35/12, which lies on the grid.
    B = 120000
    assert 35*B % 12 == 0
    mult = A / (E * B**52)
    u, v = mult.numerator, mult.denominator
    for j in range(2*B, 4*B):
        q = 6*j*j-35*j*B+48*B*B
        q1 = q+12*j+6-35*B
        num = ((j+1-2*B)**26 * max(3*B-j, j+1-3*B)**37 * (4*B-j)**24
               * max(12*B-5*j, 5*(j+1)-12*B)**8 * max(abs(q), abs(q1))**2)
        assert u*num < v*j**47, j
    print('all', 2*B, 'intervals and the 219/20 height exponent verified')


def check_counts():
    # A rational lower bound for the count exponent kappa is enough.
    lo, hi = F(158496, 100000), F(158497, 100000)
    assert 2**lo.numerator < 3**lo.denominator
    assert 3**hi.denominator < 2**hi.numerator
    kappa = 13+(4/(2*hi-3)-10)*lo
    a = 10*lo-13
    s = F(219, 20)
    x = F(1067, 100)
    assert x / kappa < F(31,100)
    assert (s-x)/(s+1) + x/(kappa+a) < F(31,100)
    assert s / (kappa+a) < F(3,10)
    assert s < 4*a
    assert F(359,100)/kappa < F(105,1000)
    assert (F(412,100)-F(359,100))/F(512,100) < F(105,1000)
    assert F(81,10)/kappa < F(24,100)
    assert (s-F(81,10))/(s+1) < F(24,100)
    kappa0 = 3 + 3*(1/(2*hi-3)-2) + lo
    assert 10*(2*lo-2) > s
    assert 10**1000 < 2**3322
    assert F(32,10)*F(3322,1000)/kappa0 < F(66,100)
    assert (s-F(32,10))/(s+1) < F(66,100)
    print('slope, two-prime and combined count bounds verified')


def check_pressure():
    # Bound M^(-77/400) from above by rounding up in millionths.
    def upper(M):
        a, b = 0, 10**6
        v = M**77
        while b-a > 1:
            m = (a+b)//2
            if m**400*v < 10**2400:
                a = m
            else:
                b = m
        return F(b, 10**6)

    def W(b):
        return (sum((1+(p<b))*upper(2**(2+3*p)*3**(2*(b-p+1)))
                    for p in range(b+1)) + upper(3*2**(3+3*b)))

    assert W(3) < F(1181,1000) and W(4) < F(976,1000)
    assert 1181**116 * 976**884 < 1000**1000
    assert 6-1/(2*F(158497,100000)-3) < F(116,1000)
    for s, x, e in [(F(1095,100), F(331,100), F(64,100)),
                    (F(412,100), F(2074,1000), F(4,10))]:
        assert x*F(77,400) < e and (s-x)/(s+1) < e
    print('variable stopping and period exponents verified')


def check_orders():
    # At the left use rationals with odd denominator and at the
    # right use rationals with denominator prime to three.
    from drop_phase_lock import O, A, S, H, Z, affine, orders

    def inverse(word,y):
        a,b,c = affine(word)
        return F(a*y-c,b)

    def mod9(x):
        return x.numerator*pow(x.denominator,-1,9)%9

    def val(q,p):
        assert q and q.denominator%p
        n = q.numerator
        k = 0
        while n%p == 0:
            k += 1
            n //= p
        return k

    tests = 0
    for b in (3,4):
        for left,right in orders(b):
            for child_x in range(7,64,8):
                x = inverse(left,child_x)
                p = (val(9*x+25,2)-4)//3
                assert val(9*x+25,2)==4+3*p and p>=0
                for child_y in range(1,82):
                    if child_y%9 not in (1,7):
                        continue
                    a,m,c = affine(right)
                    y = F(m*child_y+c,a)
                    h = inverse(H,y)
                    if mod9(y)==1:
                        end = Z
                    elif mod9(h)==4:
                        end = S+A+H
                    else:
                        assert left==O+A*p+S and right==H and b==p
                        tests += 1
                        continue
                    w = inverse(end,y)
                    r = (val(w+5,3)-1)//2
                    assert val(w+5,3)==2*r+1 and r>=0
                    assert left==O+A*p and right==A*r+end
                    assert p+r+int(end!=Z)==b
                    tests += 1
    print(tests,'local order reconstructions verified')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check_height()
    check_counts()
    check_pressure()
    check_orders()
