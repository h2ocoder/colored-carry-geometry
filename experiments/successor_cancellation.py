"""Integer certificates for the shift and cyclotomic cancellation tests."""
from itertools import product
from math import gcd


def data(word):
    n=c=0
    for a in word:
        assert a>=1
        c=3*c+(1<<n)
        n+=a
    return (1<<n)-3**len(word),c


def shift_test(word,ell=None):
    s=len(word)
    n=sum(word)
    D,C=data(word)
    assert D>0 and n<2*s
    G=gcd(D,C)
    g=gcd(n,s)
    if ell is None:
        ell=pow(n//g,-1,s//g)
    assert 0<ell<s and n*ell%s==g
    A=[0]
    for a in word*2:
        A.append(A[-1]+a)
    d=[A[j+ell]-A[j]-n*ell//s for j in range(s)]
    assert sum(d)==g
    pos=[i for i,v in enumerate(d) if v]
    k=len(pos)
    L=max(b-a for a,b in zip(pos,pos[1:]+[pos[0]+s]))
    scaled=[s*A[i]-i*n for i in range(s)]
    Bs=max(scaled)-min(scaled)
    assert Bs+g<=s*(k+g)
    excludes=False
    if k<s:
        bound=k**s<<((s-L)*n+Bs+g)
        assert G**s<=bound
        excludes=D**s>bound
        if max(word)<=4:
            assert 4*g<=3*(k+1)**2
    if k==1:
        assert ((1<<g)-1)%G==0
    return ell,pos,L,G,excludes


def block_test(blocks):
    word=sum(blocks,())
    D,C=data(word)
    r=len(blocks)
    n,rem=divmod(sum(word),r)
    h,rem2=divmod(len(word),r)
    assert r>=2 and rem==rem2==0 and D>0
    P,Q=2**n,3**h
    W=D//(P-Q)
    T=S=0
    powers=[]
    for j,block in enumerate(blocks):
        powers.append((T-j*n,(j+1)*h-S-len(block),data(block)[1]))
        T+=sum(block)
        S+=len(block)
    u=-min(f[0] for f in powers)
    v=-min(f[1] for f in powers)
    assert u>=0 and v>=0
    f=[c*2**(a+u)*3**(b+v) for a,b,c in powers]
    assert C*2**u*3**v==sum(c*P**j*Q**(r-j-1) for j,c in enumerate(f))
    B=gcd(*(c-f[0] for c in f))
    if not B:
        return
    b=gcd(B,W)
    J=gcd(W,C)
    span=b*(max(f)-min(f))//B
    assert J*(P+Q)<=W*span
    if span<P+Q:
        assert C%D
    return f,span,P+Q,J,W,D//gcd(D,C)


def main():
    def mechanical(s,n):
        return tuple((j+1)*n//s-j*n//s for j in range(s))

    for s in range(2,90):
        for n in range(s+1,2*s):
            if 2**n>3**s and gcd(n,s)==1:
                result=shift_test(mechanical(s,n))
                assert len(result[1])==result[3]==1
    w=mechanical(41,65)
    assert w[:2]==(1,2)
    result=shift_test((2,1)+w[2:])
    assert result==(12,[1,29,30],28,1,True)
    print('Perturbed phase word',result)
    a,b=(1,2,2),(2,1,2)
    z=((1,2,1),(3,1,2))
    for r in range(1,8):
        for mask in product((0,1),repeat=r):
            if 1 in mask:
                blocks=sum((z if k else (b,) for k in mask),())
                assert block_test(blocks)[1] in (1,4)
                if 0 in mask:
                    assert block_test(tuple((a,b)[k] for k in mask))[1]==1
    result=block_test(((1,1,1,1,2,1,1),(1,3,2,1,3,3,3)))
    assert result==([35504,16655],6283,6283,6283,6283,1909)
    print('Boundary case',result)
    shifts=blocks=0
    for s in range(2,9):
        for w in product(range(1,5),repeat=s):
            n=sum(w)
            if 2**n<=3**s:
                continue
            if n<2*s:
                g=gcd(n,s)
                ks=[len(shift_test(w,ell)[1]) for ell in range(1,s) if ell*n%s==g]
                assert len(ks)==g and sum(ks)>=g*g
                bs=[s*sum(w[:i])-i*n for i in range(s)]
                assert (max(bs)-min(bs)+g)*g<=s*(g+sum(ks))
                shifts+=len(ks)
            if s%2==n%2==0:
                block_test((w[:s//2],w[s//2:]))
                blocks+=1
                # Split into unequal odd counts as well.
                if s>=4:
                    block_test((w[:s//2+1],w[s//2+1:]))
                    blocks+=1
    print('Additional word checks',shifts,'shifts and',blocks,'block cuts')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
