"""Fix actual counts for the finite five-prime exterior, without expanding its tail."""
from fractions import Fraction as F
from drop_polynomial_line import first_grid,log_brackets,log_interval
from drop_prime_switches import domains,switches,test_boundaries
from drop_switch_lifts import counts,words,residue,affine,O,H

def check():
    bs=counts(1400)
    first,groups=switches(bs,domains(),72)
    mask=0x1c25488aed9f00be8d
    ps=first+sum((g[(mask>>i)&1] for i,g in enumerate(groups)),())
    D=len(ps)
    assert D==1001
    bs=bs[:D]
    L,R=words(bs,ps)
    m,M=residue(L+O,H+R)
    assert m.bit_length()==17158 and m%385==1
    A,B,C=affine(L); U,V,W=affine(R)
    u,y=F(B*m+C,A),F(U*m-W,V)
    P=F(B*V,A*U)
    zl,zh=P*y/(u+F(8,5)),P*y/(u+F(7,5))
    l2,h2=log_interval(3,40000)
    l98,h98=log_interval(17,40000)
    gl,gh=l98/h2,h98/l2
    _,hi=log_brackets(zh)
    lo,_=log_brackets(zl)
    dl,dh=hi/l2,lo/h2
    p,Q=first_grid(gl,gh,(dh-dl)/60)
    j=((((dl+dh)/2-1+3*gl)/60)*Q).__floor__()
    k=Q+(-j*pow(p,-1,Q))%Q
    v,r=divmod(k*p+j,Q)
    assert not r
    n,q=1+60*v,3+60*k
    assert dl < n-q*gh < n-q*gl < dh
    assert m<q and q**10<m**11
    assert [(pow(2,3*q+n,b)-pow(9,q,b))%b for b in (25,7,11)]==[20,1,9]
    cum=0
    for j,b in enumerate(bs,1):
        cum+=b+2
        assert (j-n)/gl+q > cum and (j-n)/gh+q < cum+1
    for j in range(D-2,D+1):
        L,R=words(bs[:j],ps[:j])
        r,M0=residue(L,R)
        assert 0<m==r<M0 and residue(L+O,H+R)==(m,12*M0)
        A,B,C=affine(L); U,V,W=affine(R)
        u,y=F(B*m+C,A),F(U*m-W,V)
        assert F(5,9)*zh < F(B*V,A*U)*y-zh*u
        assert F(B*V,A*U)*y-zl*u < 5-4*F(8,9)**5
        assert B*V*(1-zh)>3
        print('cut',j,'floor modulus/m',M0//m)
    test_boundaries(bs,ps,m)
    print('bits m q n',m.bit_length(),q.bit_length(),n.bit_length())
    print('actual count congruences and five-prime exterior checked')

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
