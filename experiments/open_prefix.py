"""Rational certificates for Open-prefix.md. Reuse the two shared_lifts sums."""
from fractions import Fraction as F
from pathlib import Path
from odd_density import (A,B,C,D,L2,L3,PL,PU,U2,U3,M,counts,slope,check_inputs)

X = 28*10**18
P = 2075 << 60
K = 70
BAD = 4*(K+1)*(54*K+2)
q = 16785921
FAST, SLOW = F('.86'), F('1.07')


def certify_inputs():
    check_inputs()
    assert F(K,3*X) < F(1,10**12)
    assert F(4,q)+F(2*q,3*X)/L3 < F(1,10**6)
    assert F(2,1)/L3+F(2,10**6)<F('1.8205')
    path = Path(__file__).with_name('shared_lifts_results.txt')
    lines = [s.split() for s in path.read_text().splitlines() if 'upper mass in units' in s]
    assert len(lines)==2
    for line, beta, bits, cap in zip(lines,(FAST,SLOW),(F('21.12'),F('17.48')),
                                     (F('1.023'),F(2376,2048))):
        assert F(line[-3]) == cap and F(line[-2]) == beta
        assert int(line[-1])**bits.denominator < 2**(256*bits.denominator+bits.numerator)
    assert P <= F('1.023')*M
    # Adjacent lower and upper approximants for the smaller floor.
    v,u = 630138897,397573379
    assert v*(A-u)-u*(B-v)==1
    assert F(u,v)<PL<PU<F(A-u,B-v)
    assert X*(L2-F(u,v)*U3)>F(1,4)
    # The mediant and lower endpoint are also adjacent.
    assert X*(L2-F(A+u,B+v)*U3)>F(1,4)
    assert X*(L2-F(A,B)*U3)>F('.02715')
    low = X*(v*L2-u*U3)
    high = X*((A-u)*L3-(B-v)*U2)
    spacing = 2680000000
    assert min(high,low-F(v,4),2*low-F(B,4))>spacing
    print('every proper pair separated by more than',spacing)
    print('smaller floor, minimum length and odd count',X,B,A)


def upper(n, binlog, beta):
    assert n >= B and n**binlog.denominator > 2**binlog.numerator
    a = F('21.12') if beta==FAST else F('17.48')
    b = (binlog-a)/(K*beta)
    c = b+F(3,2)/(K*beta)
    assert 0 < b < c < F(80,81)-F('.62')
    loss = (1-F(1,10**12))*(b-c*F(BAD+K+6,n)-F(345,n)/(K*beta))
    assert loss>0
    return (F('1.8205')+F(2*q,n)-loss)/12


def high_floor(m, end, cap):
    assert M <= m <= P and slope(1,0)[0]>F(1,4)
    assert slope(1,1)[1]<cap
    # When i>j and j>=t, n >= (t+1)B + tD. Test one row per t.
    for t in range(1,end+1):
        n = counts(t+1,t)[0]
        bits = F((n**100).bit_length()-1,100)
        bound = upper(n,bits,FAST)*M/m
        if t<end:
            assert bound < slope(t+1,t)[0]
        else:
            assert bound < cap < slope(t,t-1)[0]
    print('floor',m,'scaled cap',cap,'i<=j below',counts(end+1,end)[0])


def census(limit):
    # A positive scaled gap <0.1243 implies i/j<20/19.
    totals = [0,0,0]
    for j in range(1,limit//D+1):
        for i in range(1,(20*j-1)//19+1):
            if counts(i,j)[0]>limit:
                continue
            lo,hi = slope(i,j)
            for z,cap in enumerate(map(F,('.1243','.12412','.12207'))):
                if hi<=0 or lo>=cap:
                    continue
                assert 0<lo<=hi<cap
                totals[z]+=1
    assert M*L3>limit
    print('through',limit,'counts for 0.1243, 0.12412, 0.12207',totals)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('enable assertions')
    certify_inputs()
    assert upper(B,F('33.28'),SLOW)<F('.13441')
    assert F('.13441')/slope(1,0)[0]*2048<F('120.23')<2376
    # Strict displacement at the first possible time.
    d = 1120000000
    assert F(4*d,4*X+1+4*d) > B*(F('.13441')-F('.02715'))/X
    print('first length requires x < 120.23 * 2^60 and displacement <',d)
    high_floor(M,20,F('.12412'))
    high_floor(P,25,F('.12207'))
    for power in (41,42,43):
        census(1<<power)
