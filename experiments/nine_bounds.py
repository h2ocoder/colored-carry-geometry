"""Exact phase, packing and counting checks for Nine-signs.md."""
from fractions import Fraction as Q
from math import gcd
from signed_pade import log_bounds

if not __debug__:
    raise SystemExit('Enable assertions')
L = 4_000_000
l2,h2 = log_bounds(2)
l3,h3 = log_bounds(3)
b0,b1 = Q('0.36907024642'),Q('0.36907024644')
assert b0 < 1-h2/l3 < 1-l2/h3 < b1
err = Q('0.000000001')
assert log_bounds(Q('4.501'))[1]/l3 - 1 + err < Q('.369273')
assert Q('.369273') + Q('.0059') < Q('.3752')
assert Q('.369273') + Q('.000005') < Q('.3693')
a,q = 65470613321,103768467013
assert gcd(a,q)==1 and Q(a,q)-Q(1,q*q)<l2/h3<h2/l3<Q(a,q)+Q(1,q*q)
assert Q(4,q)+Q(q,2**4096) < err


def rotation(q,lo,hi):
    scale = 10**16
    B = int(scale*(1-h2/l3))
    C = int(scale*(1-l2/h3))+1
    assert q*B//scale == q*C//scale
    assert Q(lo)*scale < q*B%scale < q*C%scale < Q(hi)*scale
    cuts = []
    for j in range(q):
        assert j*B//scale == j*C//scale
        cuts.append((j*B%scale,j*C%scale))
    cuts.sort()
    assert all(x[1]<y[0] for x,y in zip(cuts,cuts[1:]))
    osc = scale + max(q*u-i*scale for i,(_,u) in enumerate(cuts)) - min(
        q*a-i*scale for i,(a,_) in enumerate(cuts))
    assert osc < 10*scale
    print('Rotation',q,'fraction in',lo,hi,'oscillation below 10')


rotation(11847,'.3752','.37521')
rotation(6325,'.3693','.36931')
rotation(3414,'.005821','.005822')
for b in [b0,b1]:
    a,c=1-2*b,3*b-1
    for w in map(Q,['.3752','.3693']):
        u=w-b
        assert 0<u<c and u<a-c<a<b<w
        assert w-a<a-c and w+b<1
        assert a+b<1 and a+c==b
        assert 2*b>w and 3*b>1
        assert b-a>u and w-a<a
for gap,k,nxt,cap in [(1,1,48,34),(3,2,40,32),(3,2,48,40),(2,1,34,48)]:
    assert (1<<gap)*((nxt+4)//3**k) == cap
D={0}
for g,k,allowed in [(1,1,2),(2,1,4),(3,2,0)]:
    D={v+r for v in D for r in range(-3,4) if (v+r)%2**g==0}
    assert max(map(abs,D))==allowed
    D={3**k*(v//2**g) for v in D}
arc=[]
for d in (2,5,8,10,13,16,18,21,24):
    k=1+int(d*b0)
    lo,hi=k-d*b1,k-d*b0
    assert Q('.0474')<lo<hi<Q('.3568')
    arc.append((lo-Q('.006'),hi+Q('.0001')))
arc.sort()
assert all(x[1]<y[0] for x,y in zip(arc,arc[1:]))
jlo,jhi=Q('.00001'),Q('.00585')
assert Q('.50587')-jhi-err>Q('.5')
assert Q('.505875')-jlo+err<Q('.50587')
assert Q('.0059')-Q('.005875')-err>Q('.00002')
assert Q('.0059')-Q('.00587')<Q('.000031')
assert Q('.00002')>jlo and Q('.00002')+Q('.005822')+Q('.000005')<jhi
print('Reverse bounds, three-term reset and nine disjoint phase bands passed')

lo,hi=Q('.00584')-err,Q('.00584')+err
assert Q('.000005')-err > Q(1,2**18)
assert Q('.000003')-err > Q(1,2**19)
assert Q('0.30')*lo/2**18 > Q('.005871')/2**20 > Q(1,2**28)
assert Q(512,2**18)*hi<Q('.000012')
ell=Q('5.13')*L
assert Q('.005821')*(ell-24)-10>Q('.00582')*ell
assert Q('.000012')*2 < Q('.006')*Q('.00582')
p=Q('.006')
assert -(p*log_bounds(p)[0]+(1-p)*log_bounds(1-p)[0])/l2<Q('.053')
rate=Q('1.67808')
assert Q('1.67807')<log_bounds(Q(16,5))[0]/h2<log_bounds(Q(16,5))[1]/l2<rate
assert 9*Q('1.67807')-log_bounds(364)[1]/l2>Q('6.59')
assert 15*6 < 2**7


def spare(y):
    upper=rate*(Q('.36931')*(Q('5.13')*y+13)+10)
    saving=(Q('6.59')*(1-p)-3*Q('.053'))*Q('.00582')*Q('5.13')*y
    return 3*(y-20)-7-upper+saving


assert spare(L+1)>spare(L)>35000
print('Three-sum slack at log2 period 4000000 exceeds',int(spare(L)),'bits')
assert 19+3*28<110
print('Signed tuple lower bound > 4L-110, total correlation < 60 bits')
