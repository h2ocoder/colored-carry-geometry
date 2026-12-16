"""Exact one-integer decoder and open reset counts. Python 3.10+."""
from fractions import Fraction as F
from itertools import product
from drop_phase_lock import O, A, Z, R, G, t, affine, valuation


def counts(i):
    """Proper block of i nodes. Return the bit and odd counts."""
    q = 0
    while 9**q < 2**(3*q+i):
        q += 1
    assert 8*9**q < 9*2**(3*q+i)
    return 3*q+i, 2*q


def is_low(i):
    k, s = counts(i)
    return 3**s < G[4]**2 * 2**k


def interval(k):
    den = 2**k
    r = next(z for z in range(1,72,8) if (z-den)%9 == 0)
    lo = 2*den+1+(r-2*den-1)%72
    hi = 3*den-1-(3*den-1-r)%72
    return lo, hi, (hi-lo)//72+1


def constants(k,s):
    return 5*(2**k-3**s), 5*(3*2**(k-2)-4*3**(s-2))


def check_bands():
    for b,p in product((3,4),(1,2)):
        r = b-p
        for slope in [max(F(99,100),G[b]), min(R,R*G[b])]:
            D = F(15,4)-F(20,9)*slope+5*(slope-1)-5*t[r]*(slope/G[b]-1)
            if b == 4:
                assert F(227,100) < D+2*t[r] < D+3*t[r] < F(286,100)
            else:
                assert 2 < D+F(227,100)*t[r] < D+F(286,100)*t[r] < 3
    # At a terminal node the shifted numerator equals its translation.
    k,s = counts(1)
    a,b,c = affine(O+A*4+Z)
    d,u = constants(k,s)
    assert a==2**k and b==3**s and c+d==u


def wrap(i,ps,c):
    """Use the scalar identity from the inside out, check via full flanks."""
    j = i-len(ps)
    start = c
    l = r = ''
    for p in reversed(ps):
        k0,s0 = counts(j)
        k,s = counts(j+1)
        b = (s-s0)//2-2
        assert b in (3,4)
        m = 2**(3*p+2)*3**(2*(b-p)+2)
        d,u = constants(k,s)
        c = u+m*(c+constants(k0,s0)[0])-d
        assert 2*2**k < c < 3*2**k and c%8==1 and (c-2**k)%9==0
        l = O+A*p+l
        r += A*(b-p)+Z
        j += 1
    k0,s0 = counts(i-len(ps))
    a,b,h = affine(l)
    f,e,w = affine(r)
    assert c==e*3**s0*h+a*e*start+a*2**k0*w
    return c


def unwrap(i,c,n):
    """Recover an open input, then compare both valuation decoders."""
    k,s = counts(i)
    x = (-c*pow(3**s,-1,2**k))%2**k
    ps = []
    for j in range(i,i-n-1,-1):
        k,s = counts(j)
        y = (3**s*x)//2**k+3
        assert 2**k*y-3**s*x==c and x%8==7 and y%9==1
        if j==i-n:
            return ps,c
        d,u = constants(k,s)
        W = c+d-u
        assert W>0
        a,e = valuation(W,2),valuation(W,3)
        assert (a,e)==(valuation(9*x+25,2),valuation(4*y+5,3))
        p,r = (a-4)//3,(e-3)//2
        k0,s0 = counts(j-1)
        assert p in (1,2) and p+r==(s-s0)//2-2
        assert (a,e)==(3*p+4,2*r+3)
        ps.append(p)
        c,rem = divmod(W,2**(a-2)*3**(e-1))
        assert rem==0
        c -= constants(k0,s0)[0]
        a,b,h = affine(O+A*p)
        x,rem = divmod(b*x+h,a)
        assert rem==0
        f,e,w = affine(A*r+Z)
        z,rem = divmod(f*y-w,e)
        assert rem==0 and z==3**s0*x//2**k0+3


def check(i,j):
    l = (i-j)//2
    assert l in (4,5) and is_low(i) and is_low(j)
    assert not any(is_low(b) for b in range(j+2,i,2))
    k,s = counts(i)
    k0,s0 = counts(j)
    assert (k-k0,s-s0)==(38*l-3,24*l-2)
    lo,hi,total = interval(k)
    a,b,num = interval(k0)
    seen = set()
    for schedule in product(((1,2),(2,1)),repeat=l):
        ps = list(sum(schedule,()))
        for C in [a,b,a+72*(num//2)]:
            c = wrap(i,ps,C)
            assert lo<=c<=hi and (c-lo)%72==0 and c not in seen
            seen.add(c)
            assert unwrap(i,c,2*l)==(ps,C)
    # Check the exact relative error of the simple power-of-two estimate.
    ratio = F(2**l*num,total)
    assert abs(2**(37*l-3)*ratio-1) < F(150,2**k0)
    print(f'{i} to {j} nodes: {2**l} schedules, {len(seen)} endpoint checks, '
          f'factor 2^-{37*l-3} with relative error < 150/2^{k0}')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check_bands()
    check(35,27)
    check(45,35)
