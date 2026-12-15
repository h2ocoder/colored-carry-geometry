"""Exact carry-pair and prime-transfer tests for four odd maps. Python 3."""
from math import gcd, prod
from array import array
from collections import Counter
import json

MAPS = ((3,1),(3,-1),(5,1),(7,1))
PRIMES = (3,5,7,11)
COUNT = 4096


def split(n):
    e=(n & -n).bit_length()-1
    return e,n >> e


def step(n,a,b):
    return split(a*n+b)


def sieve(limit):
    spf=array('I',[0])*(limit+1)
    index=array('I',[0])*(limit+1)
    primes=[0]
    for n in range(2,limit+1):
        if not spf[n]:
            index[n]=len(primes)
            primes.append(n)
            spf[n]=n
        if spf[n]==n and n*n<=limit:
            for j in range(n*n, limit+1, n):
                if not spf[j]:
                    spf[j]=n
    return primes,index,spf


def signature(n,index,spf):
    v=Counter()
    while n>1:
        p=spf[n]
        n//=p
        weight=1
        while index[p]>1 and index[index[p]]:
            p=index[p]
            weight*=2
        v[p]+=weight
    return v


def pair_test(p,a,b,primes,index,spf):
    q=primes[p]
    d,h=split(p*p-q)
    # Remove all powers of multiplier primes.
    allowed=h
    while gcd(allowed,a)>1:
        allowed//=gcd(allowed,a)
    split_count=0
    same=[]
    factors=Counter()
    for t in range(1,2*COUNT,2):
        x,y=p*p*t,q*t
        e,u=step(x,a,b)
        f,v=step(y,a,b)
        if e!=f:
            split_count+=1
            assert min(e,f)==d
        else:
            assert e<d and split(abs(u-v))[0]==d-e
        assert gcd(u,v)==gcd(a*x+b,allowed)
        factors[gcd(u,v)]+=1
        if signature(u,index,spf)==signature(v,index,spf):
            same.append([t,u,v])
    assert split_count*2**(d-1)==COUNT
    return dict(p=p,q=q,d=d,H=allowed,splits=split_count,
                gcd_counts=dict(sorted(factors.items())),same_signature=len(same),examples=same[:5])


def law_test(a,b):
    # Exhaust the odd inputs in a complete residue system at each
    # fixed first exponent e and modulus p^2 times q.
    checks=0
    records=[]
    for p,q in [(3,5),(5,11),(7,17),(11,31)]:
        for e in range(1,9):
            base=2**(e+1)
            start=((2**e-b)*pow(a,-1,base))%base
            hits=returns=0
            for k in range(p*p*q):
                x=start+base*k
                assert x%2 and x>0
                j,y=step(x,a,b)
                assert j==e
                _,z=step(y,a,b)
                assert gcd(a*x,y)==1
                assert (z%(p*p)==0)==((a*a*x+b*(a+2**e))%(p*p)==0)
                if x%(p*p)==0:
                    hits+=int(y%q==0)
                    returns+=int(z%(p*p)==0)
                checks+=1
            assert hits==int(a%q!=0)
            assert returns==q*int((a+2**e)%(p*p)==0)
            records.append((p,e,hits,returns))
    return dict(rows=checks,windows=len(records),power_returns=[r for r in records if r[3]])


def return_test(a,b,m):
    # One complete multiplicative period. An empty list rules out every e.
    power=1
    solutions=[]
    for e in range(1,m+1):
        power=power*2%m
        if (power+a)%m==0:
            solutions.append(e)
        if power==1:
            break
    assert power==1
    result=dict(period=e,solutions=solutions)
    if solutions:
        k=solutions[0]
        mod=2**(k+1)
        n=m*((2**k-b)*pow(a*m,-1,mod)%mod)
        j,y=step(n,a,b)
        _,z=step(y,a,b)
        assert j==k and n%m==z%m==0
        result['example']=[n,y,z]
    return result


def chain_overlap(a,b,chain):
    expected=1-prod(1-1/p for p in chain)-prod(1-1/p for p in chain if a%p)
    expected+=prod(1-(2 if a%p else 1)/p for p in chain)
    n=200000
    observed=sum(any(x%p==0 for p in chain) and any((a*x+b)%p==0 for p in chain)
                 for x in range(1,2*n,2))
    return dict(chain=chain,limit=expected,odd_inputs=n,overlap=observed)


def main():
    primes,index,spf=sieve(7*max(PRIMES)**2*(2*COUNT-1)+1)
    chains=[[3,5,11,31,127,709,5381],[7,17,59,277,1787]]
    for chain in chains:
        assert all(primes[p]==q for p,q in zip(chain,chain[1:]))
    results={}
    for a,b in MAPS:
        results[f'{a}x{b:+}']=dict(
            example={x:step(x,a,b) for x in (45,25,11)},
            pairs=[pair_test(p,a,b,primes,index,spf) for p in PRIMES],
            law=law_test(a,b),
            overlap=[chain_overlap(a,b,c) for c in chains],
            returns={m:return_test(a,b,m) for m in (3,5,7,9,11,17,25,31,45,55,121,275,1225)})
    return dict(odd_cofactors_per_pair=COUNT,maps=results)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    print(json.dumps(main(),indent=2))
