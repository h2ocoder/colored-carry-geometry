"""Exact compressed single-line witness with attainable polynomial counts."""
from fractions import Fraction as F
from drop_switch_lifts import O,A,H,Z,affine,counts,words,residue,data
from drop_convergent_branch import log_interval

MASK = 0x3704b6ed286c1fcb88b8685bfdfd3a7cc3a303297decea7a62c71b979ca47746


def first_grid(gl,gh,width):
    # First common continued-fraction convergent with denominator > 8/width.
    lo,ld = gl.numerator,gl.denominator
    hi,hd = gh.numerator,gh.denominator
    x,y,p,Q = 0,1,1,0
    while lo//ld == hi//hd:
        a = lo//ld
        x,y,p,Q = p,Q,x+a*p,y+a*Q
        if Q*width > 8:
            assert max(abs(gl-F(p,Q)),abs(gh-F(p,Q))) < F(1,Q*Q)
            return p,Q
        lo,ld,hi,hd = hd,hi-hd*a,ld,lo-ld*a
        assert ld and hd
    raise ValueError('increase log precision')


def log_brackets(z):
    d = 1-z
    assert 0 < d < F(1,2)
    return d,d+d*d/(2*z)


def hull_coeffs(bseq,P,upper):
    # First h terms of C = A/z - B + positive tail.
    a,b,weight = F(0),F(0),F(1)
    for c in bseq:
        a += weight*15*P/4
        b += weight*F(20,9)
        weight *= F(4,9)*(F(1) if upper else F(8,9)**c)
        P *= F(81,128)*F(9,8)**c
    return a,b,weight


def check():
    assert 3**200 < 2**317 and 9**100 < 2**317
    assert F(169,2)+(F(200,17)-65)*F(317,200)>0
    D,h = 670,12
    bs = counts(D+h)
    base,M,table = data(bs[:D])
    ps = [1,2]*(D//2)
    m=base
    for i,(pos,delta,*_) in enumerate(table):
        if MASK>>i&1:
            ps[pos:pos+2] = [2,1]
            m += delta
    m %= M
    L,R = words(bs[:D],ps)
    assert residue(L+O,H+R)==(m,M)
    K,B,C=affine(L); J,E,G=affine(R)
    u,y = F(B*m+C,K),F(J*m-G,E)
    P = F(B*E,K*J)
    assert u.denominator==y.denominator==1
    a,b,c = affine(O)
    v = F(b*u+c,a)
    assert v.denominator==1
    # Forward bit 111 or 110 after O. Enforce an extreme p that disagrees.
    tst=0
    w=int(v)
    for _ in range(3):
        bit=w%2;tst=2*tst+bit;w=(3*w+1)//2 if bit else w//2
    upper=(tst!=7)
    chosen=0 if upper else bs[D]
    assert tst!=(7 if upper else 6)
    hA,hB,tail = hull_coeffs(bs[D:],P,upper)
    A=(y+5)*P-hA
    B0=u+5-hB
    if upper:
        small,big = -F(17,1000),-F(12,1000)
    else:
        small,big = F(12,1000),F(17,1000)
    assert F(18,5)*tail < F(1,1000)
    zl,zh = A/(B0+big), A/(B0+small)
    assert 0<zl<zh<1
    l2,h2 = log_interval(3,26000)
    l98,h98 = log_interval(17,26000)
    gl,gh = l98/h2,h98/l2
    _,hi = log_brackets(zh)
    lo,_ = log_brackets(zl)
    dl,dh = hi/l2,lo/h2
    assert 0<dl<dh<1
    p,Q = first_grid(gl,gh,dh-dl)
    target = ((dl+dh)*Q/2).__floor__()
    q = Q+(-target*pow(p,-1,Q))%Q
    n,rem = divmod(q*p+target,Q)
    assert rem==0 and dl < n-q*gh < n-q*gl < dh
    assert m < q and q**11 < m**12
    # Verify the forced floor counts through D+h using the actual drift.
    # (j-delta)/g = q + (j-n)/g.
    cum=0
    for j,bj in enumerate(bs,1):
        cum+=bj+2
        assert (j-n)/gl+q > cum and (j-n)/gh+q < cum+1
    print('minimum bits',m.bit_length(),'q bits',q.bit_length(),'n bits',n.bit_length())
    print('prescribed next real placement',chosen,'actual next bits',format(tst,'03b'))
    # All five cuts use the same actual counts and certified z interval.
    for j in range(D-4,D+1):
        l,r=words(bs[:j],ps[:j])
        r0,M0=residue(l,r)
        assert (m,12*M0)==residue(l+O,H+r) and 0<m==r0<M0
        a,b,c=affine(l); h0,e,f=affine(r)
        x,w=F(b*m+c,a),F(h0*m-f,e)
        assert x.denominator==w.denominator==1 and x<w<F(9,8)*x
        Bmin=F(b*e,a*h0)*w-zh*x
        Bmax=F(b*e,a*h0)*w-zl*x
        assert F(5,9)*zh < Bmin < Bmax < F(5)-4*F(8,9)**5
        assert b*e*(1-zh)>3
        print('cut',j,'floor M/m',M0//m)
    # Check the endpoint-strip proof using exact fractions.
    t=lambda i:F(4,9)*F(8,9)**i
    assert (t(0)-t(1))*F(10,9)>F(18,1000)
    assert (t(3)-t(4))*F(10,9)>F(18,1000)
    assert t(4)*(t(0)-t(3))*F(10,9)>F(18,1000)
    print('attainable counts, hull strip, modular disagreement certified')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
