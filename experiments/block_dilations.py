"""Exact arithmetic checks for Block-dilations.md (standalone, Python 3)."""
from fractions import Fraction as Q
from math import gcd
if not __debug__:
    raise SystemExit("Run without -O")

def logs(x, count=128):
    y=(Q(x)-1)/(Q(x)+1)
    assert 0<y<1
    low=sum(2*y**i/i for i in range(1,2*count,2))
    return low,low+2*y**(2*count+1)/((2*count+1)*(1-y*y))

l2,h2=logs(2)
l3,h3=logs(3)
p,P=l2/h3,h2/l3
assert Q('.630')<p<P<Q('.631')
assert (2*h2+logs(Q('4.26')/4)[1])/l3<Q('1.31919')
assert Q('1.31919')+Q('.0001')<Q('1.320')
assert Q('1.31919')+2*Q('.001')<Q('1.322')
assert Q('.322')<1-P and P<2*(1-P)
assert 31*Q('.000002')+Q('1e-12')<Q('.0001')
T=2**1024
assert 5*(1024+1)/(2*l3*T)<Q('.001')
assert 2**204>10**12
# J<=log2 T+1, number of words times multiplicity < T/2.
assert 2000*6*2**4<2**136 and Q(2,15)*1024>136
assert Q(1,125)*T-100>1024+4 and T*l2>125
print('Height and drift bounds passed.')

A,B=3473229337418774934657366,5504938256213345873657899
assert gcd(A,B)==1 and Q(A,B)-Q(1,B*B)<p<P<Q(A,B)+Q(1,B*B)
d=T//500
error=Q(2,B)+2*Q('1e-12')+Q(2*10**9,B)+Q(B,d//10**9)
assert error<Q('1e-9')
width=Q('1e-6')
assert (width-error)*d>T*Q(1,2**31)
assert (width+error)*(Q(1,d)+Q(1,1001))<Q('.01')*(width-error)
assert Q(1,d)+Q(1,10**9)<Q('.01')*(width-error)
distances=[]
for k in range(1,1001):
    r=int(k*p)
    distances.append((min(k*p-r,r+1-k*P),k))
assert min(distances)[0]>Q('.0009')
print('Grid and spacing bounds passed. Minimum nearest-integer distance at',min(distances)[1])

assert Q('.94')/3**6 > Q(1,2**10)
for r in range(1,32,6):
    assert r%2 and r%3
assert (31+90+1+62)<500
assert 18*(Q('8.52')+1)<2**10
print('Pooling, shift and size inequalities passed.')

assert Q('.320')<494*(1-P)-182<494*(1-p)-182<Q('.321')
assert 3-Q(3,4)*l3/h2<Q('1.812')
slope=Q('1.812')*Q('.321')/3
intercept=42+Q('1.812')*(Q('.321')*11+494)/3
assert slope==Q('.193884') and intercept<350
# If T<=100(log2 m+100), log2 m >= T/100 -100 >> log2 T for T>=2^1024.
assert slope*(Q(T,100)-100)>1024 and slope*T*l2>100
assert (Q('.995')-slope*Q('5.13'))*4000000>352
print('Entropy bound passed. Slope',slope,'intercept',intercept)
