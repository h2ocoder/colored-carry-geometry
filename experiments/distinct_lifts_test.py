"""Exact checks for the one-branch lift count. Python 3, assertions enabled."""
from math import gcd
from itertools import product
from collections import Counter
from functools import lru_cache
@lru_cache(None)
def coeff(w):
    c=0
    for j,a in enumerate(w):
        if a:c=3*c+(1<<j)
    return (1<<len(w))-3**sum(w),c

def orbit(w,m,r):
    z=[]
    for bit in w:
        z.append(r)
        r=((3**bit)*r+bit)*((m+1)//2)%m
    return z

def primitive(w):
    return all(len(w)%j!=0 or w!=w[:j]*(len(w)//j) for j in range(1,len(w)))
def fixed(w,m):
    d,c=coeff(w)
    g=gcd(d,m)
    return g if c%g==0 else 0

def classify(w,m):
    counts=Counter()
    for x in range(m):
        r=orbit(w,m,x)
        b=Counter(zip(r,w))
        both=[(b[z,0],b[z,1]) for z in set(r) if b[z,0] and b[z,1]]
        if len(both)>1 or (both and min(both[0])>1):return None
        assert (not both)==(len(set(r))==len(w))
        counts[max(both[0]) if both else 0]+=1
    return counts

def predict(w,m):
    n=len(w)
    pairs=sum(fixed(w[i:j],m) for j in range(n) for i in range(j) if w[i]!=w[j])
    counts=Counter()
    for i in range(n):
        v=w[i:]+w[:i]
        for l in range(1,n//2+1):
            a=v[-l:]
            if v[0]==a[0] or v[-2*l:-l]!=a or not primitive(a): continue
            k=2
            while l*(k+1)<=n and v[-(k+1)*l:-k*l]==a:k+=1
            exact={}
            for j in range(1,k//2+1):
                exact[j]=fixed(a*j,m)-sum(exact[d] for d in range(1,j) if j%d==0)
                assert exact[j]>=0
                counts[k//j]+=exact[j]
    counts[1]=pairs-sum(k*v for k,v in counts.items())
    counts[0]=m-sum(counts.values())
    return counts

def run():
    stats=Counter()
    for n in range(3,20):
        for w in product([0,1],repeat=n):
            if not primitive(w) or any(w>w[i:]+w[:i] for i in range(1,n)): continue
            d,c=coeff(w)
            if d<=1:continue
            if gcd(c,d)<5:continue
            for m in range(5,min(2001,gcd(c,d)+1),2):
                if m%3==0 or d%m or c%m: continue
                obs=classify(w,m)
                if obs is None: stats['fail_hypothesis']+=1;continue
                pred=predict(w,m)
                assert obs==pred,(w,m,obs,pred)
                stats['pass']+=1;stats['lifts']+=m
                stats['multiple']+=sum(v for h,v in obs.items() if h>=2)
                stats['singles']+=obs[1]
                stats['simple']+=obs[0]
                stats['composite']+=int(any(m%j==0 for j in range(2,int(m**.5)+1)))
                if all(gcd(coeff(w[i:j])[0],m)==1 for j in range(n) for i in range(j)):
                    b=sum(primitive(w[i:j]) and primitive(w[j:]+w[:i]) for j in range(n) for i in range(j) if w[i]!=w[j])
                    assert m-obs[0]==b
                    assert sum(w)*(n-sum(w))-b<=sum(n//k for k in range(1,n//2+1))
                    stats['unit_denominators']+=1
                for i in range(n):
                    for j in range(i+1,n):
                        U=w[i:]+w[:i]
                        V=w[j:]+w[:j]
                        t=next(t for t in range(n) if U[t]!=V[t])
                        assert (2**(n-t-sum(U[t:]))*3**sum(U[t:]))>m
                        stats['copy_tests']+=1
    print(stats)
if __name__=="__main__":
    if not __debug__: raise SystemExit("Enable assertions")
    run()
