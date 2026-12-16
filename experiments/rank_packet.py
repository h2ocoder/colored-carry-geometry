"""Finite exact cancellation example for Rank-packet.md, Python 3.10+."""
from math import gcd
from successor_balanced import compose


def floor(i):
    return (3**i).bit_length()-1


def digits(target, blocks):
    # Solve sum d_j 2^A_j 3^(r-B_j-3) = target, |d_j|<=30.
    result=[]
    r=sum(map(len,blocks))
    for block in blocks:
        z=3**(r-3)
        assert 2*abs(target)<=27*z
        r-=len(block)
        if r:
            base=1<<sum(block)
            a=target*pow(z,-1,base)%base
            d=a+base*((target-a*z+(base*z)//2)//(base*z))
            target,rem=divmod(target-d*z,base)
            assert not rem
        else:
            assert z==1
            d=target
        assert -30<=d<=30
        result.append(d)
    return result


def run():
    k,r,s=100,612,970
    m,h=2971,2
    q,p=k*r,k*s
    T=3**q
    D=(1<<p)-T
    F=(1<<s)-3**r
    assert 20*m<=q<=21*m
    assert 2*T**4<1<<(4*p) and (1<<(3*p))<2*T**3
    J,L=F//41,5
    G=J*L
    M,want=41*7,23
    assert D%G==F%J==0 and gcd(G,F)==J and gcd(want,M)==1
    prefix=[floor(i+1)-floor(i) for i in range(2*m)]
    suffix=[floor(i+1)-floor(i) for i in range(q-h,q-1)]+[p-floor(q-1)]
    x=y=m
    for a,b in zip(prefix[:h],reversed(suffix)):
        z=3*x+1
        assert z&-z==1<<a
        x=z>>a
        y,t=divmod((y<<b)-1,3)
        assert t==0 and x>m and y>m and gcd(x*y,6)==1

    def base(K):
        v=q-h-K-2*m
        b=floor(q-h)-floor(K)-3*m-v
        u=v-b
        word=prefix[:K]+[1,2]*m+[1]*u+[2]*b+suffix
        exp,C=compose(word)
        assert exp==p and len(word)==q
        return word,C,u,b

    K,H=h,2*m
    assert base(K)[1]<=m*D<base(H)[1]
    while H>K+1:
        i=(K+H)//2
        if base(i)[1]<=m*D:
            K=i
        else:
            H=i
    assert prefix[K]==2
    word,C,u,b=base(K)
    weight=(1<<(floor(K)+1))*3**(q-K-2)
    for i in range(m//2):
        if C+weight<=m*D:
            C+=weight
            word[K+2*i:K+2*i+2]=2,1
        weight=weight*8//9

    blocks=[[1,2]]*(5*r-3*s)+[[1,2,2]]*(2*s-3*r)
    packet=sum(blocks,[])
    assert len(packet)==r and sum(packet)==s
    u-=64*(2*r-s)
    b-=64*(s-r)
    assert 20*u>q and 100*b>9*q
    start=K+2*m+u
    exp=floor(K)+3*m+u
    word=word[:K+2*m]+[1]*u+packet*64+[2]*b+suffix
    top,C=compose(word)
    assert len(word)==q and top==p
    unit=(1<<(exp+1))*3**(q+1-start-r)%F
    weights=[]
    i=j=0
    for block in blocks:
        weights.append((1<<i)*3**(r-j-3))
        i+=sum(block)
        j+=len(block)
    target=((G*want-C)*pow(unit,-1,F)-32*sum(weights))%F
    if 2*target>F:
        target-=F
    ds=digits(target,blocks)
    assert sum(d*z for d,z in zip(ds,weights))==target
    pos=start
    for d,block in zip(ds,blocks):
        for packet_id in list(range(30+d))+[60,62]:
            a=pos+packet_id*r
            word[a:a+2]=2,1
        pos+=len(block)
    top,C=compose(word)
    assert (C-G*want)%F==0 and top==p

    # Transfer selected swaps from packet 60 to packet 61.
    U=(1<<(exp+60*s+1))*3**(q-2-start-61*r)
    gains=[]
    for _ in range(16):
        gains.append(F*U)
        U=8*U//9
    for code in range(1<<len(gains)):
        value=C+sum(g for j,g in enumerate(gains) if code>>j&1)
        if (value-G*want)%(G*M)==0 and gcd(value,D)==G:
            break
    else:
        raise AssertionError("no matching assignment in sample")
    for j in range(code.bit_length()):
        if code>>j&1:
            i=start+60*r+2*j
            word[i:i+2]=1,2
            word[i+r:i+r+2]=2,1
    assert compose(word)==(p,value)
    assert 0<abs(value-m*D)*9**(m//2)<14*D*8**(m//2)
    n=value//G
    d=D//G
    assert n%M==want and gcd(n,d)==1
    print("q, p, K, u, b, transfer bits",q,p,K,u,b,code)
    print("D, F, G, reduced denominator bit lengths",
          *(v.bit_length() for v in (D,F,G,d)))
    print("n mod",M,"=",n%M,"error below 2^-k, k =",
          (D//abs(value-m*D)).bit_length()-1)
    # Verify actual odd trajectories and strict minimum.
    z=n
    for i,a in enumerate(word):
        assert a in (1,2) and (z==n if i==0 else z>n)
        t=3*z+d
        assert t&-t==1<<a
        z=t>>a
    assert z==n
    print("exact arithmetic checks passed")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    run()
