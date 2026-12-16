"""Exact constants for Dilated-triples.md. Needs signed_pade.py."""
from fractions import Fraction as Q
from math import comb
from signed_pade import log_bounds

if not __debug__:
    raise SystemExit('Enable assertions')

l2, h2 = log_bounds(2)
l3, h3 = log_bounds(3)
assert log_bounds(Q('4.39'))[1]/l3 + Q(1,2**20) < Q('1.34655')
assert Q('.34655') < 1 - h2/l3 < 1 - l2/h3 < Q(1,2)
assert 6025 + 4096 + 1 < Q('2.5') * 4096
assert Q('0.995')*36 > 14 and 2**14 > 10000
assert 3*30 < 2**9
scale = 10**16
beta0 = int(scale*(1-h2/l3))
beta1 = int(scale*(1-l2/h3))+1
r = 7425
assert r*beta0//scale == r*beta1//scale
assert Q('.34655')*scale < r*beta0%scale < r*beta1%scale < Q('.34659')*scale
cuts = []
for j in range(r):
    assert j*beta0//scale == j*beta1//scale
    cuts.append((j*beta0%scale,j*beta1%scale))
cuts.sort()
assert all(a[1]<b[0] for a,b in zip(cuts,cuts[1:]))
osc = scale + max(r*y-i*scale for i,(_,y) in enumerate(cuts)) - min(
    r*x-i*scale for i,(x,_) in enumerate(cuts))
assert osc < 10*scale
print('Variable arc covered by {7425 beta}, oscillation below 10')

# Length and drift bounds: 2^(.995L-2) / (5.13L+10) is increasing.
def one_margin(L):
    return Q('.995')*L-40-Q('.34659')*(Q('2.75')*L+10)-10


assert one_margin(4097)>one_margin(4096)>100
assert 2**4000 > 2**60*(Q('5.13')*4096+10)
assert Q('.995')*4096-2>4000 and Q('.995')*l2>Q(1,4096)
assert Q('2.75')-Q('.995')>1
t = Q(1,2**100)
assert Q(1,2**25)>7*t and Q(1,2**25)+Q(7,2**30)+t < Q(1,2**20)
assert 2*h3*(Q(1,2**30)+t) < Q(1,2**28)
assert 6*(1+Q(1,2**28))**7 < 100
assert (2**9)**3>600
print('One-row margin above 100 bits, small-drift and scale tests passed')

# Coefficients indexed by powers of the three elementary symmetric functions.
def shifted(poly,i,sign):
    return {tuple(v+(d==i) for d,v in enumerate(k)):sign*w for k,w in poly.items()}


def total(parts):
    out={}
    for c,p in parts:
        for k,v in p.items():
            out[k]=out.get(k,0)+c*v
    return {k:v for k,v in out.items() if v}


P=[{(0,0,0):3},{(1,0,0):1},{(2,0,0):1,(0,1,0):-2}]
for j in range(3,8):
    P.append(total([(1,shifted(P[j-i-1],i,(-1)**i)) for i in range(3)]))
A=[]
sizes=[]
for d in [1,5,7]:
    M=total([(comb(d,j),P[j]) for j in range(d+1)])
    sizes.append(sum(map(abs,M.values())))
    assert max(map(sum,M))<=7
    A.append([M.get(tuple(j==i for j in range(3)),0) for i in range(3)])
assert sizes==[4,184,1488]
assert A==[[1,0,0],[5,-20,30],[7,-42,105]]
D=[[1,0,0],[Q(3,8),-Q(1,8),Q(1,28)],[Q(1,12),-Q(1,20),Q(1,42)]]
for i in range(3):
    assert sum(map(abs,D[i]))<=1
    for j in range(3):
        assert sum(D[i][k]*A[k][j] for k in range(3)) == (i==j)
assert 7*1488*2<2**26
print('Power sums at 1,5,7: coefficient norms',sizes,'inverse norm 1')

assert log_bounds(Q(16,5))[1]/l2<Q('1.67808')
def margin(B,L):
    left=min(Q('2.985'),B-Q('1.010'))*L-159
    right=Q('1.67808')*(Q('.34659')*(B*L+10)+10)
    return left-right


for B in (Q('2.75'),Q('5.13')):
    assert margin(B,10**6+1)>margin(B,10**6)>1100
    print('B',B,'triple-sum margin at L=1000000 exceeds',int(margin(B,10**6)),'bits')
