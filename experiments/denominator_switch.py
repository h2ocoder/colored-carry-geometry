"""Exact two-period cancellation and one flipped pair. Standard library.
The 23,83 certificate does not build the 47-million-bit return offsets.
"""
from math import gcd


def compose(word):
    A=C=0
    for a in word:
        C=3*C+(1<<A)
        A+=a
    return A,C


def arc(m,left,right):
    x=y=m
    f=[x]
    r=[y]
    for a,b in zip(left,reversed(right)):
        x,e=divmod(3*x+1,2**a)
        y,u=divmod(2**b*y-1,3)
        assert e==u==0 and gcd(x*y,6)==1 and min(x,y)>m
        f.append(x)
        r.append(y)
    return r[::-1]+f[1:]


def base(b,h):
    V=3**b
    a=V.bit_length()
    U=2**a
    T=U-V
    assert gcd(a,b)==1 and 0<T and (V-T*b)>0
    # Partial sums floor(i log2(3)). Compute integers only.
    z=1
    A=[0]
    for _ in range(1,b):
        z*=3
        A.append(z.bit_length()-1)
    A.append(a)
    w=[y-x for x,y in zip(A,A[1:])]
    assert set(w)=={1,2} and sum(w)==a
    L=b//10
    lock=L//2
    left,right=w[:h],w[-h:]
    i,c=compose(left)
    j,d=compose(right)
    M=1<<(i+1)
    F=3**h
    r=((1<<i)-c)*pow(F,-1,M)%M
    r+=M*((d-(1<<j)*r)*pow(M<<j,-1,F)%F)
    lo=b*V//(18*T)+1
    m=r+((lo-r+M*F-1)//(M*F))*M*F
    if ((m<<j)-d)%(3*F)==0:
        m+=M*F
    assert 18*T*m>b*V>15*T*m
    print('integer arc',arc(m,left,right))

    def candidate(K):
        r=b-h-K-2*L
        n=A[b-h]-A[K]-3*L-r
        assert 0<n<r
        word=w[:K]+[1,2]*L+[1]*(r-n)+[2]*n+right
        assert len(word)==b and sum(word)==a
        return word

    l,u=h,b//2
    assert compose(candidate(l))[1]<m*T<compose(candidate(u))[1]
    while u>l+1:
        k=(l+u)//2
        if compose(candidate(k))[1]<=m*T:
            l=k
        else:
            u=k
    K=l
    assert w[K]==2
    word=candidate(K)
    _,C=compose(word)
    weight=(1<<(A[K]+1))*3**(b-K-2)
    for j in range(lock):
        if C+weight<=m*T:
            word[K+2*j:K+2*j+2]=[2,1]
            C+=weight
        assert weight%9==0
        weight=8*(weight//9)
    assert compose(word)==(a,C)
    # The last free swaps have total possible weight <= 9*weight.
    assert 0<=m*T-C<=9*weight
    err=9*weight
    precision=(T//err).bit_length()-1
    assert (err<<precision)<T
    slots=[K+2*(lock+j) for j in range(3)]
    deltas=[]
    for j,l in enumerate(slots):
        assert word[l:l+2]==[1,2]
        alt=word.copy()
        alt[l:l+2]=[2,1]
        B,D=compose(alt)
        assert B==a and D-C==weight*8**j//9**j and gcd(D-C,T)==1
        deltas.append(D-C)
    # Every possible internal prefix has slope strictly above 1.
    high=word.copy()
    for pos in slots:
        high[pos:pos+2]=[2,1]
    e=0
    for j,t in enumerate(high[:-1],1):
        e+=t
        assert e<=A[j]
    print('a,b,h,m,K,free start,precision',a,b,h,m,K,slots[0],precision)
    return U,V,C,deltas,word,slots


def check(b,h,p,r,full):
    U,V,C,deltas,word,slots=base(b,h)
    T=U-V
    a=U.bit_length()-1
    k=p*r
    assert p!=r and p>1 and r>1
    assert all(n%j for n in (p,r) for j in range(2,n))
    # T*(C_total/D) = C + d1*V^(p-1)/H_p + d2*V^(r-1)/H_r.
    # The optional GMP checker computes the larger gcd efficiently.
    # D >= 2^(N-a)*T, H_j < j*2^(a*(j-1)).
    lower=a*(k-1)+T.bit_length()-1
    upper=T.bit_length()+a*(p+r-2)+k.bit_length()
    assert lower>upper
    print('periods',p,r,'s,N',b*k,a*k)
    print('D >= 2^',lower,'first denominator < 2^',upper,
          'flipped denominator > 2^',lower-upper)
    if not full:
        assert 100*upper<6*lower
        assert 20*k*T<U   # 1-(V/U)^k < 1/20
        return
    hp,hr=((U**j-V**j)//T for j in (p,r))
    assert gcd(hp,hr)==1
    B=C*hp*hr+deltas[0]*V**(p-1)*hr+deltas[1]*V**(r-1)*hp
    assert gcd(B,hp*hr)==1
    D=U**k-V**k
    assert D%(T*hp*hr)==0
    phi=D//(T*hp*hr)
    gs=[]
    for flipped in (0,1):
        W=A=0
        for i in range(k):
            t=word.copy()
            for l,f in zip(slots,(i%p==0,i%r==0,flipped and i==0)):
                if f:
                    t[l:l+2]=[2,1]
            block_bits,off=compose(t)
            W=V*W+(off<<A)
            A+=block_bits
        assert A==k*a
        if not flipped:
            assert W*(T*hp*hr)==B*D
        else:
            assert W-prev==deltas[2]*V**(k-1)
        prev=W
        g=gcd(W,D)
        gs.append(g)
        assert (gcd(phi,W)==(phi if not flipped else 1))
        if not flipped:
            assert D//g==T*hp*hr//gcd(T,B)
        print('flip',flipped,'cancelled bits',g.bit_length(),
              'denominator bits',(D//g).bit_length())
    assert gcd(*gs)==1


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    import sys
    if sys.argv[1:]==['--gmp-input']:
        from contextlib import redirect_stdout
        with redirect_stdout(sys.stderr):
            *_,word,slots=base(15601,6)
        print(''.join(map(str,word)),*slots)
    else:
        check(15601,6,5,7,True)
        check(15601,6,23,83,False)
