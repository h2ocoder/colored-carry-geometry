"""Prime-index phase predictions and reset invariants. Python 3.10+."""
from fractions import Fraction as F
from itertools import product
from math import gcd, isqrt, prod
from drop_phase_lock import O, A, Z, affine
from drop_prime_returns import flank_check


def log_bounds(d, n=45):
    # log((d+1)/(d-1)) by atanh. Replace remaining denominators by 1.
    lo = sum(F(2, (2*k+1)*d**(2*k+1)) for k in range(n))
    return lo, lo+F(2, d**(2*n+1))/(1-F(1,d*d))


def eta():
    a,b = log_bounds(3)     # log 2
    c,d = log_bounds(17)    # log(9/8)
    return int((6-b/c)*S), int((6-a/d)*S)+1


S = 1 << 96
L,H = eta()
assert H-L == 1 and S < 9*L and 8*H < S


def label(i):
    assert i >= 0 and i*L//S == i*H//S
    return i*L//S


def first(r):
    assert r > 0 and r*S//H == r*S//L
    return r*S//L + 1


def q(i):
    return 6*i-label(i)


def timing(i):
    # Both placements decide the crossing at i-6 when 0 < phi < 9 eta - 1.
    return i > 9 and label(i)-label(i-9) == 2


def exponent_bounds():
    # a=2 log_2(3)/g, c_M=a-(10 log_2(3)-13)/2.
    lo,hi = log_bounds(3)
    u,v = log_bounds(17)
    g1,g2 = u/hi, v/lo
    a1,a2 = 1+3/g2, 1+3/g1
    ca1,ca2 = 1+5*g1/2, 1+5*g2/2
    assert a2-ca1 < a1 and 12*a2 < 13*(a1-ca2)
    assert F(1,9) < 6-1/g1 < 6-1/g2 < F(1,8)


def classify():
    # p, c, ord(v), w, insensitive r by parity, slope hit r by parity
    rows = [(23,1,11,13,(2,2),(0,0)), (311,1,155,157,(74,74),(0,0)),
            (131,-1,130,64,(94,29),(0,65)),
            (8059,-1,8058,4028,(2011,6040),(0,4029))]
    N = 3**24-2**38
    assert N == prod(row[0] for row in rows)
    assert all(gcd(N, 2**18-t*3**11) == 1 for t in (1,2))
    assert gcd(N,5*83)==1
    for p,c,m,w,insensitive,hit in rows:
        assert all(p%d for d in range(2,isqrt(p)+1))
        v = 9*pow(8,-1,p) % p
        assert (pow(v,6,p)-2*c)%p==0 and (w*3**11-2**18)%p==0
        assert next(t for t in range(1,p) if pow(v,t,p)==1)==m
        for e in (0,1):
            for target,expected in [(w,insensitive[e]),(1,hit[e])]:
                assert [r for r in range(m) if (c**e-target*pow(v,r,p))%p==0]==[expected]
    assert [first(11),first(11)+1]==[96,97]
    assert [(33-11*i)%82 for i in (96,97)] == [43,32]
    assert (6-11*first(2))%82 != 0
    print('four-prime table, squarefreeness, slope exclusions checked')


def count(i):
    return q(i)-q(i-1)-2


def surround(i, ps, inner):
    left, right = [], []
    for k,p in enumerate(ps):
        b = count(i-k)
        left.append(O+A*p)
        right.append(A*(b-p)+Z)
    return ''.join(left)+inner+''.join(reversed(right))


def reset(i):
    r = label(i)
    assert r>=2 and i in (first(r),first(r)+1)
    n = i-first(r-1)
    n -= n%2
    assert n in (8,10)
    b = [count(i-k) for k in range(n)]
    assert b[:2] == ([3,4] if i==first(r) else [4,3]) and set(b[2:])=={4}
    rest = i-n-1
    tail = surround(i-n,([1,2]*rest)[:rest],O+A*4+Z)
    offsets, signs = [], set()
    for bits in product((1,2), repeat=n//2):
        ps = [a for t in bits for a in (t,3-t)]
        w = surround(i,ps,tail)
        U,V,C = affine(w)
        assert U == 2**(3*q(i)+i) and V == 9**q(i) and U<V and V*8<9*U
        if timing(i):
            u,_,d = affine(surround(i-6,ps[6:],tail))
            assert (2*d>5*u) == (ps[6]==1) and 2*d!=5*u
            signs.add(2*d>5*u)
        offsets.append(C)
    assert not timing(i) or len(signs)==2
    D = gcd(*(z-offsets[0] for z in offsets))
    for p in (2,3):
        while D%p==0:
            D //= p
    return D,len(offsets),len(set(x%23 for x in offsets)),len(set(x%83 for x in offsets))


def primes(bound):
    sieve = bytearray(b'\x01')*(bound+1)
    sieve[:2] = b'\0\0'
    for p in range(2,isqrt(bound)+1):
        if sieve[p]:
            sieve[p*p::p] = b'\0'*((bound-p*p)//p+1)
    return [0]+[p for p in range(2,bound+1) if sieve[p]]


def sample(P):
    assert P[23]==83 and P[30]==113 and P[6]==13
    # Two explicit prime-node joint hits, the second in the classes
    # used in the least-representative construction.
    for j,i,r in [(1578,13291,1529), (1078685,16790731,1931787)]:
        assert P[j]==i and label(i)==r and label(i-2)<r
        assert (3*r-11*i)%902==0
        assert pow(2,3*q(i)+i,1909)==pow(9,q(i),1909)
    assert i%902==1 and q(i)%902==303
    assert timing(113) and label(113)==13
    assert [label(i)-label(i-4) for i in (23,83)]==[0,0]
    xs = list(range(1,100001))
    for t in range(4):
        if t==3:
            xs=xs[:10000]
        if t:
            xs=[P[i] for i in xs]
        # Count low phases. i=2 is the excluded boundary. i=1 is low.
        low=[i for i in xs if i==1 or (i>2 and label(i)>label(i-2))]
        insensitive=[i for i in low if i>1 and label(i)%11==2 and count(i)==3]
        print('P iteration',t,'total',len(xs),'low',len(low),'invariant mod 23',
              len(insensitive),'also switchable in timing window',sum(map(timing,insensitive)))
    for name,rs in [('all',range(2,100002)),('prime',P[1:100001]),
                    ('units mod 22',[r for r in range(2,220002) if gcd(r,22)==1])]:
        # Odd i clock. Its low index is first(r) or first(r)+1.
        indices=[(r,first(r)|1) for r in rs]
        print('labels',name,len(indices),'invariant mod 23',
              sum(r%11==2 and i==first(r) for r,i in indices),
              '23 hits',sum(r%11==0 for r,i in indices),
              '83 hits',sum((3*r-11*i)%82==0 for r,i in indices))
    # Same parity, both can reverse either way while each C stays fixed mod 23.
    def both(i):
        return timing(i) and label(i)%11==2
    j = next(i for i in range(51,len(P),2) if both(i) and both(P[i]))
    print('linked cuts j, P(j), reset labels',j,P[j],label(j),label(P[j]))
    assert (j,P[j],label(j),label(P[j]))==(312949,4454293,36005,512470)
    assert P[j]-j>42


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    flank_check()
    exponent_bounds()
    classify()
    for i in (18,19,113,114):
        z = reset(i)
        print('nodes, label, gcd away from 6, schedules, residues at 23 and 83',i,label(i),*z)
        assert z[0] == (5*23 if i in (18,113) else 5)
    assert label(7380)==849 and first(849)==7380 and 849%155==74 and 849%11==2
    sample(primes(24_000_000))
