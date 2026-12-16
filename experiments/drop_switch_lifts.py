"""Exact paired-switch checks. Python 3.10+, standard library."""
from drop_spine_crt import O, A, S, H, affine

Z = S+H


def counts(D):
    # g=log2(9/8). Check Q=floor(j/g) with integer powers.
    q = 0
    bs = []
    for j in range(1,D+1):
        t = q+5
        if 9**(t+1) < 2**(j+3*(t+1)):
            t += 1
        assert 9**t < 2**(j+3*t) and 9**(t+1) > 2**(j+3*(t+1))
        bs.append(t-q-2)
        q = t
    return bs


def words(bs,ps):
    left = ''.join(O+A*p for p in ps)
    right = ''.join(A*(b-p)+Z for b,p in reversed(list(zip(bs,ps))))
    return left,right


def residue(left,right):
    a,b,c = affine(left)
    d,e,f = affine(right)
    x = -c*pow(b*e,-1,a)%a
    y = f*pow(d*a,-1,e)%e
    return (x*e+y*a)%(a*e),a*e


def data(bs):
    ps = [1,2]*(len(bs)//2)
    l,r = words(bs,ps)
    a,b,c = affine(l+O)
    d,e,f = affine(H+r)
    i2 = pow(b*e,-1,a)
    i3 = pow(d*a,-1,e)
    base = (-c*i2*e+f*i3*a)%(a*e)
    u,v = 4,3  # inner powers of two (left), three (right)
    li,ri = 9,16
    out = []
    for j in range(len(bs)-2,-1,-2):
        gg = bs[j:j+2]
        l0,r0 = words(gg,[1,2])
        x,y,z = affine(l0)
        w,t,s = affine(r0)
        u,v = u*x,v*t
        if gg == [4,4]:
            l1,r1 = words(gg,[2,1])
            assert (x,y,z)==(8192,59049,71225)
            assert (w,t,s)==(33554432,4782969,32360285)
            assert affine(l1)==(x,y,z+5760) and affine(r1)==(w,t,s-5598720)
            X = (-5760*li*i2)%u
            Y = (-5598720*ri*i3)%v
            assert X%256 == 128
            if out:
                pos,_,X0,Y0,u0,v0 = out[-1]
                assert pos-j in (2,4)
                aa,bb,cc,dd = ((59049,8192,2**25,3**14) if pos-j==2 else
                               (59049**2,8192**2,2**47,3**26))
                assert aa>bb and aa*dd!=cc*bb
                assert (bb*X-aa*X0*(u//u0))%u == 0
                assert (dd*Y-cc*Y0*(v//v0))%v == 0
            out.append((j,(X*(a*e//u)+Y*(a*e//v))%(a*e),X,Y,u,v))
        li,ri = li*y,ri*w
    return base,a*e,out


def check(D,mask):
    bs = counts(D)
    base,M,table = data(bs)
    ps = [1,2]*(D//2)
    assert mask.bit_length()<=len(table)
    r = base
    for i,(j,delta,*_) in enumerate(table):
        if (mask>>i)&1:
            r += delta
            ps[j:j+2]=[2,1]
    r %= M
    l,s = words(bs,ps)
    assert residue(l+O,H+s)==(r,M)
    print('levels',D,'switches',len(table),'bits m,M',r.bit_length(),M.bit_length())
    interval(bs,ps,r)
    for j in range(D-4,D+1):
        l,s = words(bs[:j],ps[:j])
        r0,M0 = residue(l,s)
        r1,M1 = residue(l+O,H+s)
        print('cut',j,'m < modulus',r<M0, 'ratio floor', M0//r)
        assert M1==12*M0 and r0==r1==r>0


def interval(bs,ps,m):
    # Test an interior point of an open slope interval. Density gives counts.
    l,r = words(bs,ps)
    a,b,c = affine(l)
    h,t,f = affine(r)
    u,y = (b*m+c)//a,(h*m-f)//t
    nz,dz = 2*b*t*y,a*h*(2*u+3)  # z with B_D = 3/2
    assert 0 < nz < dz
    Knum,Kden = 5*9**5-4*8**5,9**5
    assert 5*nz < 9*m*(dz-nz) and m*(dz-nz)*Kden < Knum*dz
    x,w = m,m
    den,num = 1,1
    for j,(bj,p) in enumerate(zip(bs,ps),1):
        a,b,c = affine(O+A*p)
        h,t,f = affine(A*(bj-p)+Z)
        x,rx = divmod(b*x+c,a)
        w,rw = divmod(h*w-f,t)
        assert rx==rw==0 and x<w and 8*w<9*x
        den *= a*h
        num *= b*t
        assert dz*num < nz*den and 8*nz*den < 9*dz*num
        # z B_j = (num/den) w - z x
        off = num*w*dz - nz*x*den
        assert 5*nz*den < 9*off and off*Kden < Knum*den*dz
        if j>=len(bs)-4:
            assert num*(dz-nz) > 3*dz
    assert (x,w)==(u,y) and 2*off==3*nz*den
    print('strict interval, gains and slopes through',len(bs))


def small():
    # Independent direct agreement for every choice at sixteen levels.
    bs = counts(16)
    base,M,table = data(bs)
    for mask in range(1<<len(table)):
        ps = [1,2]*8
        r = base
        for i,(pos,delta,*_) in enumerate(table):
            if mask>>i&1:
                ps[pos:pos+2] = [2,1]
                r += delta
        l,s = words(bs,ps)
        assert (r%M,M)==residue(l+O,H+s)
    print('exhaustive small choices',1<<len(table))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    small()
    check(670,0x3704b6ed286c1fcb88b8685bfdfd3a7cc3a303297decea7a62c71b979ca47746)
