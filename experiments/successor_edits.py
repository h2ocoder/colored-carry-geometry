"""Exact leaf-edit checks for rooted Matula trees. Python 3.10+, standard library."""
from functools import lru_cache
from itertools import combinations, product
from math import gcd, isqrt

LIMIT = 2**18
sieve = bytearray([1])*(LIMIT+1)
sieve[:2] = bytes(2)
for i in range(2,isqrt(LIMIT)+1):
    if sieve[i]:
        sieve[i*i::i] = bytes(1+(LIMIT-i*i)//i)
P = [0]+[i for i,v in enumerate(sieve) if v]
rank = {p:i for i,p in enumerate(P) if p}


@lru_cache(None)
def tree(n):
    """A rooted tree is a sorted tuple of its child trees."""
    assert 1<=n<=LIMIT
    out=[]
    for i in range(1,len(P)):
        p=P[i]
        if p*p>n:
            break
        while n%p==0:
            out.append(tree(i))
            n//=p
    if n>1:
        out.append(tree(rank[n]))
    return tuple(sorted(out))


@lru_cache(None)
def size(t):
    return 1+sum(map(size,t))


@lru_cache(None)
def dist(a,b):
    """Root matching with insertion/deletion of nonroot leaves."""
    if a==b:
        return 0
    if len(a)<len(b):
        return dist(b,a)
    if not b:
        return size(a)-1

    @lru_cache(None)
    def match(i,mask):
        if i==len(a):
            return sum(size(t) for j,t in enumerate(b) if not (mask>>j)&1)
        best=size(a[i])+match(i+1,mask)
        for j,t in enumerate(b):
            if not (mask>>j)&1:
                best=min(best,dist(a[i],t)+match(i+1,mask|(1<<j)))
        return best

    return match(0,0)


@lru_cache(None)
def prunings(t):
    """Independent brute force. Retain each branch in part, or remove it."""
    choices=[(None,)+tuple(prunings(c)) for c in t]
    return frozenset(tuple(sorted(c for c in cs if c is not None))
                     for cs in product(*choices))


def d(x,y):
    return dist(tree(x),tree(y))


def check_distance():
    for x,y in combinations(range(1,81),2):
        a,b=tree(x),tree(y)
        overlap=max(map(size,prunings(a) & prunings(b)))
        delta=d(x,y)
        assert delta==size(a)+size(b)-2*overlap
        g=gcd(x,y)
        assert delta==d(x//g,y//g)==d(15*x,15*y)==d(P[x],P[y])
        assert delta>=max(len(tree(x//g)),len(tree(y//g)))
        assert d(x*x,y*y)==2*delta
    assert [d(n,n+1) for n in range(1,7)]==[1,1,2,3,2,2]
    assert [d(345,y) for y in (575,759,1245,555)]==[1,1,5,2]
    axis=[9,23,83,431,3001]
    for i,j in combinations(range(len(axis)),2):
        assert d(axis[i],axis[j])==4+j-i
    print('independent pruning checks and metric identities passed')


def step(y):
    return (3*y+1)//2 if y%2 else y//2


def check_word(x,y,w):
    z=x
    for i,bit in enumerate(w,1):
        assert z%2==int(bit)
        z=step(z)
        assert (z<x)==(i==len(w))
    assert z==y


def check_stars():
    for j in range(2,10):
        x=(4**j-1)//3
        y=4**(j-1)
        check_word(x,y,'10')
        for n,m in ((3*x,4**j),(x,y)):
            a,b=tree(n),tree(m)
            assert len(a)<=len(b) and all(c==() for c in b)
            assert d(n,m)==size(a)+size(b)-2-2*len(a)>=len(b)
        print(j,x,y,d(x,y),d(3*x,3*x+1))
    # Include the child T(2), two copies of T(3), and T(9).
    m=P[2]*P[3]**2*P[9]
    assert m==1725 and pow(4,330,3*m)==1
    x=(4**330-1)//3
    assert x%m==0
    check_word(x,4**329,'10')
    print('prescribed root branches at',x.bit_length(),'bits')


def check_families():
    for word in ('10','1100','11010','11100','1110100','1111000','1101100'):
        u,v,c=1,1,0
        for j,bit in enumerate(word,1):
            if bit=='1':
                v,c=3*v,3*c+u
            u*=2
            assert (u>v)==(j==len(word))
        period=2*v//3
        hits=[t for t in range(period) if (u*(1<<t)-c)%v==0]
        assert len(hits)==1
        for j in (4,5,6):
            t=hits[0]+period*j
            y=1<<t
            x=(u*y-c)//v
            check_word(x,y,word)
        print(word,'t =',hits[0],'mod',period)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    check_distance()
    check_stars()
    check_families()
