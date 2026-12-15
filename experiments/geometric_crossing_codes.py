"""Exact-integer checks for research/Geometric-crossing-codes.md."""
from math import comb, log
from random import Random

def floor3(x):
    k = int(log(x)/log(3))
    while 3**k > x: k -= 1
    while 3**(k+1) <= x: k += 1
    return k

def step(x):
    return (3*x+1)//2 if x%2 else x//2

def trajectory(x, n):
    out, seen = [], set()
    while len(out)<n and x not in seen:
        seen.add(x); out.append(x); x=step(x)
    return out+[x]

def reference(xs):
    n=len(xs)-1
    bits=[x%2 for x in xs[:-1]]
    S=[0]
    for a in bits: S.append(S[-1]+a)
    ell=[floor3(x) for x in xs]
    U=[floor3(xs[-1] << (n-i))-S[-1] for i in range(n+1)]
    e=[S[i]+U[i]-ell[i] for i in range(n+1)]
    assert min(e)>=0 and e[-1]==0
    m=[U[i]-U[i+1] for i in range(n)]
    cross=[int(ell[i]!=ell[i+1]) for i in range(n)]
    for i,a in enumerate(bits):
        assert m[i] in (0,1)
        assert cross[i]==abs(a-int(xs[i]<2*3**ell[i]))
        assert a==m[i]+ell[i+1]-ell[i]+e[i+1]-e[i]
    assert abs(sum(a!=b for a,b in zip(bits,m))-sum(cross))<=2*sum(v!=0 for v in e)
    # At correction < 1 (base-three units), all error positions are binary.
    small=(xs[-1]<<n) < 3**(S[-1]+1)*xs[0]
    if small: assert max(e)<=1
    return bits,m,e,cross

def capacity(l,e):
    return sum(comb(l-1,t)*((l+t)//(t+1)+1)**(t+1)*
               sum(comb(l,j) for j in range(e-t+1))
               for t in range(e+1))

def lifted(bits):
    c=s=0
    for i,a in enumerate(bits):
        if a: c=3*c+(1<<i); s+=1
    mod=1<<len(bits)
    return (-c*pow(3**s,-1,mod))%mod or mod

def run():
    for x in range(1,100001):
        k=floor3(x)
        assert int(floor3(step(x))!=k)==abs(x%2-int(x<2*3**k))
    for k in range(1,501):
        for x in (3**k-1,3**k,3**k+1,2*3**k-1,2*3**k,2*3**k+1):
            assert int(floor3(step(x))!=floor3(x))==abs(x%2-int(x<2*3**floor3(x)))
    rng=Random(3721)
    cases=[trajectory(x,192) for x in range(1,3001)]
    for _ in range(300):
        bits=[rng.randrange(2) for _ in range(rng.randint(32,256))]
        xs=trajectory(lifted(bits),len(bits))
        assert [x%2 for x in xs[:-1]]==bits[:len(xs)-1]
        cases.append(xs)
    blocks=windows=steps=hits=0
    for xs in cases:
        n=len(xs)-1
        steps+=n
        a,m,e,c=reference(xs); hits+=sum(v!=0 for v in e)
        width=1+int(n**0.5)
        cost=[0]*n
        for i in range(0,n,width):
            end=min(i+width,n)
            ab,mb,eb,cb=reference(xs[i:end+1]); blocks+=1
            cost[i:end]=[int(x!=y) for x,y in zip(ab,mb)]
            if i: cost[i]+=1
        E=sum(cost)
        for l in range(1,min(12,n)+1):
            eligible=[i for i in range(n-l+1) if xs[i]<=2**l]
            assert len({tuple(a[i:i+l]) for i in eligible})==len(eligible)
            z=[sum(cost[i:i+l]) for i in range(n-l+1)]
            windows+=len(z)
            assert sum(z)<=l*E
            for b in range(min(2,l-1)+1):
                cheap={tuple(a[i:i+l]) for i in range(n-l+1) if z[i]<=b}
                assert len(cheap)<=capacity(l,b)
                assert (b+1)*(len(eligible)-capacity(l,b))<=l*E
    print(f"Passed: 103000 pointwise checks; {len(cases)} distinct-input segments, {steps} steps, {blocks} blocks, {windows} factor windows; {hits} nonzero whole-segment phase-error positions.")
if __name__=='__main__': run()
