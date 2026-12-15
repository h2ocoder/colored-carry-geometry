"""Exact cyclic parity-factor and weighted-rotation tests.
The S-unit/logarithm and asymptotic results are not numerically certified here.
"""
import math, random, itertools, json
from fractions import Fraction as F

def primitive(w):
    return (w+w).find(w,1)==len(w)

def rotate_at_min(w):
    n=len(w);s=w.count("1");v=0;low=0;a=0
    for i,b in enumerate(w,1):
        v+=n*(b=="1")-s
        if v<low:low=v;a=i
    return w[a:]+w[:a]

def carry(w):
    H=0;pow2=1
    for b in w:
        if b=="1":H=3*H+pow2
        pow2*=2
    return H

def factors(w,l):
    n=len(w)
    x=0
    for i in range(l):x=(x<<1)|int(w[i%n])
    mask=(1<<l)-1
    ans=[]
    for i in range(n):
        ans.append(x)
        x=((x<<1)|int(w[(i+l)%n]))&mask
    return ans

def capacities(l,es,ref_count):
    out={}
    v=1;total=1
    for k in range(max(es)+1):
        if k:
            v=v*(l-k+1)//k
            total+=v
        if k in es:out[k]=ref_count*total
    return out

def budget(w,v,anchors,l,assert_distinct):
    n=len(w)
    wf=factors(w,l);vf=factors(v,l)
    ref_count=len(set(vf));assert ref_count<=l+1
    vals=[wf[i] for i in anchors]
    unique=len(set(vals))==len(vals)
    if assert_distinct:assert unique
    err=[(wf[i]^vf[i]).bit_count() for i in anchors]
    r=sum(a!=b for a,b in zip(w,v))
    assert sum(err)<=l*r
    es=set((0,min(1,l),l//128,l//32,l//8,l//2))
    if err:es.add(min(l,max(err)))
    caps=capacities(l,es,ref_count)
    fails=0
    for e,cap in caps.items():
        low=sum(a<=e for a in err)
        if unique:assert low<=cap
        if assert_distinct:assert (e+1)*(len(anchors)-cap)<=l*r
        fails+=((e+1)*(len(anchors)-cap)>l*r)
    return unique,fails,len(es),ref_count

def test_words():
    rng=random.Random(884095)
    words=[]
    for n in range(2,14):
        for bits in itertools.product("01",repeat=n):
            words.append("".join(bits))
    for n in (16,33,64,127,256,512,1024,2048):
        for _ in range(35):
            s=rng.randint(max(1,n//3),max(1,int(n*.6309)))
            v=[str(((i+1)*s+n-1)//n-(i*s+n-1)//n) for i in range(n)]
            for __ in range(rng.choice((0,1,2,3,5,10,max(1,n//16)))):
                i=rng.choice([i for i,b in enumerate(v) if b=="1"])
                j=rng.choice([i for i,b in enumerate(v) if b=="0"])
                v[i],v[j]=v[j],v[i]
            words.append("".join(v))
    result=dict(words=0,rotated_carries=0,anchored_positions=0,exact_budget_tests=0,
                integer_hypothesis_tests=0,integer_hypothesis_exclusions=0,
                integer_hypothesis_nonvacuous_budget_exclusions=0,
                reference_factor_tests=0,largest_n=0)
    for raw in words:
        n=len(raw);s=raw.count("1")
        D=2**n-3**s
        if s==0 or s==n or D<=0 or not primitive(raw):continue
        w=rotate_at_min(raw)
        v="".join(str(((i+1)*s+n-1)//n-(i*s+n-1)//n) for i in range(n))
        js=[i for i,b in enumerate(w) if b=="1"]
        ts=[i for i,b in enumerate(v) if b=="1"]
        assert ts==[k*n//s for k in range(s)]
        assert all(i<=j for i,j in zip(js,ts))
        anchors=[i for i,j in zip(js,ts) if i==j]
        m=s-len(anchors);r=sum(a!=b for a,b in zip(w,v))
        assert r<=2*m and anchors
        H=carry(w);G=math.gcd(H,D);Q=D//G
        nums=[]
        start=H
        for b in w:
            assert H%G==0 and math.gcd(H,D)==G
            nums.append(H//G)
            H=(3*H+D)//2 if b=="1" else H//2
        assert H==start and len(set(nums))==n
        cap=s*2**n//G
        assert all(nums[i]<=cap for i in anchors)
        span=max(nums[i] for i in anchors)-min(nums[i] for i in anchors)
        for l in set((max(1,span.bit_length()),cap.bit_length())):
            u,f,k,_=budget(w,v,anchors,l,True)
            assert u and f==0
            result["exact_budget_tests"]+=k
            result["reference_factor_tests"]+=1
        # If Q=1, cap of anchor numerators would instead be s*2^n/D.
        l=max(1,(s*2**n//D).bit_length())
        u,f,k,_=budget(w,v,anchors,l,Q==1)
        result["integer_hypothesis_tests"]+=k
        result["integer_hypothesis_exclusions"]+=not u or bool(f)
        result["integer_hypothesis_nonvacuous_budget_exclusions"]+=bool(f)
        if Q==1:assert u and not f
        result["words"]+=1
        result["rotated_carries"]+=n
        result["anchored_positions"]+=len(anchors)
        result["largest_n"]=max(result["largest_n"],n)
    return result

def open_trajectory(x,n):
    xs=[];seen=set()
    for _ in range(n):
        if x in seen:break
        seen.add(x);xs.append(x)
        x=(3*x+1)//2 if x%2 else x//2
    return xs

def open_budget(xs,v,H):
    n=len(xs);w="".join(str(x%2) for x in xs)
    l=max(1,(H-1).bit_length())
    if l>n:return None
    low=[i for i,x in enumerate(xs) if x<=H]
    eligible=[i for i in low if i+l<=n]
    wf=factors(w,l)[:n-l+1];vf=factors(v,l)[:n-l+1]
    refs=len(set(vf));assert refs<=l+1
    assert len(set(wf[i] for i in eligible))==len(eligible)
    r=sum(a!=b for a,b in zip(w,v))
    errors=[(wf[i]^vf[i]).bit_count() for i in eligible]
    assert sum(errors)<=l*r
    es=set((0,min(1,l),l//128,l//8,l//2))
    caps=capacities(l,es,refs)
    assert len(low)-len(eligible)<=l-1
    for e,cap in caps.items():
        assert sum(a<=e for a in errors)<=cap
        assert (e+1)*(len(low)-l+1-cap)<=l*r
    return len(es),len(eligible)

def test_open():
    rng=random.Random(11702)
    cases=states=tests=eligible=0
    largest=0
    all_xs=[open_trajectory(x,192) for x in range(3,2500)]
    for n in (32,64,128,256,512,1024):
        for _ in range(20):
            den=rng.randint(7,100)
            a=rng.randint(1,den-1);h=rng.randrange(den)
            w=[str(((i+1)*a+h)//den-(i*a+h)//den) for i in range(n)]
            for __ in range(rng.randint(0,max(1,n//10))):
                j=rng.randrange(n);w[j]=str(1-int(w[j]))
            w="".join(w)
            N=3**w.count("1");D=2**n
            x=(-carry(w)*pow(N,-1,D))%D or D
            xs=open_trajectory(x,n)
            assert "".join(str(t%2) for t in xs)==w[:len(xs)]
            all_xs.append(xs)
    for xs in all_xs:
        n=len(xs)
        if n<3:continue
        for _ in range(2):
            den=rng.randint(2,max(2,n+5));a=rng.randint(0,den);h=rng.randrange(den)
            v="".join(str(((i+1)*a+h)//den-(i*a+h)//den) for i in range(n))
            for H in set((sorted(xs)[n//2], min(max(xs),n*n),max(xs))):
                res=open_budget(xs,v,H)
                if res is None:continue
                tests+=res[0];eligible+=res[1];cases+=1;states+=n;largest=max(largest,n)
    return dict(open_cases=cases,open_states=states,open_budget_checks=tests,
                eligible_low_starts=eligible,largest_n=largest)

def weighted_discrepancy(a,b,weights):
    vals={}
    for k,w in enumerate(weights):
        pos=(k*a)%b
        vals[pos]=vals.get(pos,0)+w
    W=sum(weights);c=0;low=high=F(0)
    for i,w in sorted(vals.items()):
        z=F(c,W)-F(i,b)
        low=min(low,z);high=max(high,z)
        c+=w
        z=F(c,W)-F(i,b)
        low=min(low,z);high=max(high,z)
    assert c==W
    return high-low

def test_weighted():
    rng=random.Random(67122)
    count=0;nonvacuous=0;largest=0
    for _ in range(500):
        q=rng.randint(3,100);p=rng.randint(1,q-1)
        while math.gcd(p,q)!=1:p=rng.randint(1,q-1)
        L=rng.randint(50,700);b=q*rng.randint(20,500)
        a=p*(b//q)+rng.choice((-1,0,1))
        mode=rng.randrange(4)
        if mode==0:weights=[1]*L
        elif mode==1:weights=[k+1 for k in range(L)]
        elif mode==2:weights=[(k+1)**2 for k in range(L)]
        else:
            weights=[1]
            for i in range(1,L):weights.append(weights[-1]+rng.randint(0,100))
        bound=F(2,q)+2*q*abs(F(a,b)-F(p,q))+F(q*weights[-1],sum(weights))
        D=weighted_discrepancy(a,b,weights)
        assert D<=bound
        nonvacuous+=bound<1
        largest=max(largest,L);count+=1
    return dict(weighted_rotation_checks=count,nonvacuous_bounds=nonvacuous,largest_length=largest)

if __name__=="__main__":
    print(json.dumps(dict(factor_budget=test_words(),weighted_rotation=test_weighted(),open_paths=test_open()),indent=2))
