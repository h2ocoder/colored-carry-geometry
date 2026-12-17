"""Integer checks of the active-support converse. Python 3.10+, standard library."""
from math import gcd,lcm,prod
from rank_cyclotomic_mask import prime_factors,levels,mask,numerator,padding


def totient(d):
    f=d
    for p in prime_factors(d):
        f=f//p*(p-1)
    return f


def targets(k,merge=True):
    a=[]
    for p in prime_factors(k):
        t=p
        while k%(t*p)==0:
            t*=p
        a.append(t)
    if merge and k>2 and a[0]==2:
        a=[2*a[1]]+a[2:]
    return a


def brute(k):
    best={1:0}
    for d in range(2,k+1):
        if k%d:
            continue
        for m,c in tuple(best.items()):
            j=lcm(m,d)
            best[j]=min(best.get(j,k),c+totient(d))
    return best[k]


def dimension(b):
    # Sum over primitive d-th roots of |F|^2 via integer Ramanujan sums.
    k=len(b)
    energy={}
    for d in range(1,k+1):
        if k%d:
            continue
        total=d*sum(sum(b[j::d])**2 for j in range(d))
        z=total-sum(u for e,u in energy.items() if d%e==0)
        assert z>=0
        energy[d]=z
    return [d for d,v in energy.items() if d>1 and v]


def verify(k,q,p,binary):
    X,Y=2**p,3**q
    S=targets(k,not binary)
    r=len(S)
    a=[8*j*p//q for j in range(r+1)]
    if binary:
        marker='1'+'2'*8+'1'
        opts={0:'12',1:'21'}
        patterns=[([1]*(d//max(prime_factors(d)))+[0]*(d-d//max(prime_factors(d))))*(k//d)
                  for d in S]
    else:
        marker='13331111'
        opts={-1:'2113',0:'1321',1:'3121'}
        patterns=[mask(d)*(k//d) for d in S]
    tail=marker+padding(q-8*r-len(marker),p-a[-1]-sum(map(int,marker)))
    lead,s0=numerator(opts[0])
    t=(numerator(opts[1])[0]-lead)*3**(q-8*(r-1)-len(opts[0]))
    fills=[padding(8-len(opts[0]),a[j+1]-a[j]-s0) for j in range(r)]
    B=numerator(''.join(opts[0]+f for f in fills)+tail)[0]
    b=[]
    words=[]
    for i in range(k):
        b.append(sum(2**a[j]*3**(8*(r-1-j))*patterns[j][i] for j in range(r)))
        w=''.join(opts[h[i]]+f for h,f in zip(patterns,fills))+tail
        assert len(w)==q and numerator(w)==(B+t*b[-1],p)
        words.append(w)
    seq=''.join(words)
    assert (seq+seq).find(seq,1)==k*q
    assert dimension(b)==sorted(S)
    C,A=numerator(seq)
    D=X**k-Y**k
    assert A==k*p and D>0 and gcd(t,D)==1
    factors=levels(k,X,Y)
    inactive=prod(v for d,v in factors.items() if d>1 and d not in S)
    assert C%inactive==0
    # At 1, the product for all d>1 dividing k is k.
    u=1
    for d in factors:
        if d>1 and d not in S and len(list(prime_factors(d)))==1:
            u*=next(prime_factors(d))
    total=B*k+t*sum(b)
    assert total%u==0
    B0=(X-Y)//gcd(X-Y,total//u)
    den=D//gcd(C,D)
    mass=sum(map(totient,S))
    E=k*sum(x*x for x in b)-sum(b)**2
    assert den%B0==0 and den//B0<=prod(factors[j] for j in S)
    assert (den//B0)**2 * E**mass >= (Y*Y*mass)**mass
    g=gcd(t,D)
    W=max(b)-min(b)
    assert g*den*W >= (2 if k>=3 else 1)*X+Y
    num=C//gcd(C,D)
    z=[]
    first=num
    for bi in b:
        zi,r=divmod(num-first,t//g)
        assert r==0
        z.append(zi)
        num,r=divmod(Y*num+(B+t*bi)*den,X)
        assert r==0
    assert num==first and len(set(z))==k
    jumps=sum((z[i]-z[i-1])**2 for i in range(k))
    var=k*sum(zi*zi for zi in z)-sum(z)**2
    assert (g*den)**2*E == k*X*Y*jumps+(X-Y)**2*var
    assert jumps>=4*k-6 and 12*var>=k*k*(k*k-1)
    print('cap',2 if binary else 3,'k',k,'levels',S,'mass',mass,
          'extra denominator bits',(den//B0).bit_length())


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    for q in range(2,1024):
        Y=3**q
        X=1<<Y.bit_length()
        assert (X-Y)*2**q > X
    assert 6*10**85*146**11 < 10**110
    assert (1<<1024)-1>16*(6*10**85)**2*(14*1024)**11
    assert 1025**11 < 2*1024**11
    for k in range(2,501):
        assert brute(k)==sum(map(totient,targets(k)))
    for k in (2,6,8,12,15,18,30,60,90):
        for binary in (False,True):
            verify(k,200,317,binary)
