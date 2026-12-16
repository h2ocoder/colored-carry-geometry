"""Exact checks for Drop-convergent-branch.md. Python 3.10+."""
from fractions import Fraction as F
from drop_switch_lifts import O, A, H, Z, affine, residue, words, counts


def log_interval(d, bits):
    # log((d+1)/(d-1)), floor each term in fixed point.
    scale = 1 << bits
    b, j, total = d, 1, 0
    while b <= 4*scale:
        total += (2*scale)//(j*b)
        b *= d*d
        j += 2
    return F(total, scale), F(total+j, scale)


def convergents(bits):
    l,h = log_interval(3,bits)
    u,v = log_interval(17,bits)
    scale = 1 << bits
    L,H,U,V = [int(t*scale) for t in (l,h,u,v)]
    lo,ld,hi,hd = U,H,V,L
    x,y,n,q = 0,1,1,0
    while lo//ld == hi//hd:
        a = lo//ld
        x,y,n,q = n,q,x+a*n,y+a*q
        if n*L > q*V:
            t,T = F(n*L-q*V,scale),F(n*H-q*U,scale)
            assert 0 < t < T < 1
            yield n,q,t,T,u/h,v/l
        if lo == ld*a:
            break
        lo,ld,hi,hd = hd,hi-hd*a,ld,lo-ld*a


def structure(a,k,n,q,gl,gh):
    bs = counts(a)
    # ceil instead of floor at positive indices
    bs[0] += 1
    qa = sum(bs)+2*a
    assert qa == int(a/gl)+1 == int(a/gh)+1
    B = n-1-a
    qs = []
    for i in range(B,B-k-7,-1):
        assert i>0 and int(i/gl)==int(i/gh)
        qs.append(int(i/gl)+1)
    b = q-2-qa-qs[0]
    assert b in (2,3)
    main = [i-j-2 for i,j in zip(qs,qs[1:])]
    assert set(bs+main) <= {3,4}
    return bs[::-1],b,main


def pieces(bs,b,main,k,ps,pad=True):
    l,r = words(bs[:-1],ps)
    u,v = words(main[:k],[1]*k)
    return (O+l+O+A*bs[-1]+Z+r+u+O*pad,
            H*pad+v+A*b+Z)


def switches(bs,b,main,k):
    ps = [1,2]*((len(bs)-1)//2)+[1]*((len(bs)-1)%2)
    L,R = pieces(bs,b,main,k,ps)
    base,M = residue(L,R)
    K = len(L)
    E = (L+R).count('1')
    inv = pow(3**E,-1,1<<K)

    def change(start,block,dc):
        assert L.startswith(block,start)
        d = L[start+len(block):].count('1')
        return (-dc*3**d*inv << start) % (1<<K)

    out = []
    for i in range(0,len(ps)-1,2):
        if bs[i:i+2] != [4,4]:
            continue
        l,r = words(bs[:i],ps[:i])
        f,g = words([4,4],[1,2])
        x = change(len(O+l),f,5760)
        y = change(K-len(g+r+O+(O+A)*k),g,-5598720)
        if out:
            j,x0,y0,_ = out[-1]
            assert i-j in (2,4)
            C,D = (2**25,3**14) if i-j==2 else (2**47,3**26)
            assert (3**(5*(i-j))*x-2**(13*((i-j)//2))*x0) % (1<<K) == 0
            assert (C*y-D*y0) % (1<<K) == 0
        out.append((i,x,y,(x+y)*(M>>K)%M))
    return ps,base,M,out


def geometry(bs,b,main,k,ps):
    ll,rr = pieces(bs,b,main,k,ps,False)
    l,v,w = affine(ll)
    h,t,f = affine(rr)
    return F(v,l), F(w,l), F(t,h), F(f,h)


def limits(a,c,tail,z,upper):
    # Enclose finite C hull by using six known levels then 0 or 18/5.
    terms = []
    for b in tail[:6]:
        terms.append((15*a*c/(4*z)-F(20,9),F(4,9)*F(8,9)**(0 if upper else b)))
        a *= F(81,128)*F(9,8)**b
    r = F(18,5) if upper else F(0)
    for t,u in reversed(terms):
        r = t+u*r
    return r


def check(mask, conflict):
    from itertools import islice
    n,q,t,T,gl,gh = next(islice(convergents(10300),1392,None))
    # t < (n-qg)ln(2) < T
    zl,zh = 1-T,1-t+T*T/2
    assert F(9,10)<zl<zh<1 and q.bit_length()==4747
    k = 2
    bs,b,main = structure(254,k,n,q,gl,gh)
    ps,base,M,out = switches(bs,b,main,k)
    assert mask.bit_length() <= len(out)
    m = base
    for i,(pos,x,y,delta) in enumerate(out):
        if mask>>i&1:
            ps[pos:pos+2] = [2,1]
            m += delta
    m %= M
    print('bits n q m M',*(v.bit_length() for v in (n,q,m,M)),
          'switches',len(out),'chosen',mask.bit_count())
    for j in range(k+1):
        L,R = pieces(bs,b,main,j,ps,False)
        r,U = residue(L,R)
        assert 0<m==r<U and residue(L+O,H+R)==(m,12*U)
        a,c,d,f = geometry(bs,b,main,j,ps)
        u,y = a*m+c,(m-f)/d
        assert u.denominator == y.denominator == 1 and m<u<y<9*u/8
        assert 1 < zl/(a*d) < zh/(a*d) < F(9,8)
        assert a*U*(1-zh)>3
        assert F(5,9)*zh < a*d*y-zh*u < a*d*y-zl*u < 5-4*F(8,9)**5
        low,high = (y+5)*a*d/zh-u-5,(y+5)*a*d/zl-u-5
        # Six levels with maximal/minimal possible remainder bound
        # the true lower endpoint from above and upper from below.
        left = limits(a,d,main[j:],zl,False) + F(18,5)*(F(4,9)*F(8,9)**3)**6
        right = limits(a,d,main[j:],zh,True) - F(18,5)*F(4,9)**6
        print('cut',j,'floor modulus/m',U//m,'C endpoints and target x1000',
              *(int(1000*v) for v in (left,low,high,right)))
        if j < k or not conflict:
            assert left < low < high < right
        if j==k-1 and conflict:
            # Even the lowest competing interval (p=3) starts above the target.
            assert main[j]==4
            start = limits(a,d,main[j:],zh,False)
            gap = F(4,9)*(F(8,9)**3-F(8,9)**4)*F(10,9)
            assert high < start+gap
            possible = []
            for p in range(5):
                l,r = words([main[j]],[p])
                if residue(L+l+O,H+r+R)[0]==m:
                    possible.append(p)
                    assert residue(L+l+O+'1',Z+r+R)[0]==m
            assert possible==[1]
            print('next placement by CRT',possible,'by hull [4]')
        if j==k:
            assert 12*U==M
            if conflict:
                assert high < limits(a,d,main[j:],zh,False)
            else:
                assert ((9*int(u)+5)//4)%2 == ((16*int(y)-1)//3)%3 == 0
                print('extra bit and backward residue both zero')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check(0x2a14af3b6a0392c354800,False)
    check(0x198074d55ccd7099f6400,True)
