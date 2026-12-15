"""Check the band-capacity inequalities using integers and rational intervals."""
from fractions import Fraction as F
from itertools import product
from collections import Counter


def ln(x, terms=60):
    x = F(x)
    assert x >= 1
    if x>2:
        k=max(1,x.numerator.bit_length()-x.denominator.bit_length()-1)
        lower, upper = ln(x/(1<<k), terms)
        lo2,hi2 = ln(2,terms)
        return lower+k*lo2,upper+k*hi2
    y = (x-1)/(x+1)
    lower = sum(2*y**i/i for i in range(1,2*terms,2))
    return lower, lower + 2*y**(2*terms+1)/(1-y*y)


def divided_log(x,y):
    a,b = ln(x)
    c,d = ln(y)
    return a/d,b/c


def constants():
    pl,pu=divided_log(2,3)
    tl,tu=divided_log(3,2)
    # For b >= 1-p, h=b-(2-tau)(b+p-1). It increases in b.
    for W,den in [(F(3),10),(F(4),27),(F(9,2),56),(F(5),None),
                  (F(11,2),500),(F(23,4),50000)]:
        z=F(1,den) if den else F(9,1000)
        b=divided_log(W,3)[1]-1
        h=b-(2-tu)*max(0,b+pl-1)
        pressure=divided_log(1+z+z*z,2)[1]+z*divided_log(1/z,2)[1]
        assert h+pressure < F(1,2)
        print('band',W,'outlier rate',z,'upper exponent millionths',
              1+(10**6*(h+pressure))//1)
    assert 111**1000 * 10**100 < 2**483 * 100**1000
    # Endpoint distance for the finite small-correction estimate.
    assert 2*256*2 < 2**(13*256//120)
    assert (F(257,256))**120 < 2**13
    # Distinctness threshold for a quadratic envelope.
    b0=1-pu+(pl-F(1,2))/(tu-1)
    assert 1+b0 > divided_log(F(57544,10000),3)[1]
    b1=1-pl+(pu-F(1,2))/(tl-1)
    assert 1+b1 < divided_log(F(57545,10000),3)[0]


def bad_masks():
    # c[e] counts masks with e misses, weighted by both choices on consecutive misses.
    for m in range(1,14):
        good,bad=Counter({0:1}),Counter()
        for _ in range(m):
            good,bad=good+bad,Counter({j+1:good[j]+2*bad[j] for j in good.keys() | bad.keys()})
        direct=Counter()
        for bits in product((0,1),repeat=m):
            direct[sum(bits)] += 2**sum(a*b for a,b in zip(bits,bits[1:]))
        assert direct == good+bad
        for z in [F(1,10),F(1,27),F(9,1000)]:
            assert sum(v*z**j for j,v in direct.items()) <= (1+z+z*z)**m
    print('mask counts through 13 passed')


def ratio_test(x, m, ratio):
    # Independent exact checks on actual windows. Optimize the band across
    # all possible lower endpoints subject to inclusion of the initial state.
    w=[x]
    for _ in range(m):
        a=w[-1]
        w.append((3*a+1)//2 if a%2 else a//2)
    lows={a for a in w if a<=x<=ratio*a}
    hits,low=max((sum(a<=v<=ratio*a for v in w[1:]),a) for a in lows)
    high=ratio*low
    B=F(1)
    raw=F(x)
    last=True
    raw_misses=0
    for a,y in zip(w,w[1:]):
        if a%2:
            B*=F(3*a+1,3*a)
    for a,y in zip(w,w[1:]):
        if last:
            assert low<=raw*B<=high*B
            assert any(low<=nxt*B<=high*B for nxt in [raw/2,raw*3/2])
        raw*=F(3 if a%2 else 1,2)
        assert raw<=y<=raw*B
        last=low<=raw*B<=high*B
        assert last or not (low<=y<=high)
        raw_misses+=not last
    assert raw_misses<=m-hits
    return hits


if __name__=='__main__':
    if not __debug__: raise SystemExit('Enable assertions')
    constants()
    bad_masks()
    tests=0
    for x in list(range(1,801))+[27,6171,837799,2**64-1,2**256-1,2**512-1]:
        for ratio in [3,4,5]:
            ratio_test(x, x.bit_length(),ratio)
            tests+=1
    print('actual fitted-band checks',tests)
    for i in (64,256,512):
        # An explicit long expanding prefix, with no claim about its tail.
        x=(1<<i)-1
        assert ratio_test(x,i,3)==2
    print('expanding controls passed')
