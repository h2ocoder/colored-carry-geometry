"""Exact constants and small regressions for Precision-budget.md."""
from fractions import Fraction as F
from pathlib import Path
from itertools import product
from math import gcd
from odd_density import B as n, A as s, L2, U2, L3, U3
from defect_gate import P, X, step

m = P**3
b = 3471000000
runs = 6000000
pairs = 1200000
d = n-s-90-runs-pairs


def cover_check():
    lines = Path(__file__).with_name('inverse_cover_results.txt').read_text().splitlines()
    assert len(lines)==29
    left, leaves = 2, 0
    for j,line in enumerate(lines[:-1],1):
        r = line.split()
        assert int(r[0])==j and int(r[4])==31*j//28
        hit, miss = int(r[6]),int(r[8])
        assert 3*left==hit+miss
        leaves += hit
        left = miss
    assert not left and leaves==26948336
    print('cover leaves',leaves,'classes',2*3**28)


def construction():
    assert d == 3845841831 and 64 + F(31*b,28)+3*28 <= d
    assert F(6,5)*2**(64-28)>6
    assert 0<n*L2-s*U3 and n*U2-s*L3<F(1,10**9)
    x = 2**66-1
    y = x+1
    assert y%3 and X<x<120*2**60
    assert x*(n*U2-s*L3)+1 < F(13441*n,100000)
    z=x
    a=0
    for j in range(1,246):
        a+=z%2
        z=step(z)
        assert 3**a>2**j and z>x
    assert a==155 and z%2==0 and step(z)<x
    assert 3**5>5*2**5
    initial=[32,48,64,96,128,192,256,384]
    o = s-a-b-pairs
    q,r = divmod(o-sum(initial),runs-len(initial))
    assert (q,r)==(519,621467)
    # Early run lengths fit even the crude all-ones size test.
    j=245
    for length in initial+[520]:
        assert 3**a*x > 2**(j+length)
        j+=length+1
        a+=length
    assert 3**519 > 2**520
    assert (155+o+pairs+b,245+o+runs+2*pairs+b+d)==(s,n)
    assert F(o*L3-(o+runs)*U2-pairs*(2*U2-L3))>10**9
    assert gcd(m,6)==1 and 60*20000==pairs and m<2**118
    assert 2*m*287**20000<289**20000
    assert 2**116<m<2**117
    k = (b*L3)//U2
    assert k==5501404840 and b*U3 < (k+1)*L2
    assert (k+245+116)*100>52*n
    print('genuine suffix length',b+d,'with',b,'odd steps')
    print('product modulus has at least',k+245+116+1,'bits')
    print('wrong step',246,'actual destination',step(z))


def precision():
    cap = F(s,3)-F(2*s-n-1,9)
    assert cap*2**86 < m and (1+F(1,4*X))*F(13441*n,100000)/(1-F(13441*n,100000*X))<cap
    assert cap*2**87 > m
    assert 5*2**83 < 2**86*(1-F(n,3*X))
    assert 2**86*(1-F(n,3*X))*X > 2**150
    print('low cut: at most 83 unchecked steps; touching mismatch above 2^150')
    print('symbolic normalized carry cap',cap,'sufficient budget',86)
    words=tests=overlap=0
    for k in range(1,12):
        for bits in product((0,1),repeat=k):
            words+=1
            a=carry=0
            for j,h in enumerate(bits):
                a+=h
                carry=3**h*carry+(h<<j)
            for x in (7,43,101):
                for y in (5,23,91):
                    error = 3**a*x+carry-(y<<k)
                    z=x
                    t=0
                    for h in bits:
                        if z%2!=h:
                            break
                        z=step(z)
                        t+=1
                    v=y
                    odd=depth=0
                    for h in reversed(bits):
                        if h and v%3!=2:
                            break
                        v=(2*v-h)//3**h
                        depth+=1
                        odd+=h
                    assert error % ((1<<t)*3**odd)==0
                    if t<k:
                        assert (error>>t)%2
                    if depth<k:
                        assert (error//3**odd)%3
                    if t+depth>k:
                        overlap+=1
                    assert (error==0)==(t==k and z==y)
                    tests+=1
    print('words',words,'fixed pairs tested',tests,'overlapping matches',overlap)


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('enable assertions')
    cover_check()
    construction()
    precision()
