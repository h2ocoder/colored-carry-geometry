"""Exact primitive-cycle and denominator checks for Rank-cyclotomic-mask.md."""
from math import gcd,prod


def prime_factors(k):
    p=2
    while p*p<=k:
        if k%p==0:
            yield p
            while k%p==0:
                k//=p
        p+=1
    if k>1:
        yield k


def mask(k):
    f=[1]+[0]*(k-1)
    for p in prime_factors(k):
        f=[v-f[i-k//p] for i,v in enumerate(f)]
    assert all(x in (-1,0,1) for x in f)
    return f


def cap2_mask(k):
    h=[8]*17+[-17]*8
    assert sum(h)==0 and len(h)==25
    high=[]
    for p in prime_factors(k):
        assert p==2 or p>=29
        d=1
        while k%(p*d)==0:
            d*=p
        high.append((p,d//p))
    b=[]
    for i in range(k):
        sign,index=1,0
        for p,d in high:
            j=(i//d)%p
            if p==2:
                sign*=(-1)**j
            elif j<25:
                index+=j
            else:
                sign*=(-1)**(j-25)
        b.append(sign*h[index%25])
    for p,_ in high:
        assert all(sum(b[j::k//p])==0 for j in range(k//p))
    assert (b+b)[1:1+k]!=b
    assert all(b!=b[k//p:]+b[:k//p] for p,_ in high)
    return b


def padding(size,total):
    assert size<=total<=2*size
    return ''.join(str((i+1)*total//size-i*total//size) for i in range(size))


def numerator(w):
    a=c=0
    for e in w:
        c=3*c+(1<<a)
        a+=int(e)
    return c,a


def levels(k,X,Y):
    phi={}
    for d in range(1,k+1):
        if k%d:
            continue
        z=X**d-Y**d
        f=prod(t for j,t in phi.items() if d%j==0)
        phi[d],r=divmod(z,f)
        assert not r
    return phi


def verify(k,q,p,cap2=False):
    X,Y=2**p,3**q
    assert X>Y>k
    if cap2:
        base={-8:'2111212',8:'2112211',-17:'1122112',17:'1222111'}
        for i,w in base.items():
            assert numerator(w)==(4173+58*i,10)
        tail='1'+'2'*8+'1'+padding(q-17,p-28)
        b=cap2_mask(k)
        B=4173*3**(q-7)+(1<<10)*numerator(tail)[0]
    else:
        assert gcd(k,X-Y)==1
        base={-1:'2113',0:'1321',1:'3121'}
        for i,w in base.items():
            assert numerator(w)==(157+54*i,7)
        tail='1331'+padding(q-8,p-15)
        b=mask(k)
        B=numerator(base[0]+tail)[0]
    blocks=[base[x]+tail for x in b]
    assert all(len(w)==q and sum(map(int,w))==p for w in blocks)
    word=''.join(blocks)
    assert (word+word).find(word,1)==len(word)
    D=X**k-Y**k
    C,A=numerator(word)
    assert A==k*p and C%2 and C%3
    phi=levels(k,X,Y)
    assert D==prod(phi.values())
    den=D//gcd(C,D)
    assert den==phi[k]*((X-Y)//gcd(X-Y,B))
    assert C%prod(val for d,val in phi.items() if 1<d<k)==0
    if k==10:
        # Order of X/Y mod 5 is two. Exactly one five survives.
        assert (X+Y)%5==0 and D%25==0 and den%5==0 and den%25
    z=lo=hi=C
    for a in map(int,word):
        t=3*z+D
        assert t&-t==1<<a
        z=t>>a
        lo=min(lo,z)
        hi=max(hi,z)
    assert z==C
    print('k, steps, floor(min), floor(max/min), raw bits, reduced bits',
          k,len(word),lo//D,hi//lo,D.bit_length(),den.bit_length())


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    for k,q,p in ((2,20,32),(3,22,35),(4,58,92),(6,29,46),(8,41,65),
                  (9,41,65),(10,1477,2341),(12,200,317),(15,253,401),(30,253,401)):
        verify(k,q,p)
    cap2_mask(2**2*29*31*37)
    cap2_mask(29*31)
    verify(58,41,65,True)
