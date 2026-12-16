"""Exact real and arithmetic phase checks. Python 3.10+, standard library."""
from fractions import Fraction as F

O, A, S, H, Z = '11', '110', '1', '1000', '11000'
R = F(9,8)
G = [R**(b+2)/2 for b in range(6)]
t = [F(9,32)*R**k for k in range(5)]


def affine(w):
    den, num, c = 1, 1, 0
    for bit in w:
        if bit == '1':
            num, c = 3*num, 3*c+den
        den *= 2
    return den, num, c


def orders(b):
    for p in range(b+1):
        yield O+A*p, A*(b-p)+Z
        if p < b:
            yield O+A*p, A*(b-p-1)+S+A+H
    yield O+A*b+S, H


def intervals(h, a=F(1), b=R, lower=F(1), f=F(1), w=()):
    if not h:
        yield w,a,b
        return
    for c in (3,4):
        k=f*G[c]
        lo,hi=max(a,k*lower),min(b,k*R)
        if lo < hi:
            yield from intervals(h-1,lo,hi,lower,k,w+(c,))


def error(w,ps,slope,tail,shift=False):
    # Outward e=Y-lambda X, optionally converted to d=y-lambda u.
    assert len(w)==len(ps)
    for c in w:
        slope /= G[c]
    for c,p in zip(reversed(w),reversed(ps)):
        slope *= G[c]
        tail=F(15,4)-F(20,9)*slope+t[c-p]*tail
    return tail if shift else tail+5*(slope-1)


def range_d(h,a,b,prefix=(),paired=True,lower=F(1)):
    # For fixed placement, d is linear in the starting slope.
    out=[]
    for w,l,r in intervals(h,a,b,lower):
        if paired:
            k=(h-len(prefix))//2
            pp=(prefix+(2,1)*k, prefix+(1,2)*k)
        else:
            pp=(w,(0,)*h)
        for ps,tail in zip(pp,(0,5)):
            out.extend(error(w,ps,v,tail) for v in (l,r))
    return min(out),max(out)


def check_floor():
    L=F(99,100)
    assert G[2]*R<L and G[4]**5/R<L and G[4]**5<R
    assert F(15,4)-F(20,9)*L+5*t[4]<5
    K=5-4*F(8,9)**5
    assert R*K/L<4
    assert len(list(intervals(5,L,R,L)))==6
    lo,hi=range_d(5,L,R,paired=False,lower=L)
    assert F(201,100)<lo<hi<F(2994,1000)
    for k in range(2,6):
        w=(4,)*k
        assert 2<error(w,w,G[4]**k,0)
        assert error(w,(0,)*k,G[4]**k,0)<3
    assert 1<error((4,),(4,),G[4],0)<2
    assert F(9,8)**5<2 and F(9,8)**6>2
    for b in (3,4):
        for left,right in orders(b):
            a,v,c=affine(left+right)
            assert F(v,a)==G[b] and F(c,a)>1
            a,v,c=affine(right)
            assert F(v,a)>=F(3,16) and c%2
            for y in range(1,20,2):
                if y%3!=1: continue
                out=(v*y+c)*pow(a,-1,9)%9
                assert out==(1 if right.endswith(Z) else 7)
        for p in range(b+1):
            right=t[b-p]
            for v in (max(L,L*G[b]),min(R,R*G[b])):
                D=F(15,4)-F(20,9)*v+5*(v-1)-5*right*(v/G[b]-1)
                assert 0 < (2-D)/right < (3-D)/right < 6
    print('all three orders checked; standard long-line d in (2.01,2.994)')


def check_clock():
    h=G[4]
    assert h**8<R<h**9
    assert range_d(6,F(1),h**2)[1]<F(2474,1000)
    assert range_d(6,h**4,R)[0]>F(2517,1000)
    assert range_d(6,h**2,h**3,(1,2))[0]>F(2511,1000)
    assert range_d(6,h**2,h**3,(2,1))[1]<F(2488,1000)
    print('reset gaps 4 or 5 pairs, both middle signs proved')


def shifted(prefix,a=F(1),b=R):
    lows,highs=[],[]
    for w,l,r in intervals(len(prefix)+14,a,b):
        lows.append(error(w,prefix+(2,1)*7,r,0,True))
        highs.append(error(w,prefix+(1,2)*7,l,5,True))
    return min(lows),max(highs)


def return_gaps(lower):
    remaining=[(lower,R)]
    out=[]
    for k in range(2,176,2):
        for i in range(k+1):
            f=G[4]**k/R**i
            l,r=lower*f,R*f
            nxt=[]
            for a,b in remaining:
                if l>=b or r<=a:
                    nxt.append((a,b))
                    continue
                out.append((max(a,l),min(b,r),k))
                if a<l: nxt.append((a,l))
                if r<b: nxt.append((r,b))
            remaining=nxt
        if not remaining: break
    assert not remaining
    return [k for a,b,k in sorted(out)]


def check_shifted():
    for prefix,low,high in [((),2008,2389),((1,),2075,2420),((2,),1983,2314),
                            ((2,1,2),2004,2314)]:
        x,y=shifted(prefix)
        assert F(low,1000)<x<y<F(high,1000)
    a,b=F(11202,10000),F(11213,10000)
    assert shifted((2,2,1),b=a)[0]>2 and shifted((2,2,1),a=b)[1]<2
    assert return_gaps(a)==[26,148,122] and return_gaps(b)==[26,174,148]
    print('shifted phase windows in increasing slope order',return_gaps(a),return_gaps(b))


def check_examples():
    # Exact offsets for two paired schedules in one 113-node proper block.
    n=113
    q=0
    bs=[]
    for i in range(1,n+1):
        q0=q
        while 9**q < 2**(3*q+i): q+=1
        bs.append(q-q0-2)
    assert bs[0]==4
    # Two individual words. Compute the whole affine offset independently.
    signs=[]
    for pattern in [(1,2),(2,1)]:
        w=O+A*4+Z
        cuts=[]
        ps=pattern*56
        for b,p in zip(bs[1:],reversed(ps)):
            w=O+A*p+w+A*(b-p)+Z
            d,v,c=affine(w)
            assert 2*d<c<3*d and d<v and 8*v<9*d
            cuts.append((F(v,d),2*c>5*d))
        cuts=cuts[::-2][:-2]
        reset=[i for i,(v,s) in enumerate(cuts) if v<G[4]**2]
        assert all(b-a in (4,5) for a,b in zip(reset,reset[1:]))
        assert {b-a for a,b in zip(reset,reset[1:])}=={4,5}
        for a,b in zip(reset,reset[1:]):
            word=[s for v,s in cuts[a+1:b+1]]
            assert word[0] and not word[-1] and word==sorted(word,reverse=True)
        signs.append(''.join('+' if s else '-' for v,s in cuts))
    assert signs[0]!=signs[1]
    print('same counts, signs of d-5/2 at successive pair cuts')
    for s in signs: print(s)


def valuation(x,p):
    assert x>0
    v=0
    while x%p==0:
        x//=p
        v+=1
    return v


def lookahead():
    mu=F(3**10,2**13)
    lo,hi=F(10448,10000),F(10455,10000)
    (w,a,b),=intervals(29,lo,hi)
    assert (a,b)==(lo,hi)
    start=(2,1,2,1,1,2)
    assert error(w[:10],start+(1,2)*2,a,5)<F(5,2)
    assert error(w[:10],start+(2,1)*2,b,0)>F(5,2)
    assert F(49,1000)<t[1]*F(5,4)/8
    assert F(69,1000)>t[2]*F(55,36)/8
    assert (F(49,1000)-F(69,1000)*R/(mu-1))/R>F(3,100)
    jump=F(15,4)*(R-1)*R
    assert 2*jump*mu/(mu-1)<2
    assert F(3,100)*mu**4>14
    # Two actual integer paths, same counts, equal first three pairs.
    # Use parity lifting for the entire word to get an odd endpoint.
    i=3141
    signs=[True,False]
    counts=[]
    nine=1
    q0=0
    for j in range(1,i+1):
        last=q0
        while nine<2**(3*q0+j):
            q0+=1
            nine*=9
        counts.append(q0-last-2)
    assert counts[0]==4
    slope=F(nine,2**(3*q0+i))
    assert lo<slope<hi
    for tail,sign in zip(((1,2),(2,1)),signs):
        ps=start+tail*((i-7)//2)
        word=O+A*4+Z
        for b,p in zip(counts[1:],reversed(ps)):
            word=O+A*p+word+A*(b-p)+Z
        a,v,c=affine(word)
        assert F(v,a)==slope and (2*c>5*a)==sign
        x=(a-c)*pow(v,-1,2*a)%(2*a)
        y,r=divmod(v*x+c,a)
        assert not r and y%2 and x%2 and y>x
    print('opposite timing after three common pairs on',i,'nodes')


def integer_paths():
    # All four-node lines with b=4. Choose the input by parity lifting.
    # These are integer fragments, not returns.
    from itertools import product
    m=0
    for outer in product(orders(4),repeat=3):
        for terminal in (O+A*4+Z,O+A*3+S+A+H):
            w=terminal
            inner=[w]
            for l,r in reversed(outer):
                w=l+w+r
                inner.append(w)
            a,b,c=affine(w)
            x=(a-c)*pow(b,-1,2*a)%(2*a)
            assert x%2
            ys=[]
            for j,w in enumerate(reversed(inner)):
                a,b,c=affine(w)
                y,rem=divmod(b*x+c,a)
                assert not rem and y%2
                assert y==2*((b*x)//(2*a))+3
                assert y%9==(1 if w.endswith(Z) else 7)
                if 0<j<len(outer) and all(
                        L in (O+A,O+2*A) and R.endswith(Z)
                        for L,R in outer[j-1:j+1]):
                    assert x%1152==751 and y%5184==3259
                    slope=F(b,a)
                    B=slope*x%5184
                    T=(y/slope)%1152
                    assert 3259-B==F(c,a)==slope*(T-751)
                ys.append(y)
                if j==len(outer):
                    break
                l,r=outer[j]
                if r.endswith(Z):
                    assert 2*valuation(9*x+25,2)+3*valuation(4*y+5,3)==41
                d,f,g=affine(l)
                x,rem=divmod(f*x+g,d)
                assert not rem and x%2
            for (l,r),y,child in zip(outer,ys,ys[1:]):
                d,f,g=affine(r)
                assert (d*y-g-f*(child%9))%(9*f)==0
                assert d*y==g+f*child
            m+=1
    print(m,'integer fragments, both terminal orders, all floor and phase checks')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check_floor()
    check_clock()
    lookahead()
    check_shifted()
    integer_paths()
    check_examples()
