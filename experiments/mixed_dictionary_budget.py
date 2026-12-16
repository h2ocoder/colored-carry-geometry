from fractions import Fraction
from math import lcm, prod
from random import Random

def affine(w):
    P,Q,B=1,1,0
    for bit in w:
        if bit=='1': P,B=3*P,3*B+Q
        Q*=2
    return P,Q,B

def step(x): return (3*x+1)//2 if x&1 else x//2

def vp(x,p):
    assert x
    n=0
    while x%p==0: n+=1; x//=p
    return n

D=('1','0','10','110','01','100','101','001','11100')
centers={w:Fraction(affine(w)[2],affine(w)[1]-affine(w)[0]) for w in D}
L=lcm(*(x.denominator for x in centers.values()))
c={w:int(L*z) for w,z in centers.items()}
B=max(abs(i-j) for i in c.values() for j in c.values())
rng=Random(45123)
trials=20000;bits=0;deleted=0;min_ratio=None;max_ratio=Fraction(0); prime_choices=0; max_prime_ratio=Fraction(0)
S={2,3,5,7,11,13}
for z in c.values():
    for t in c.values():
        n=abs(z-t)
        if not n: continue
        d=2
        while d*d<=n:
            while n%d==0: S.add(d); n//=d
            d+=1
        if n>1: S.add(n)
def rough(v):
    v=abs(v)
    for p in S: v//=p**vp(v,p)
    return v
for _ in range(trials):
    r=rng.randint(1,7)
    blocks=[(rng.choice(D),rng.randint(1,15)) for j in range(r)]
    w=''.join(t*n for t,n in blocks)
    p,q,b=affine(w)
    # Exact lift; make every state large even under the worst contraction.
    x=(-b*pow(p,-1,q))%q + q*(1+16*r*(B+1)+max(abs(z) for z in c.values()))
    ps=[];qs=[];xs=[x]
    for t,n in blocks:
        P,Q,_=affine(t);P=P**n;Q=Q**n
        y=xs[-1]
        for a in t*n:
            assert y%2==int(a);y=step(y);bits+=1
        assert Q*(L*y-c[t])==P*(L*xs[-1]-c[t])
        assert (L*xs[-1]-c[t])%Q==0
        ps.append(P);qs.append(Q);xs.append(y)
    X=L*x-c[blocks[0][0]];Y=L*xs[-1]-c[blocks[-1][0]]
    A=prod(ps)*X; Z=prod(qs)*Y
    terms=[(c[blocks[j][0]]-c[blocks[j+1][0]])*prod(qs[:j+1])*prod(ps[j+1:]) for j in range(r-1)]
    terms=[t for t in terms if t]
    assert A+sum(terms)==Z
    assert 4*sum(map(abs,terms))<A
    # Remove zero subsums, then check every remaining subsum is nonzero in both orientations.
    while True:
        zero=next((mask for mask in range(1,1<<len(terms)) if sum(v for j,v in enumerate(terms) if mask>>j&1)==0),None)
        if zero is None: break
        terms=[v for j,v in enumerate(terms) if not zero>>j&1];deleted+=1
    for vals in ([A,*terms],[Z,*[-t for t in terms]]):
        assert all(sum(v for j,v in enumerate(vals) if mask>>j&1)!=0 for mask in range(1,1<<len(vals)))
    cross=2**vp(Y,2)*3**vp(X,3)
    ratio=Fraction(prod(qs)*cross,X)
    ratio2=Fraction(prod(ps)*cross,Y)
    # The two rational budget expressions differ by at most the dominance factor.
    assert ratio2/ratio==Fraction(A,Z)
    max_ratio=max(max_ratio,ratio,ratio2)
    # At each fixed extra prime choose the larger endpoint valuation.
    extra=S-{2,3}; T={2}|{p for p in extra if vp(Y,p)>vp(X,p)}
    prime_factor=prod(p**max(vp(X,p),vp(Y,p)) for p in extra)
    vals=[A,*terms]
    local=Fraction(prod(rough(v) for v in vals))
    for p in T: local*=Fraction(p**min(vp(v,p) for v in vals),p**vp(Z,p))
    assert local<=Fraction(X,prod(qs)*cross*prime_factor)
    assert all(rough(t)==1 for t in terms)
    prime_choices+=len(extra)
    max_prime_ratio=max(max_prime_ratio,ratio*prime_factor)
print('templates:',D,'L=',L,'centers:',centers)
print('windows:',trials,'verified parity steps:',bits,'zero subsums removed:',deleted)
print('largest exact budget-to-height ratio:',max_ratio)
print('fixed extra-prime choices:',prime_choices,'S=',sorted(S),'max prime-weighted ratio:',max_prime_ratio)
# A literal sharp one-chunk family.
for k in range(1,1001):
    x=2**k-1;y=3**k-1
    assert 2**k*(y+1)==3**k*(x+1)
    assert 2**k==x+1 and vp(y+1,2)==0 and vp(x+1,3)==0
print('sharp elementary examples:',1000)
