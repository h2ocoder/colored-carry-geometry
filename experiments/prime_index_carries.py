"""Compare adjacent levels of iterated prime indexing with nearby controls."""
from collections import Counter
from math import gcd
from statistics import median
import json

def primes(n):
    f=bytearray([1])*(n+1)
    for i in range(2,n+1):
        if f[i]:
            yield i
            if i*i<=n:
                f[i*i::i]=bytes((n-i*i)//i+1)

def short(x):
    return (3*x+1)//2 if x%2 else x//2

def chain(x):
    # Odd state -> shortened time, odd operations, affine constant.
    out={}
    a=k=c=0
    while True:
        if x%2:
            assert x not in out
            out[x]=(a,k,c)
            if x==1:
                return out
            c=3*c+2**a
            k+=1
        x=short(x)
        a+=1

def meet(p,q,right):
    left=chain(p*p*q)
    z=next(v for v in left if v in right)
    a,k,c=left[z]
    b,l,d=right[z]
    delta=abs((c<<max(b-a,0))-(d<<max(a-b,0)))
    assert gcd(p,q)==1 and q>3
    assert 0<delta<3**max(a,b) and delta%(q*3**min(k,l))==0
    return z,a,b,k,l,delta

def main():
    ps=[None]+list(primes(2000000))
    groups={'matched':[], 'previous':[], 'next':[]}
    first=[]
    for i in range(2,10002):
        p=ps[i]
        q=ps[p]
        right=chain(q*q)
        for label,r in zip(groups,[p,ps[i-1],ps[i+1]]):
            if r==q or r==2:
                continue
            v=meet(r,q,right)
            groups[label].append(v)
            if label=='matched' and i<=11:
                first.append([p,q,*v])
    return dict(first_columns=['p','q','meeting','a','b','k','l','abs_delta'],first=first,
        results={label:dict(n=len(rows),median_max_time=median(max(a,b) for z,a,b,*_ in rows),
                   first_common_odd_at_most_5=sum(z<=5 for z,*_ in rows),
                   common_within_10_each=sum(max(a,b)<=10 for z,a,b,*_ in rows),
                   common_within_30_each=sum(max(a,b)<=30 for z,a,b,*_ in rows),
                   common_within_100_each=sum(max(a,b)<=100 for z,a,b,*_ in rows),
                   top_meetings=Counter(z for z,*_ in rows).most_common(5))
                 for label,rows in groups.items()})
if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    print(json.dumps(main(),indent=2))
