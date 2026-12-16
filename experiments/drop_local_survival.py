"""Local interval and consecutive zero-lift certificate, integer arithmetic."""
from fractions import Fraction as F
from drop_middle_interval import K, maps, cut, slope
from drop_spine_crt import O, H

PATH = '41290127049'
M = 2996505779403352019522705636354804176391274607


def check():
    assert (F(81, 32)**14 > 209952)
    left = right = ''
    words = []
    q0 = 0
    for j, index in enumerate(PATH, 1):
        q = q0 + (5 if j in (1, 9) else 6)
        assert 9**q < 2**(3*q+j) and 2**(3*(q+1)+j) < 9**(q+1)
        l, r = list(maps(q-q0-2))[int(index)]
        left, right = left+l, r+right
        words.append((left, right))
        q0 = q
    assert M.bit_length() == 152
    # Solve B_11 = ac*y/z-u for z, with B_11 between 1.46 and 1.55.
    a, f = slope(left)
    c, g = slope(right)
    u, y = a*M+f, (M-g)/c
    assert u.denominator == y.denominator == 1
    # A complex block must begin with O and the first bit of a child.
    # At this member the actual third bit already violates that requirement.
    x = int(u)
    bits = ''
    for _ in range(3):
        bits += str(x % 2)
        x = (3*x+1)//2 if x % 2 else x//2
    assert bits == '110'
    print('The next complex opening fails on bit three:', bits)
    lo = a*c*y/(u+F(155, 100))
    hi = a*c*y/(u+F(146, 100))
    assert 0 < lo < hi < 1
    # Since -ln z <= (1-z)/z and ln 2 > 2/3.
    assert 3*M*(1-lo) < 10*lo
    for z in (lo, hi):
        for j, (L, R) in enumerate(words, 1):
            a, f = slope(L)
            c, g = slope(R)
            u, y = a*M+f, (M-g)/c
            assert M < u < y < F(9, 8)*u
            assert u.denominator == y.denominator == 1
            assert u % 2 == 1 and y % 3 != 0
            B = a*c*y/z-u
            assert F(5, 9) < B and z*B < K
            r, modulus, shift, mcoef, intercept = cut(L, R, z)
            assert (M-r) % modulus == 0
            assert z*B == mcoef*M+intercept
            # Also read the opening and closing of the next inner block.
            r2, modulus2, *_ = cut(L+O, H+R, z)
            assert modulus2 == 12*modulus and (M-r2) % modulus2 == 0
            if j >= 9:
                assert M == r == r2 < modulus
                assert shift > K-5*z/9
                if z == hi:
                    print('Depth', j, 'spacing between', int(shift), 'and', int(shift)+1)
    print('Both CRT conventions retain the same 152-bit representative for depths 9-11.')
    print('Open interval for z has width between 2^-', end='')
    h = 1
    while (1 << h)*(hi-lo) <= 1:
        h += 1
    print(h, 'and 2^-'+str(h-1))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
