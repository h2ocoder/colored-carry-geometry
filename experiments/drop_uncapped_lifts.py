"""Compressed exterior witnesses for Drop-uncapped-lifts.md. No cycle search."""
from fractions import Fraction as F
from drop_spine_crt import A, S, H, affine, log_bounds


def log_two(target, d):
    # 2^e = target mod 3^(d+1)
    e, mod, period = 0, 3, 2
    assert target % 3 == 1
    for _ in range(d):
        mod *= 3
        e, = (i for i in (e,e+period,e+2*period) if pow(2,i,mod)==target%mod)
        period *= 3
    return e, period


def witness(J, lo, hi):
    # lo,hi bound beta=log_2(3/2)
    gl, gh = 2*lo-1, 2*hi-1
    g = (gl+gh)/2
    word, q = S*(2*J), 0
    for j in range(1,J+1):
        nq = int(F(j)/g+F(1,2))
        b = nq-q-2
        assert b in (3,4)
        word = A*b+S+H+word
        q = nq
    a,v,c = affine(word)
    d = word.count('1')
    mod = 3*v
    target = 1+3*(v+c)*pow(a,-1,mod)
    e0,P = log_two(target,d)
    # Find a multiple k of the rotation step by approximating beta with p/r.
    x = (lo+hi)/2
    p0,p,r0,r = 1,0,0,1
    while r < 10**5*P:
        x = 1/(x-int(x))
        p0,p,r0,r = p,int(x)*p+p0,r,int(x)*r+r0
    i = round((e0-1-g/2)*r/P)
    k = i*pow(p,-1,r)%r+r
    h,rem = divmod(k*p-i,r)
    assert rem == 0
    L,e = P*k-1,e0+P*h
    assert L>2*J+100 and L%2 and e>4
    assert pow(2,e,mod)*(pow(2,L+2,mod)-1)%mod == target%mod
    q = 0
    for j in range(J+1):
        if j:
            q = int(F(j)/g+F(1,2))
        assert F(1,10000)<e-1-(L+1)*hi+j-q*gh
        assert e-1-(L+1)*lo+j-q*gl<gl-F(1,10000)
    assert 2**(2*J+2)<3**(2*J+1)
    print('J',J,'L',L,'e',e)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    a,b = log_bounds(2)
    c,d = log_bounds(3)
    for depth in (1,4,12):
        witness(depth,c/b-1,d/a-1)
