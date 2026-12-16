"""Exact certificates for Drop-branch-budget.md."""
from fractions import Fraction as F
from math import comb
from drop_spine_crt import log_bounds


def budget(capped):
    t, b = (F(741,1000), F(4201,10000)) if capped else (F(562,1000), F(198,1000))
    if capped:
        assert t**3 + 2*t**7*b**4/(1-b) < b
        c = (1+t*(1+b))/(1-b)
        d = (1+t*(1+b)/(1-b))*t**4
        p = t**2*(1+t*b**3)/(1-b)
        assert p < 1
        r = 1+t+2*t*t+t**3
        # First unmatched H, then any number of further H.
        left = 1+c*t**4/(1-d)
        right = 1+t*t*c  # coefficient bound for the intervening star
    else:
        assert t+b < 1
        mass = t**3 + t**5*(t+b)**40/((1-t)*(1-t-b))
        for k in range(40):
            for j in range(40-k):
                lo, hi = (31+7*k+11)//12, (2760+586*k+171*j)//1000
                mass += comb(k+j,k)*t**(2+k)*b**j*sum(t**e for e in range(lo,hi+1))
        assert mass < b
        a = t/(1-b)
        d = sum(a**k*t**((31+7*k+11)//12) for k in range(12))/((1-b)*(1-t)*(1-a**12*t**7))
        c = 1/(1-t-b)
        r = 1+t+2*t*t+t**3/(1-t)
        left, right = 1/(1-d), 1
    assert d < 1
    const = (1+t+t*t)*r*left*c*right
    bound = const/(2*(1-1/(2*t)))
    print('cap', capped, 'factor constant', -(-const//1), 'drift constant', -(-bound//1))
    return t, bound


def periods(l, gl, gh):
    # Conditional on the three caps from drop_pruned_lifts.py.
    for k,J,r,power in [(120,9,F(9,4),67),(178,12,F(9,4),105),(380,24,F(81,32),227)]:
        u = 2**k*r**J
        p = (int(u**567).bit_length()-1)//1000
        assert 2**(1000*p) <= u**567
        limit = (F(3,2**k)+F(69,2**p))/l
        a,b,c,d = 0,1,1,1
        while c-d*gh > limit:
            last = a,b,c,d
            if a+c < gl*(b+d):
                a,b = a+c,b+d
            else:
                c,d = a+c,b+d
        a,b,c,d = last
        assert b*c-a*d == 1 and F(a,b)<gl<gh<F(c,d)
        assert c-d*gh > limit
        assert 2*(b+d)>2**power
        print(k, 's >=', 2*(b+d), 'bits floor', (2*(b+d)).bit_length()-1)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    l,h = log_bounds(2)
    v,w = log_bounds(3)
    gl,gh = 2*v/h-3, 2*w/l-3
    assert v/h > F(19,12) and w/l+F(1,8192)<F(1586,1000)
    assert gh+F(1,4096)<F(171,1000) and 5*gh+F(6,4096)<1
    assert F(5,9)/l<1 and 3*l>2
    assert 1482**1000 > 2**567*1000**1000 and 1124**1000 > 2**168*1000**1000
    assert budget(False)[1]<2735
    assert budget(True)[1]<958
    periods(l,gl,gh)
