"""Earliest odd start realizing a prime drop distance. Python 3.10+."""
from fractions import Fraction as F
from math import gcd, isqrt, prod
from array import array
from drop_prime_indices import classify


def primes(n):
    flags = bytearray(b'\x01')*(n+1)
    flags[:2] = b'\0\0'
    for p in range(2, isqrt(n)+1):
        if flags[p]:
            flags[p*p::p] = bytes((n-p*p)//p+1)
    return [0]+[p for p in range(2,n+1) if flags[p]]


def words(n):
    # Number of paths surviving k bits with j ones, before the next split.
    # At most one j can cross at step k after surviving k-1.
    row = [1]
    s,t = 0,1
    for k in range(1,n+1):
        row = [i+j for i,j in zip([0]+row,row+[0])]
        while t*3 < (1 << k):
            t *= 3
            s += 1
        if row[s]:
            assert t > (1 << (k-1)) or k == 1
            yield k,s,(1 << k)-t,row[s]
        row[:s+1] = [0]*(s+1)


def certified_phi(d, factors):
    assert prod(factors)==d and len(set(factors))==len(factors)
    assert all(p>1 and all(p%t for t in range(2,isqrt(p)+1)) for p in factors)
    return prod(p-1 for p in factors)


def certificate():
    groups = classify(32)
    residues = {f.g for f in groups[19] if gcd(f.g,1909)==1}
    assert len(residues)==29 and max(residues)<1909
    assert {f.g for f in groups[19]}-residues=={506}
    hit32 = {f.g%517135 for f in groups[32] if gcd(f.g,517135)==1}
    assert len(hit32)==2034 and gcd(517135,1909)==1
    assert certified_phi(517135,[5,59,1753])==406464
    loss32 = F(2034,406464)
    known = {39:[7,233,2113,77569],58:[11,137,1090879,84026491]}
    ratio = F(967,1000)
    assert 3**29<2**46 and F(27,20)**46 < F(17,10)**29*ratio**46

    def tail(k):
        return 4*ratio**(k-1)*(k+1+ratio/(1-ratio))

    # All D are coprime to 6. Precompute largest possible D/phi(D)
    # by filling the prime factors from 5 upwards.
    bounds = [(1,F(1))]
    for p in primes(4000)[3:]:
        z,r = bounds[-1]
        bounds.append((z*p,r*p/(p-1)))
    assert bounds[-1][0]>2**1700
    j = 0
    total = late = 0
    scale = 10**30
    for k,s,E,R in words(1700):
        if k<=12 or (1<<k)*1909>=4096*E:
            continue
        if k==20:
            assert E==517135 and R==len(groups[32])
            cost = loss32
        elif k in known:
            cost = F(R,certified_phi(E,known[k]))
        else:
            assert k>58
            while bounds[j+1][0]<=E:
                j += 1
            assert bounds[j][0]<=E<bounds[j+1][0]
            cost = F(R,E)*bounds[j][1]
        cost *= (22 if E%23==0 else 1)*(82 if E%83==0 else 1)
        rounded_up = -(-scale*cost.numerator//cost.denominator)
        total += rounded_up
        if k>=730:
            late += rounded_up
    all_loss = F(total,scale)+1804*tail(1701)
    late_loss = F(late,scale)+1804*tail(1701)
    assert F(5,1000)<loss32<all_loss<F(7,1000) and late_loss<F(2,10**13)
    assert 1804*1909*tail(4423)<F(1,10**53)
    print('upper bounds on losses times 10^30 through k=1700:',total,late)
    first = {}
    t = 1
    for s in range(1,2791):
        t *= 3
        k = t.bit_length()
        E = (1<<k)-t
        if (1<<k)*1909<4096*E:
            for p in (23,83,23**2,83**2):
                if E%p==0:
                    first.setdefault(p,(s,k))
    assert first=={83:(460,730),23:(518,822),529:(2790,4423)}
    print('first faster strides sharing the indicated factors:',first)
    return residues


def sample(n,residues):
    starts = array('I',[0])*(n+1)
    lengths = array('I',[0])*(n+1)
    for x in range(3,4*n+2,2):
        y,h = x,0
        while y>=x:
            if y&1:
                y,h = (3*y+1)//2,h+2
            else:
                y,h = y//2,h+1
        z = x-y
        if z<=n and not starts[z]:
            starts[z],lengths[z] = x,h
    assert all(starts[z] and starts[z]<=4*z+1 for z in range(1,n+1))
    P = primes(n)
    eligible = [p for p in P[1:] if p%1909 in residues]
    won = [p for p in P[1:] if lengths[p]==19]
    assert all(p%1909 in residues for p in won)
    losses = [p for p in eligible if lengths[p]!=19]
    print('through',n,'primes',len(P)-1,'eligible',len(eligible),'won',len(won))
    print('first losses (prime distance, earliest start, length)',
          [(p,starts[p],lengths[p]) for p in losses[:5]])
    prime_set = set(P[1:])
    linked = [(j,p) for j,p in enumerate(P) if j in prime_set and
              lengths[j]==lengths[p]==19]
    print('linked at prime indices',len(linked),linked[:4])
    assert linked[0]==(8209,84211) and (starts[8209],starts[84211])==(17615,180687)
    assert P[28]==107 and starts[107]==231 and P[231]==1453 and starts[1453]==3119
    if n==15_000_000:
        assert (len(P)-1,len(eligible),len(won),len(linked))==(970704,15663,15578,25)


if __name__=='__main__':
    import sys
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    sample(15_000_000 if '--large' in sys.argv else 1_000_000,certificate())
