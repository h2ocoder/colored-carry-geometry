"""Exact checks for Block-clock.md. Run Python 3.9+ with assertions enabled."""
from itertools import combinations, product
from math import gcd, lcm
from functools import lru_cache
from random import Random


def carry(w):
    c=0
    for i,a in enumerate(w):
        if a:
            c=3*c+(1<<i)
    return c


def prime_divisors(n):
    p=2
    out=[]
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:
                n//=p
        p+=1
    if n>1:
        out.append(n)
    return out


def primitive(w):
    return all(w!=w[j:]+w[:j] for j in range(1,len(w)) if len(w)%j==0)


def multiply(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i+j]+=x*y
    return tuple(out)


def divmod_monic(a,b):
    a=list(a)
    assert b[-1]==1
    q=[0]*max(0,len(a)-len(b)+1)
    for i in reversed(range(len(q))):
        q[i]=a[i+len(b)-1]
        for j,x in enumerate(b):
            a[i+j]-=q[i]*x
    return tuple(q),tuple(a[:len(b)-1])


@lru_cache(None)
def cyclotomic(n):
    f=(-1,)+(0,)*(n-1)+(1,)
    for d in range(1,n):
        if n%d==0:
            f,rem=divmod_monic(f,cyclotomic(d))
            assert not any(rem)
    return f


def abs_det(a):
    # Fraction-free elimination on rows.
    n=len(a)
    prev=1
    for i in range(n-1):
        j=next((j for j in range(i,n) if a[j][i]),None)
        if j is None:
            return 0
        a[i],a[j]=a[j],a[i]
        p=a[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                value=a[j][k]*p-a[j][i]*a[i][k]
                assert value%prev==0
                a[j][k]=value//prev
        prev=p
    return abs(a[-1][-1])


def spectral_test(A,B,Q,G,S,w,stats):
    r=len(w)
    orders=[d for d in range(2,r+1)
            if r%d==0 and any(divmod_monic(w,cyclotomic(d))[1])]
    assert lcm(*orders)==r
    f=(1,)
    for d in orders:
        f=multiply(f,cyclotomic(d))
    nu=len(f)-1
    assert r*r<=6**nu and (r==2 or nu>=2)
    # Matrix of multiplication by W modulo the monic polynomial F, transposed.
    J=abs_det([list(divmod_monic((0,)*i+w,f)[1]) for i in range(nu)])
    H=sum(v*B**i*A**(nu-i) for i,v in enumerate(f))
    assert J and (4*nu)**nu*J**2<=(r*S)**(2*nu)
    assert (1<<nu)*H >= (B+A)**nu*sum(f)
    assert Q*G*J%H==0
    assert (Q*G)**2*(r*S)**(2*nu)>=sum(f)**2*(B+A)**(2*nu)*nu**nu
    stats["resultants"]+=1


def check(words, stats):
    w=sum(words,())
    if not primitive(w):
        stats["discarded"]+=1
        return
    k,r=len(words[0]),len(words)
    s=sum(words[0])
    assert r>=2 and all(len(u)==k and sum(u)==s for u in words)
    A,B=3**s,2**k
    D0=B-A
    assert D0>0
    R=(B**r-A**r)//D0
    cs=[carry(u) for u in words]
    G=0
    for c in cs:
        G=gcd(G,c-cs[0])
    assert G>0
    S=(max(cs)-min(cs))//G
    D=R*D0
    assert carry(w)==sum(B**i*A**(r-1-i)*c for i,c in enumerate(cs))
    common=gcd(D,carry(w))
    Q=D//common
    y=carry(w)//common
    if r==2:
        assert Q==(D0//gcd(D0,sum(cs)))*((B+A)//gcd(B+A,G))
    spectral_test(A,B,Q,G,S,tuple((c-min(cs))//G for c in cs),stats)
    ys=[]
    all_states=[]
    for u,c in zip(words,cs):
        ys.append(y)
        for bit in u:
            all_states.append(y)
            assert y%2==bit
            y=((1+2*bit)*y+bit*Q)//2
        assert B*y==A*ys[-1]+Q*c
    assert y==ys[0] and len(set(all_states))==len(w)
    M=(B//2**s)*(A-2**s)
    assert max(ys)*D0 <= Q*M
    assert (max(all_states)+Q)*D0*2**s <= Q*A*(M+D0)
    g=gcd(Q*G,R)
    gamma=Q*G//g
    assert g==gcd(G,R)*gcd(Q,R//gcd(G,R))
    assert all((y-ys[0])%gamma==0 for y in ys)
    U=[(y-ys[0])//gamma for y in ys]
    L=max(U)-min(U)
    assert L>=r-1 and g*S>=D0*L+2*A
    stats["primitive"]+=1
    if S*gcd(G,R)<D0*(r-1)+2*A:
        stats["scalar_size_rejected"]+=1
    if S==1:
        stats["binary"]+=1
        assert g>=B+A
    for t in range(1,r+1):
        Rt=(B**t-A**t)//D0
        for i in range(r):
            diff=B**(t-1)*(U[(i+t)%r]-U[i])-Rt*(U[(i+1)%r]-U[i])
            assert diff%g==0
            stats["shift_checks"]+=1
        h=gcd(g,Rt)
        assert L >= (r//gcd(r,t)-1)*h
        if r%t==0:
            assert (R//Rt)%(g//h)==0
            stats["local_divisors"]+=1
        if Rt%g==0:
            assert D0*(r//gcd(r,t)-1)<S
        if S<=D0 and t<r:
            assert Rt%g
    if S<=D0:
        stats["narrow"]+=1
        assert Q*G%g==0 and R%g==0
        # Each prime dividing r requires one strict local valuation gain.
        for p in prime_divisors(r):
            Rt=(B**(r//p)-A**(r//p))//D0
            assert g//gcd(g,Rt)>1
            if (R//gcd(R,Rt))>1 and Rt%gcd(G,R)==0:
                stats["scalar_order_rejected"]+=1
                if S*gcd(G,R)>=D0*(r-1)+2*A:
                    stats["order_beyond_size"]+=1
            if r<=9 and len(w)<=18 and len(prime_divisors(r))==1:
                assert ((p%2==1 and D0%p==0 and Q*G%r==0) or
                        any((q-1)%r==0 and pow(B,r,q)==pow(A,r,q) and
                            pow(B,r//p,q)!=pow(A,r//p,q)
                            for q in prime_divisors(g)))
                stats["prime_power_checks"]+=1


def bound_checks():
    s=0
    exceptions=[]
    for k in range(1,1024):
        B=1<<k
        while 3**(s+1)<B:
            s+=1
        A=3**s
        D0=B-A
        M=(B//2**s)*(A-2**s)
        peak=(A*(M+D0))//(D0*2**s)-1
        if peak>=B:
            exceptions.append((k,s,peak))
            # Check that any smaller s is harmless.
            a=3**(s-1)
            m=(B//2**(s-1))*(a-2**(s-1))
            assert a*(m+B-a)//((B-a)*2**(s-1))-1<B
    assert exceptions==[(5,3,53),(8,5,992)]
    assert 2400*1024**14 < 2**256
    longest=0
    for x in range(1,993):
        y=x
        for t in range(1000):
            if y==1:
                longest=max(longest,t)
                break
            y=(3*y+1)//2 if y%2 else y//2
        else:
            raise AssertionError(x)
    print("Peak exceptions",exceptions,"maximum steps to 1 through 992",longest)


def examples():
    k,s,r=8,5,6
    B,A=2**k,3**s
    D=B**r-A**r
    R=D//(B-A)
    c1,c2=map(lambda w:carry(tuple(map(int,w))),('11100110','01001111'))
    G=c2-c1
    assert (c1,c2,G,gcd(G,D),gcd(G,R))==(331,1202,871,871,67)
    assert gcd(G,R)<(B-A)*(r-1)+2*A<=gcd(G,D)
    print("Example",c1,c2,G,gcd(G,D),gcd(G,R))
    A,B=729,1024
    R4=(B**4-A**4)//(B-A)
    R8=(B**8-A**8)//(B-A)
    words=tuple(tuple(map(int,w)) for w in ('1010110110','0001111101'))
    c1,c2=map(carry,words)
    G=c2-c1
    assert (c1,c2,G)==(1927,5576,3649)
    assert R4%G==0 and gcd(G,R8)==G and G>=7*(B-A)+2*A
    q=81290656721
    assert R8//R4==17*q and prime_divisors(q)==[q]
    count=0
    for blocks in product(words,repeat=8):
        w=sum(blocks,())
        if not primitive(w):
            continue
        D=B**8-A**8
        Q=D//gcd(D,carry(w))
        assert Q%(17*q)==0
        count+=1
    assert count==240
    print("Order-8 example",17*q,"forced in",count,"primitive arrangements")


def main():
    if not __debug__:
        raise SystemExit("Assertions must be enabled.")
    bound_checks()
    examples()
    from collections import Counter
    stats=Counter()
    for k in range(2,8):
        for s in range(1,k):
            if 3**s>=2**k:
                break
            block=[tuple(int(j in I) for j in range(k))
                   for I in combinations(range(k),s)]
            for r in range(2,7):
                if len(block)**r>50000:
                    break
                for words in product(block,repeat=r):
                    check(words,stats)
    rng=Random(1729)
    for _ in range(1000):
        k=rng.randrange(8,51)
        s=rng.randint(1,max(j for j in range(k) if 3**j<2**k))
        def layout():
            inds=set(rng.sample(range(k),s))
            return tuple(int(j in inds) for j in range(k))
        choices=[layout() for _ in range(rng.randint(2,5))]
        check([rng.choice(choices) for _ in range(rng.randint(2,13))],stats)
    print(dict(stats))


if __name__=='__main__':
    main()
