"""Exact synchronized first-drop offsets and minimum lengths. Python 3.10+."""
from fractions import Fraction as F
from math import gcd, isqrt, prod

FIXED = [(17,49,16,26,2544689,42979087,27568769),
         (29,109,20,32,122492677,3073883595,2495471707),
         (23,83,21,34,548014405,2208772057,1344860989)]


def primes(n):
    sieve = bytearray([1])*(n+1)
    sieve[:2] = bytes(2)
    for i in range(2,isqrt(n)+1):
        if sieve[i]:
            sieve[i*i::i] = bytes((n-i*i)//i+1)
    return [0]+[i for i,b in enumerate(sieve) if b]


def v2(a):
    assert a>0
    return (a&-a).bit_length()-1


def affine_word(s,k,C):
    # Odd positions, successively recovered from the lowest remaining bit.
    word = ['0']*k
    for i in range(s):
        if C<=0:
            return None
        j = v2(C)
        if j >= (3**i).bit_length():
            return None
        word[j] = '1'
        C -= 3**(s-1-i)<<j
    return ''.join(word) if C==0 else None


def check_drop(p,t,u,s,k,c):
    word = affine_word(s,k,p*c)
    x = y = p*t
    for j,b in enumerate(word,1):
        assert y%2==int(b)
        y = (3*y+1)//2 if y%2 else y//2
        assert (y<x)==(j==k)
    assert y==p*u
    return word


def census(s,P):
    k = (3**s).bit_length()
    bits = [(3**i).bit_length()-1 for i in range(s)]
    weight = [3**(s-i-1) for i in range(s)]
    lo = [3**(s-i)-2**(s-i) for i in range(s+1)]
    hi = [0]*(s+1)
    for i in reversed(range(s)):
        hi[i]=hi[i+1]+(weight[i]<<bits[i])
    assert 5*hi[0]<26*lo[0]
    assert hi[0]//(2**k-3**s)<=108
    pairs = [(p,P[p]) for p in P[3:] if p<3000]
    if s<=16:
        assert all(P[p]<p*p for p in P[3:] if p<256)
        pairs += [(P[p],p*p) for p in P[3:] if p<256]
    pairs = [(p,q) for p,q in pairs if p%4==q%4 and q*lo[0]<=p*hi[0]]
    if not pairs:
        return []

    m = min(k,18)
    modulus = 1<<m
    table = {}

    def prefixes(i,j,a):
        # Already placed i ones, partial offset a. Next position >=j.
        if i==s or bits[i]>=m:
            assert a%modulus not in table
            table[a%modulus] = (i,a)
        if i<s:
            for l in range(j,min(m,bits[i]+1)):
                prefixes(i+1,l+1,a+(weight[i]<<l))
    prefixes(1,1,weight[0])

    found = []

    def tails(i,j,a):
        if i==s:
            if a%p==0 and affine_word(s,k,a//p*q):
                found.append((s,p,q,a//p))
            return
        for l in range(j,bits[i]+1):
            c = a+(weight[i]<<l)
            if c+(lo[i+1]<<(l+1))>limit:
                break
            tails(i+1,l+1,c)

    for p,q in pairs:
        r = q*pow(p,-1,modulus)%modulus
        for a0,(i,a) in table.items():
            if (a+(lo[i]<<m))*q>hi[0]*p:
                continue
            target = table.get(a0*r%modulus)
            if target is None:
                continue
            ib,b = target
            limit = (b+hi[ib])*p//q
            if a+(lo[i]<<m)<=limit:
                tails(i,m,a)
    return sorted(found)


def mismatch_bound(s,j):
    # Largest offset ratio with first differing bit j (zero based).
    high = [(3**i).bit_length()-1 for i in range(s)]
    best = F(1)
    for t in range(1,min(s-1,j)+1):
        if high[t]<=j:
            continue
        prefix = (3**t-2**t)*3**(s-t)
        for b in (0,1):
            a = prefix+(2**(j+b))*(3**(s-t)-2**(s-t))
            c = prefix+2**(j if b else high[t])*3**(s-t-1)
            c += sum(2**high[i]*3**(s-i-1) for i in range(t+1,s))
            best = max(best,F(c,a))
    return best


def independent_clocks(P):
    # All nonzero i log 3 - j log 2 for |i|<=21 have magnitude >1/75.
    for i in range(1,22):
        v = 3**i
        for j in (v.bit_length()-1, v.bit_length()):
            u = 2**j
            assert 75*abs(u-v) > max(u,v)

    def bounded(x):
        y, ones = x, 0
        while y>=x:
            ones += y%2
            if ones>21:
                return None
            y = (3*y+1)//2 if y%2 else y//2
        return y

    count = 0
    for r in P[3:]:
        if r>525:
            break
        for p in (r, r*r):
            q = P[r]
            for a in range(1,525//min(p,q)+1,2):
                x,y = bounded(p*a), bounded(q*a)
                assert x is None or y is None or q*x!=p*y
                count += 1
    print('small independent-clock tests', count)


def check():
    P = primes(35000)
    assert len(P)>3000
    independent_clocks(P)
    density = prod(F(p-1,p) for p in P[1:8])
    assert F(26,5)*density + F(128+7,3000)<1
    # Rule out delayed first slope crossings up to k+s=55.
    assert 3**22>2**33
    for x in range(3,109,2):
        y,s = x,0
        for k in range(1,100):
            s += y%2
            y = (3*y+1)//2 if y%2 else y//2
            if 3**s<2**k:
                assert y<x
                break
        else:
            raise AssertionError(x)

    hits = [hit for s in range(1,22) for hit in census(s,P)]
    assert hits == [(16,17,49,2544689),(20,29,109,122492677),
                    (21,23,83,501439237),(21,23,83,548014405),
                    (21,23,83,598346053),(21,29,109,377963791),
                    (21,29,109,401769743)]
    print('s, factors, normalized offset',hits)

    for (p,q,s,k,c,t,u),bound in zip(FIXED,(14,17,15)):
        assert u*(1<<k)==3**s*t+c and gcd(t*u,p*q)==1
        a,b = [check_drop(z,t,u,s,k,c) for z in (p,q)]
        j = v2(q-p)
        assert next(i for i in range(k) if a[i]!=b[i])==j
        assert next(h for h in range(1,s+1) if mismatch_bound(h,j)>=F(q,p))==bound
        print('witness',p,q,a,b)

    # Repeated or changing paths with unit normalized endpoints.
    for (p,q,s,k,c,_,_),fixed in zip(FIXED,[9,1961,1402]):
        fixed_mod = 7*17 if q==49 else p*q
        assert gcd(fixed,fixed_mod)==1
        assert ((2**k-3**s)*fixed-c)%fixed_mod==0
    A,C = 501439237,598346053
    for c in (A,C):
        assert ((2**34-3**21)*71-c)%83==0
    step = lambda t,c: (3**21*t+c)*pow(2,-34,23)%23
    bad = [(x,step(x,A),step(x,C)) for x in range(1,23) if 0 in (step(x,A),step(x,C))]
    assert bad==[(3,0,21),(15,2,0)]
    print('mod 23 forced choices',bad)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
