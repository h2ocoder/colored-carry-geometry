"""One full four-pair interval after uniqueness. Python 3.10+, no packages."""
from fractions import Fraction as F
from math import gcd

BITS = 400000
S = 1 << BITS
D0, D = 9726, 9734
# Bit i switches pair i from (1,2) to (2,1), innermost pair first.
MASK = int(
    '6b2c72bb4b3ca05bd4ade1e620410a5129c32189eda6f5f84040121ee400a97124a2035526e0'
    '27756940df7913084b5b8e7c2c6a18d2e138206bc16e725de81b344a1ee81181acc336f903b0'
    '70489804190be5234df2f958a903dd40ac02e6450fdc00a46d277a25ea2580f4096bf1a9bc41'
    '6e7afa1f97479bf2d928296eb108572db0d0a69385ced7504179aa1ad9a83bcb198dc656ff46'
    '68f5a1d6a2f3da558cfee170c6f6fbbd2445e8bfd76b20eafd21db6ea9cb8c3c9e1a8bb10078'
    '4b1d6d66c36c4984d9d9d797aac06e4ab2e5189cef92dc3455b6698555834afe1389ff322d18'
    '8d115cb0790187dbaa45fbfbd6c5e8a5b4bfa8e93649f2bda02c9fce42c950cc06c034a332d1'
    '8916cf2af4b34fd487764568c601eeeb8cc741b2a67710d8f330c24839aeddc2bea7d0da3f38'
    '37f2ba593473ef3b8a757af982e0b2028dc5cde0a6ee0c2f9c8adab3a90d61bf51f65dd32395'
    'd895ddadc8617c24def44a710ea7f1d76d5b7c8f6cfca962553fca0c68d56ccb7819e7cb39e6'
    '7bb517f813c3876e8bd3899dbb78fbe3347a31f927feb4c52ea689438c84f22dde37455bcda8'
    'd48ed6dbecdbda4b988f2d743cde3bb7b002460d0910c4fe361883f732681334fac03fcdafd7'
    '905cc29339c332b060b9dada5fe2c9445dd307e4311301b7be4c1751975b55aa2b017a8952d5'
    '16b66eea8793bae6a683ced6703d4bcda676e71632fd6a342a412b80bdb5544e00eeaa44e620'
    '92d9695f29715b75e150ed71d4a6a8023a4b750ecabf6ece0cab8e603f19f52332b43f0733b0'
    '87bfe974b5e4603291310e863d9444c70fefb5d7b4e842002a5b9bfae3ecea10693e81deea84', 16)


def log_bounds(d):
    # log((d+1)/(d-1)) from the first N odd reciprocal terms.
    # Each interval [l,h) returns (A,B,P), with P=d^(2(h-l)),
    # A/(BP) = sum_{k=l..h-1} d^(-2(k-l))/(2k+1).
    def block(l, h):
        if h-l == 1:
            return d*d, 2*l+1, d*d
        m = (l+h)//2
        a,b,p = block(l,m)
        c,f,r = block(m,h)
        return a*f*r+c*b, b*f, p*r

    N = BITS//(2*d.bit_length()-2)+2
    a,b,p = block(0,N)
    # Full sum after N terms has tail bounded by 3/P.
    assert p > 3*S
    a,b = 2*a,d*b*p
    k = max(b.bit_length()-BITS-32, 0)
    A,B = a>>k,b>>k
    return A*S//(B+1), (A+1)*S//B+2


def reduce_pair(a,b,k):
    # Heuristic fast Euclidean reduction. Only proposes (n,q).
    # Exact inequalities and Legendre's criterion certify the result.
    shift = max(0, a.bit_length()-2*k-256)
    a >>= shift
    b >>= shift
    if k <= 512:
        u,v,w,x = 1,0,0,1
        while abs(x).bit_length() < k:
            t,r = divmod(a,b)
            a,b = b,r
            u,v,w,x = w,x,u-t*w,v-t*x
        return u,v,w,x
    u,v,w,x = reduce_pair(a,b,k//2)
    r,s,t,h = reduce_pair(u*a+v*b,w*a+x*b,k-k//2)
    return r*u+s*w,r*v+s*x,t*u+h*w,t*v+h*x


def parameters():
    L,H = log_bounds(3)
    U,V = log_bounds(17)
    i,j,k,l = reduce_pair(L,U,180000)
    a,b = i*L+j*U,k*L+l*U
    while abs(l).bit_length() < 181436:
        t,r = divmod(a,b)
        a,b = b,r
        i,j,k,l = k,l,i-t*k,j-t*l
    n,q = abs(k),abs(l)
    lo,hi = n*L-q*V,n*H-q*U
    assert (n.bit_length(),q.bit_length()) == (181434,181436)
    assert gcd(n,q)==1 and 0<lo<hi and 2*q*hi<L
    print("upper convergent",n.bit_length(),q.bit_length())
    return L,H,U,V,lo,hi


def check():
    L,H,U,V,lo,hi = parameters()
    # Bound 1-exp(-delta*log(2)) on scale S.
    lo -= (hi*hi+2*S-1)//(2*S)
    assert 0<lo<hi<S
    # Counts by directed integer intervals. Retain 64 bits only here.
    l,h,u,v = (a>>(BITS-64) for a in (L,H,U,V))
    h+=1
    v+=1
    assert hi < 1<<(BITS-64)
    Q = [0]
    for i in range(1,D+12):
        z = (i*l-1)//v
        assert z == i*h//u
        Q.append(z)
    bs = [j-i-2 for i,j in zip(Q,Q[1:])]
    assert Q[D0]==57237 and Q[D]==57284
    assert set(bs)=={3,4}
    assert [j for j in range(D0,D+1,2) if 3 in bs[j:j+2]]==[D0,D]
    assert bs[D0-1]==bs[D-1]==4
    # Affine flanks (b*m+c)/a and (j*y+f)/h.
    a,b,c,h,j,f = 1,1,0,1,1,0
    last = []
    for i in range(D):
        p = 1+((i&1) ^ (MASK>>((D-i-1)//2)&1))
        r = bs[i]-p
        den,num = 4*8**p,9**(p+1)
        c = num*c+(25*9**p-5*den)*a
        a *= den
        b *= num
        den,num = 32*8**r,9**(r+1)
        f = f*den+(5*num-5*(den//4))*j
        h *= den
        j *= num
        if i>=D0:
            last.append((p,r))
        if i+1==D0:
            # Uniqueness in a width-one d interval using padded classes.
            assert 72*(a*h)*lo > S
    assert b*j==9**Q[D] and a*h==1<<(3*Q[D]+D)
    # Solve both congruences and choose the lift near d=9/4.
    m0 = (7*a-c)*pow(b,-1,8*a)%(8*a)
    m1 = (j+f)*pow(h,-1,9*j)%(9*j)
    M = 72*a*j
    R = m0+8*a*((m1-m0)*pow(8*a,-1,9*j)%(9*j))
    guess = ((9*b*j+4*b*f+4*c*h)*S-4*c*h*lo)//(4*lo*b*h)
    m = R+M*((guess-R+M//2)//M)
    x,rx = divmod(b*m+c,a)
    y,ry = divmod(h*m-f,j)
    assert not rx and not ry and x%8==7 and y%9==1
    assert m>M and m.bit_length()==181439
    # True d = y - z*a*h*x/(b*j). Strict directed bounds.
    low = y*b*j*S-(S-lo)*a*h*x
    high = y*b*j*S-(S-hi)*a*h*x
    den = b*j*S
    assert 227660*den < low*100000 < high*100000 < 227661*den
    assert bs[D]==3 and x%256==239 and y%729==667
    assert (9*x+25)%256==128 and (4*y+5)%243==0 and (4*y+5)%729
    assert (9*(9*x+25)//32-5)%8==7       # left p=1
    assert (64*(4*y+5)//81-5)%9==1       # inverse r=1, hence p=2
    # Both paired extremes bracket the target, even with a free
    # shifted tail in [0,5] after five pairs.
    assert 1011304*b*j*S < (S-hi)*a*h*10**6
    assert (S-lo)*a*h*10**6 < 1011305*b*j*S
    for start in (F(1011304,10**6),F(1011305,10**6)):
        for pair,rest,tail in [((1,2),(1,2),0), ((1,2),(2,1),5),
                               ((2,1),(1,2),5)]:
            lam = start
            shifts = []
            for count,p in zip(bs[D:D+10],pair+rest*4):
                shifts.append((F(15,4)-F(20,9)*lam,F(9,32)*F(9,8)**(count-p)))
                lam /= F(9,8)**(count+2)/2
            for offset,rate in reversed(shifts):
                tail = offset+rate*tail
            d = tail+5*(start-1)
            if pair==(2,1):
                assert d<F(223,100)
            elif rest==(1,2):
                assert d>F(227661,100000)
            else:
                assert d<F(227660,100000)
    # Rewind the final eight layers, testing the floor and
    # the two valuation identities directly at each parent.
    signs = ['-']  # d < 2.5 at D
    for back,(p,r) in enumerate(reversed(last),1):
        den,num = 4*8**p,9**(p+1)
        x,rx = divmod(den*(x+5)-25*9**p,num)
        a //= den
        b //= num
        den,num = 32*8**r,9**(r+1)
        y,ry = divmod(num*(y+5)-5*(den//4),den)
        h //= den
        j //= num
        assert not rx and not ry
        assert 2*b*j*S < y*b*j*S-(S-lo)*a*h*x
        assert y*b*j*S-(S-hi)*a*h*x < 3*b*j*S
        if back%2 == 0:
            below = 2*(y*b*j*S-(S-hi)*a*h*x) < 5*b*j*S
            above = 2*(y*b*j*S-(S-lo)*a*h*x) > 5*b*j*S
            assert above or below
            signs.append('+' if above else '-')
        assert (9*x+25)%2**(5+3*p)==2**(4+3*p)
        assert (4*y+5)%3**(3+2*r)==0 and (4*y+5)%3**(4+2*r)
    signs = ''.join(reversed(signs))
    assert signs in ('-+++-','-++--')
    print("pair-cut signs of d - 5/2",signs)
    print("m bits",m.bit_length(),"M bits",M.bit_length())
    print("reset cuts",D0,D,"final 2.27660 < d < 2.27661")
    print("next valuations",7,5,"binary and paired hull require p=1, ternary p=2")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
