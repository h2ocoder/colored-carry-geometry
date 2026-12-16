"""Exact first match for each pair of 23, P(23), P(P(23)). Python 3.10+."""
from math import gcd
from drop_factor_pairs import check_drop, primes

# p, q, larger odd count, larger ordinary length, normalized offset, log bound
CASES = [(23,83,21,55,548014405,75),
         (83,431,32,83,27814506633739,75),
         (23,431,99,256,9059221373020332038751622513569455976858950893,480)]


def search(p,q,s):
    """First witness at this s or an exhaustive negative result. No cutoff."""
    v = 3**s
    k = v.bit_length()
    w = [3**(s-i-1) for i in range(s)]+[0]
    last = [(3**i).bit_length()-1 for i in range(s)]+[k]
    low = [3**(s-i)-2**(s-i) for i in range(s+1)]
    high = [0]*(s+1)
    for i in range(s-1,-1,-1):
        high[i] = high[i+1]+(w[i]<<last[i])

    def visit(j,i,l,x,y):
        # Partial offsets x,y with i,l ones in the first j bits.
        assert (q*x-p*y)%(1<<j)==0
        if (q*(x+(low[i]<<j)) > p*(y+high[l]) or
                p*(y+(low[l]<<j)) > q*(x+high[i])):
            return None
        if i==l==s:
            assert q*x==p*y and x%p==0
            return x//p
        assert j<k
        for u in (1,0):
            # q*(x+2**j*w[i]*u) = p*(y+2**j*w[l]*b) mod 2**(j+1).
            b = u ^ (((q*x-p*y)>>j)&1)
            if (u and i==s) or (b and l==s):
                continue
            if (not u and i<s and j==last[i]) or (not b and l<s and j==last[l]):
                continue
            found = visit(j+1,i+u,l+b,x+((w[i]*u)<<j),y+((w[l]*b)<<j))
            if found is not None:
                return found
        return None

    return visit(0,0,0,0,0)


def bounded(x,S):
    y,ones=x,0
    while y>=x:
        ones+=y%2
        if ones>S:
            return None
        y=(3*y+1)//2 if y%2 else y//2
    return y


def exact_min(p,q,S,H,c,L):
    # Eliminate unequal clocks and delayed crossings, then enumerate both words.
    for i in range(1,S+1):
        v=3**i
        for j in (v.bit_length()-1,v.bit_length()):
            u=1<<j
            assert L*abs(u-v)>max(u,v)
    cutoff=S*L//(3*p)
    for a in range(1,cutoff+1,2):
        x,y=bounded(p*a,S),bounded(q*a,S)
        assert x is None or y is None or q*x!=p*y
    for s in range(1,S):
        assert search(p,q,s) is None
    assert search(p,q,S)==c
    V=3**S
    k=V.bit_length()
    assert S+k==H
    U=1<<k
    a=-c*pow(V,-1,U)%U
    b=(V*a+c)//U
    assert gcd(a*b,p*q)==gcd(a,b)==1
    assert gcd(U-V,c*p*q)==gcd(c,p*q)==1
    for factor in (p,q):
        check_drop(factor,a,b,S,k,c)
    print((p,q),'small cutoff',cutoff,'s k h',S,k,H,'a b',a,b)


def check_links(P):
    # This finite table allows either clock and all odd multipliers.
    targets = {11:60,13:65,19:57,23:55,29:52,31:73,37:65,43:88,
               47:109,53:78,67:70,83:83,89:91,97:138,103:83,107:83,113:86}
    assert set(targets)=={p for p in P[3:] if p<=113 and p%4==P[p]%4}
    for p,H in targets.items():
        q=P[p]
        S=next(s for s in range(1,54) if s+(3**s).bit_length()==H)
        # Use 480 as above for the whole s<=53 comparison.
        for a in range(1,480*S//(3*p)+1,2):
            x,y=bounded(p*a,S),bounded(q*a,S)
            assert x is None or y is None or q*x!=p*y
        assert all(search(p,q,s) is None for s in range(1,S))
        c=search(p,q,S)
        U,V=1<<(H-S),3**S
        a=(-c*pow(V,-1,U))%U + U
        b=(V*a+c)//U
        for r in (p,q):
            check_drop(r,a,b,S,H-S,c)
    print('all 17 compatible index links through p=113 passed')


def check():
    P=primes(5000)
    assert [P[i] for i in (23,83,431)]==[83,431,3001]
    for row in CASES:
        exact_min(*row)
    check_links(P)

    for a in range(1,32,2):
        p,k,c = ((23,2,1) if a%4==3 else
                 (83,4,5) if a%16==1 else
                 (23,4,5) if a%16==5 else
                 (431,4,5) if a%16==13 else
                 (83,5,23) if a==9 else (431,5,19))
        assert (p*a)%(1<<k)=={1:1,5:3,23:11,19:23}[c]
        assert c%p
    print('all 16 odd cofactor classes obstruct the triple')

    # A changing sequence of edges can still be realized one edge per step.
    z,w,m=1,0,1
    for p,q,s,h,c,_ in CASES:
        z,w,m=3**s*z,3**s*w+m*c,m<<(h-s)
    a=(-w*pow(z,-1,m))%m + m
    for p,q,s,h,c,_ in CASES:
        b=(3**s*a+c)>>(h-s)
        for r in (p,q):
            check_drop(r,a,b,s,h-s,c)
        a=b
    print('three successive edges passed')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    check()
