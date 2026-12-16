"""Two exact counts of the 12/7 rational cycles and the equality test.
Python 3.10+, standard library. A repeated start or a descent is a
certificate. No trajectory length cutoff or floating-point log is used.
"""
from collections import Counter
from itertools import combinations
from math import comb, gcd, isqrt


def primes(n):
    s=bytearray([1])*(n+1)
    s[:2]=bytes(2)
    for i in range(2,isqrt(n)+1):
        if s[i]:
            s[i*i::i]=bytes(1+(n-i*i)//i)
    return [0]+[j for j,z in enumerate(s) if z]


def edge_test():
    P=primes(10000)
    assert P[23]==83
    assert all(P[i]<i*i for i in range(2,32))
    assert 32>=6*5
    assert 3**30>2**47
    assert 2**(7*50)>(50*51)**30 and 2**7*50**30>52**30
    pending=[]
    hits=[]
    divisors=[]
    for N in range(2,50):
        for s in range(N//2+1,N):
            D=2**N-3**s
            if D<=0 or comb(N,s)**3>N**3*D**2:
                continue
            pending.append((N,s))
            assert isqrt(D)<len(P)
            # Check the stronger statement, with no prime-index assumption.
            for d in range(1,isqrt(D)+1):
                if D%d:
                    continue
                for Q in {d,D//d}:
                    if Q**3<=D**2 and N*Q>=comb(N,s):
                        divisors.append((N,s,Q))
            for p in P[1:]:
                if p*p>D:
                    break
                if D%(p*P[p])==0:
                    hits.append((N,s,p,P[p]))
    assert len(pending)==20 and max(N for N,_ in pending)==20
    assert divisors==[(12,7,83)]
    print('all divisors left by necklace bound',divisors)
    assert hits==[(12,7,23,83)]
    print('small count pairs left by size bound',len(pending),'edge hits',hits)


def orbit(m,d):
    seen=set()
    w=[]
    z=m
    while z>=m and z not in seen:
        seen.add(z)
        u=3*z+d
        a=(u&-u).bit_length()-1
        z=u>>a
        assert z%6 in (1,5)
        w.append(a)
    return z,tuple(w)


def offset(w):
    A=C=0
    for a in w:
        C=3*C+2**A
        A+=a
    return C,2**A-3**len(w)


def enumerate_minima(d,reduced):
    ans=set()
    stats=Counter()
    longest=0
    for m in range(1,4*d,2):
        if m%3==0 or (reduced and gcd(m,d)!=1):
            continue
        z,w=orbit(m,d)
        longest=max(longest,len(w))
        if z!=m:
            stats['drop' if z<m else 'repeat above']+=1
            continue
        if 7*sum(w)!=12*len(w):
            stats['different mean']+=1
            continue
        stats['hit']+=1
        C,D=offset(w)
        assert C*d==m*D and len(w)%7==0
        h=d//gcd(m,d)
        assert D//gcd(C,D)==h
        ans.add((h,m//gcd(m,d),w))
    assert len(ans)==stats['hit']
    return ans,stats,longest


def independent_words(s):
    # Direct parity necklaces of the indicated least period.
    N=12*s//7
    D=2**N-3**s
    weights=[3**(s-1-j) for j in range(s)]
    result=set()
    for rest in combinations(range(1,N),s-1):
        starts=(0,)+rest
        C=sum(b<<a for a,b in zip(starts,weights))
        g=gcd(C,D)
        h=D//g
        if 1909%h:
            continue
        w=tuple(b-a for a,b in zip(starts,rest+(N,)))
        x=C//g
        y=x
        for j,a in enumerate(w,1):
            y,r=divmod(3*y+h,2**a)
            assert r==0 and y%2
            if j<s and y<=x:
                break
        else:
            assert y==x
            result.add((h,x,w))
    return result


def main():
    edge_test()
    assert 2**12-3**7==23*83==1909
    assert 13**7<4**7*2**12
    hits,stats,longest=enumerate_minima(1909,False)
    print('all starts',stats,'longest trace',longest)
    assert stats=={'drop':2299,'repeat above':159,'different mean':4,'hit':83}
    assert sum(stats.values())==2545 and longest==101
    reduced=set()
    for d in (1,23,83,1909):
        reduced.update(enumerate_minima(d,True)[0])
    assert hits==reduced
    for s in (7,14):
        assert independent_words(s)=={row for row in hits if len(row[2])==s}
    counts=Counter((d,len(w)//7) for d,m,w in hits)
    print('reduced denominator, multiplier, count')
    for key,n in sorted(counts.items()):
        print(*key,n)
    assert counts=={(83,1):2,(83,2):1,(1909,1):64,(1909,2):7,
                    (1909,3):5,(1909,4):2,(1909,6):1,(1909,12):1}
    assert len(hits)==83 and all(d%83==0 for d,_,_ in hits)
    assert sorted((m,len(w)) for d,m,w in hits if d==83)==[(65,14),(109,7),(157,7)]
    assert [(m,d) for d,m,w in hits if len(w)==84]==[(139,1909)]
    assert sum(max(w)<=4 for _,_,w in hits)==67
    print('all periods',len(hits),'cap four',sum(max(w)<=4 for _,_,w in hits))


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
