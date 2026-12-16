"""Shared prime landings and the 23,83 block construction. Python 3.10+."""
from math import gcd, isqrt
from drop_stride_chains import A, B, lattice


def direct(xs, landing, counts, modulus):
    walks = []
    for x,(k,s) in zip(xs,counts,strict=True):
        assert x>1 and all(x%j for j in range(2,isqrt(x)+1))
        y,t = x,0
        trail = []
        for _ in range(k):
            assert y>=x
            trail.append(y)
            t += y%2
            y = (3*y+1)//2 if y%2 else y//2
        assert t==s and gcd(s,k)==1 and y==landing<x
        assert (x-y)%modulus==0 and (2**k-3**s)%modulus==0
        walks.append(trail)
    for trail in walks:
        assert walks[0][-len(trail):]==trail
    print('primes on one path',xs,'common first landing',landing)


def block(t,u,M,expanding):
    # Prefix, string of ones, repeated 10, and (for W) one final 100.
    b = M-1
    d = u-t-b-2*expanding
    c = t-1-2*b-d-expanding
    assert c>=2 and d>=2
    assert 1+3*b+c+2*d+3*expanding==u
    base = '1'+'110'*b

    def residue(w):
        z = 0
        for j,bit in enumerate(w):
            if bit=='1':
                z = (3*z+pow(2,j,M))%M
        U = pow(2,len(w),M)
        z = (pow(3,c,M)*z+(pow(3,c,M)-pow(2,c,M))*U)%M
        U = U*pow(2,c,M)%M
        z = (pow(3,d,M)*z+(pow(4,d,M)-pow(3,d,M))*U)%M
        if expanding:
            z = (3*z+pow(4,d,M)*U)%M
        return z
    C = residue(base)
    witnesses = {C:0}
    for j in range(b):
        delta = pow(2,2+3*j,M)*pow(3,t-3-2*j,M)%M
        assert gcd(delta,M)==1
        for old,mask in list(witnesses.items()):
            witnesses.setdefault((old+delta)%M,mask|(1<<j))
        if len(witnesses)==M:
            break
    assert len(witnesses)==M
    w = list(base)
    for i in range(b):
        if witnesses[0]>>i&1:
            w[1+3*i:4+3*i]='101'
    assert residue(w)==0
    print('counts',t,u,'mask',witnesses[0],'tail repeats',c,d)
    if expanding:
        return
    w = ''.join(w)+'1'*c+'10'*d
    assert w.count('1')==t and len(w)==u
    V,C = 1,0
    for j,bit in enumerate(w):
        if bit=='1':
            V,C = 3*V,3*C+2**j
        assert (V>2**(j+1))==(j+1<u)
    assert V==3**t and V%M==pow(2,u,M) and C%M==0
    # An integer lift in the terminal parity class with prescribed value mod M.
    U = 1<<u
    x = -C*pow(V,-1,U)%U
    x += U*((1-x)*pow(U,-1,M)%M+M)
    x = next(x+j*U*M for j in range(12) if (x+j*U*M)%3==2 and
             ((V*(x+j*U*M)+C)//U)%4==2)
    y = x
    trace = []
    for bit in w:
        trace.append(y)
        assert y%2==int(bit) and y>=x
        y = (3*y+1)//2 if y%2 else y//2
    assert y<x and (x-y)%M==0 and x%M==1
    assert x%3==2 and y%3==1 and y%4==2
    assert len(trace)==u and trace[-2]%3==1
    assert all(z>trace[-2] for z in trace[1:-2])
    assert '000' not in w+'0'
    print('terminal integer lift and final landing checked')


def large_counts():
    M = 23*83
    m = 4
    t,u = 5981,9480
    s,k = 601825224,953870412
    # A/B < log_2(3) < (A+1)/B, from rational log intervals.
    assert 30*B<100*(u*B-t*(A+1)) and 100*(u*B-t*A)<38*B
    assert s*A>k*B and m*(s*(A+1)-k*B)<u*B-t*(A+1)
    assert gcd(*lattice([23,83]))==1
    # Orders suffice in place of the possibly larger phi(M).
    assert pow(2,k,M)==pow(2,s,M)==pow(3,s,M)==1
    block(t,u,M,False)
    block(s,k,M,True)
    for j in range(m):
        a,b = t+j*s,u+j*k
        assert gcd(a,b)==1 and pow(2,b,M)==pow(3,a,M)
        assert a*A>(b-1)*B and a*(A+1)<b*B
    print('four primitive suffix count pairs, no billion-bit words expanded')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    direct([71707,80671,82891,93253],69940,[(46,29),(43,27),(5,3),(2,1)],1)
    direct([9347903,10659871],8537527,[(35,22),(13,8)],7)
    large_counts()
