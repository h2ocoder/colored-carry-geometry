import json, random
from math import gcd

def mech(n,s,t=0):
    v=[((i+1)*s+n-1)//n-(i*s+n-1)//n for i in range(n)]
    return v[t:]+v[:t]

def realize(w):
    H=0;s=0;n=len(w)
    for i,a in enumerate(w):
        if a:H=3*H+(1<<i);s+=1
    return (-H*pow(3**s,-1,1<<n))%(1<<n) or 1<<n

def trajectory(x,n):
    X=[];seen=set()
    for i in range(n):
        if x in seen:break
        X.append(x);seen.add(x);x=(3*x+1)//2 if x%2 else x//2
    return X

out=dict(segments=0,states=0,reference_checks=0,shift_pairs=0,selected_pairs=0,agreement_checks=0,height_cap_checks=0,nontrivial_certificates=0,max_n=0,wrap_counterexample=None,noncoprime=0)
def test(X,s,t):
    n=len(X)
    if n<4 or not 0<s<n:return
    w=[x%2 for x in X];v=mech(n,s,t%n);r=sum(a!=b for a,b in zip(w,v))
    out['segments']+=1;out['states']+=n;out['max_n']=max(out['max_n'],n);out['noncoprime']+=gcd(n,s)>1
    b=0;dev=[]
    for i,x in enumerate(X):
        dev.append(b);B=max(0,b)
        if 3**s<=2**n:
            assert x*x<=9*X[0]**2*3**(2*B)*(n+1)
            out['height_cap_checks']+=1
        b+=w[i]-v[i]
    for H in sorted(set([sorted(X)[n//4],sorted(X)[n//2],max(X),max(1,X[0])])):
        A={i for i,x in enumerate(X) if x<=H};V=len(A)
        if V<4:continue
        k=(2*n+V-1)//V-1
        if k>=n:continue
        shifts=sorted(range(n),key=lambda j:(s*j%n,j))[:k+1]
        assert len(set(shifts))==k+1 and max(s*j%n for j in shifts)<=k
        best=(-1,None,None)
        for u in range(len(shifts)):
            for z in range(u+1,len(shifts)):
                d=(shifts[z]-shifts[u])%n
                R=sum(v[i]!=v[(i+d)%n] for i in range(n));assert R<=2*k
                pairs=[i for i in A if (i+d)%n in A];out['shift_pairs']+=1
                if len(pairs)>best[0]:best=(len(pairs),d,R)
        B,d,R=best
        assert k*n*B >= (k+1)*V*V-n*V and 2*n*B>=V*V
        M=sum(w[i]!=w[(i+d)%n] for i in range(n));assert M<=2*r+R
        ell=(B-1)//(M+2)
        found=False
        for i in A:
            j=(i+d)%n
            if j not in A:continue
            if i+ell>n or j+ell>n:continue
            if w[i:i+ell]!=w[j:j+ell]:continue
            found=True;assert 0<abs(X[i]-X[j])<H and (X[i]-X[j])%(1<<ell)==0
            out['agreement_checks']+=1
        assert found and 1<<ell < H
        # log-free weakened consequence B <= (M+2)*bitlength(H-1)
        assert B <= (M+2)*(H-1).bit_length()
        assert V*V <= 2*n*(2*r+2*k+2)*(H-1).bit_length()
        out['selected_pairs']+=1;out['nontrivial_certificates']+=ell>=1
    # A cyclic match can overrun an observed word; find a concrete false extension.
    if out['wrap_counterexample'] is None:
        for d in range(1,n):
            for i in range(n):
                j=(i+d)%n;ell=0
                while ell<n and w[(i+ell)%n]==w[(j+ell)%n]:ell+=1
                if ell and (i+ell>n or j+ell>n) and (X[i]-X[j])%(1<<ell):
                    out['wrap_counterexample']=dict(seed=X[0],word=''.join(map(str,w)),i=i,j=j,ell=ell,difference=abs(X[i]-X[j]));break
            if out['wrap_counterexample']:break
    out['reference_checks']+=1

rng=random.Random(13917)
for x in range(3,1300):
    X=trajectory(x,96);n=len(X)
    if n>=4:
        s=max(s for s in range(n) if 3**s<=2**n);test(X,s,x%n)
for x in range(25,500,7):
    X=trajectory(x,96);n=len(X)
    if n>=4:test(X,n-1,x%n)
for n in [8,12,24,48,65,97,128,257,485,512,1024]:
    s=max(s for s in range(n) if 3**s<=2**n)
    for t in range(12):
        v=mech(n,s,t);w=v.copy()
        for i in rng.sample(range(n),min(t,n)):w[i]^=1
        X=trajectory(realize(w),n)
        if len(X)==n:
            assert [x%2 for x in X]==w
            test(X,s,t)
print(json.dumps(out,indent=2))
