from fractions import Fraction as F
from math import lcm,prod
from random import Random

def affine(w):
    p,q,b=1,1,0
    for bit in w:
        if bit=='1': p,b=3*p,3*b+q
        q*=2
    return p,q,b

def step(x): return (3*x+1)//2 if x&1 else x//2

def vp(x,p):
    assert x
    n=0
    while x%p==0: n+=1;x//=p
    return n

def rank(rows):
    rows=[list(map(F,row)) for row in rows]
    if not rows:return 0
    k=0
    for i in range(len(rows[0])):
        j=next((j for j in range(k,len(rows)) if rows[j][i]),None)
        if j is None: continue
        rows[k],rows[j]=rows[j],rows[k]
        a=rows[k][i];rows[k]=[v/a for v in rows[k]]
        for j in range(k+1,len(rows)):
            a=rows[j][i]
            if a: rows[j]=[u-a*v for u,v in zip(rows[j],rows[k])]
        k+=1
        if k==len(rows):break
    return k

def evaluate(row,z):return sum(a*b for a,b in zip(row,z))

def extend(rows,m):
    rows=list(rows); assert rank(rows)==len(rows)
    coords=[]
    for j in range(1,m):
        e=tuple(int(i==j) for i in range(m))
        if rank(rows+[e])>len(rows):
            rows.append(e);coords.append(j)
    assert len(rows)==m
    return coords

D=('1','0','10','110','01','100','101','001','11100')
centers={w:F(affine(w)[2],affine(w)[1]-affine(w)[0]) for w in D}
L=lcm(*(v.denominator for v in centers.values()))
cs={w:int(L*v) for w,v in centers.items()}
S={2,3,5,7,11,13,19,29}
extra=S-{2,3}
B=max(abs(a-b) for a in cs.values() for b in cs.values())
rng=Random(641987)
trials=7000
counts=dict(bits=0,prefix_checks=0,prime_choices=0,interior_gain=0,pair_gain=0,prime_pair_gain=0,
            distinct_equal_valuation_pairs=0,zero_relation_windows=0,eliminated_pairs=0,
            separated_multi_choices=0,multi_dependent_after_elimination=0)
max_gain=1
for trial in range(trials):
    r=rng.randint(1,7)
    blocks=[(rng.choice(D),rng.randint(1,16)) for _ in range(r)]
    w=''.join(t*n for t,n in blocks)
    p,q,b=affine(w)
    x=(-b*pow(p,-1,q))%q + q*(2+16*r*(B+1)+max(abs(z) for z in cs.values()))
    xs=[x];ps=[];qs=[]
    for t,n in blocks:
        P,Q,_=affine(t);ps.append(P**n);qs.append(Q**n)
        y=xs[-1]
        for bit in t*n:
            assert y%2==int(bit);y=step(y);counts['bits']+=1
        xs.append(y)
    X=L*x-cs[blocks[0][0]];Y=L*xs[-1]-cs[blocks[-1][0]]
    A=prod(ps)*X
    z=[A];prefix_rows=[];indices=[]
    for j in range(r):
        if j:
            val=(cs[blocks[j-1][0]]-cs[blocks[j][0]])*prod(qs[:j])*prod(ps[j:])
            if val:
                z.append(val);indices.append(j)
        prefix_rows.append(len(z))
    m=len(z)
    rows=[tuple(int(i<l) for i in range(m)) for l in prefix_rows]
    vals=[evaluate(row,z) for row in rows]
    assert 4*sum(map(abs,z[1:]))<A
    for j,(t,n) in enumerate(blocks):
        Z=L*xs[j]-cs[t];W=L*xs[j+1]-cs[t]
        assert vals[j]==prod(qs[:j])*prod(ps[j:])*Z
        assert vals[j]==prod(qs[:j+1])*prod(ps[j+1:])*W
        counts['prefix_checks']+=2
    assert vals[-1]==q*Y
    assert all(v>0 for v in vals)
    # One choice per place, then the best two distinct partial sums at each extra prime.
    best={p:max(range(r),key=lambda j:vp(vals[j],p)) for p in S}
    e2=vp(vals[best[2]],2)
    e3=vp(vals[best[3]],3)-vp(prod(ps),3)
    old=q*2**vp(Y,2)*3**vp(X,3)*prod(p**max(vp(X,p),vp(Y,p)) for p in extra)
    single=2**e2*3**e3*prod(p**vp(vals[best[p]],p) for p in extra)
    assert single%old==0
    if single>old:counts['interior_gain']+=1
    selections={2:[best[2]],3:[best[3]]}
    separated={}
    for p in extra:
        order=sorted(range(r),key=lambda j:vp(vals[j],p),reverse=True)
        top=order[0];other=next((j for j in order if vals[j]!=vals[top]),None)
        selection=[top] if other is None else [top,other]
        selections[p]=selection
        counts['prime_choices']+=1
        if other is not None and vp(vals[other],p):
            counts['prime_pair_gain']+=1
            if vp(vals[other],p)==vp(vals[top],p):counts['distinct_equal_valuation_pairs']+=1
        sep=[]
        for j in order:
            if not sep or vp(vals[sep[-1]],p)-vp(vals[j],p)>1:sep.append(j)
        separated[p]=sep
        if len(sep)>2:counts['separated_multi_choices']+=1
    pair=2**e2*3**e3*prod(p**sum(vp(vals[j],p) for j in selections[p]) for p in extra)
    assert pair%single==0
    if pair>single:counts['pair_gain']+=1
    max_gain=max(max_gain,pair//old)
    # Exact product of local forms, before exceptional-subspace elimination.
    # At every place extend chosen prefix forms by correction-coordinate forms.
    local=F(prod(abs(a) for a in z));missing_factor=1
    for p in S:
        chosen=[rows[j] for j in selections[p]]
        js=extend(chosen,m)
        missing=set(range(1,m))-set(js)
        assert not missing or p in extra
        missing_factor*=prod(p**vp(z[j],p) for j in missing)
        local/=p**(sum(vp(vals[j],p) for j in selections[p])+sum(vp(z[j],p) for j in js))
    assert local==F(X*missing_factor,pair)
    # Find a real zero relation among correction terms; eliminate a coordinate
    # without losing any original prefix values (unlike deleting a zero subsum).
    zero=next((mask for mask in range(1,1<<(m-1)) if sum(z[j+1] for j in range(m-1) if mask>>j&1)==0),None)
    if zero is not None:
        counts['zero_relation_windows']+=1
        js=[j+1 for j in range(m-1) if zero>>j&1];gone=js[0]
        zz=z[:gone]+z[gone+1:]
        rr=[]
        for row in rows:
            tmp=list(row)
            for j in js[1:]:tmp[j]-=row[gone]
            tmp.pop(gone);rr.append(tuple(tmp))
        assert [evaluate(row,zz) for row in rr]==vals
        for p in extra:
            selection=selections[p]
            assert rank([rr[j] for j in selection])==len(selection)
            counts['eliminated_pairs']+=len(selection)==2
            sep=separated[p]
            if len(sep)>2 and rank([rr[j] for j in sep])<len(sep):
                counts['multi_dependent_after_elimination']+=1
print('random lifted windows:',trials)
print('counts:',counts)
print('max pair budget / old endpoint budget:',max_gain)
# Explicit repeated charge of the SAME prime at distinct partial sums.
# Word 1 0^b 1, shifts -1,0,-1, with b=4*5^(h-1).
# Both F0=9(x+1) and F2=F0+6(2^b-1) have v5=h.
for h in range(1,7):
    b=4*5**(h-1);q=2**(b+2);p=9
    carry=3+2**(b+1)
    a=(-carry*pow(p,-1,q))%q
    m=5**(h+1)
    correction=6*(2**b-1)
    u=next(u for u in range(1,5) if (9*u+correction//5**h)%5)
    target=5**h*u-1
    x=a+q*((target-a)*pow(q,-1,m)%m+m)
    y=(3*x+1)//2;assert x%2
    assert y%(2**b)==0;y//=2**b;assert y%2;y=(3*y+1)//2
    assert q*(y+1)==9*(x+1)+correction
    first=9*(x+1);last=q*(y+1)
    assert first!=last and vp(first,5)==vp(last,5)==h
    print('equal-valuation pair: h=',h,'word length=',b+2,'charged 5-exponent=',2*h)
# Exact obstruction to charging the same trace twice. 1^k, shift -1.
# X=2^k*5^h, Y=3^k*5^h; common F is unchanged at all cuts.
for h in range(1,65):
    k=3;X=2**k*5**h;Y=3**k*5**h
    z=X-1
    for j in range(k):
        assert z%2;z=step(z)
        assert 2**(j+1)*3**(k-j-1)*(z+1)==3**k*X
    assert z==Y-1
    assert 2**k*5**h==X
    if h>=2: assert (2**k*5**(2*h))**2>X**3
print('same-trace double-charge counterexamples:',64)
