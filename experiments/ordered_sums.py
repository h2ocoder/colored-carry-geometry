"""Check the numerical parts of Ordered-sums.md exactly.
Run alongside pade_height_cap.py for rational logarithm enclosures.
"""
from math import comb, factorial
from fractions import Fraction as Q
from pade_height_cap import logbounds


def entropy_upper(h):
    lower_log_sum = sum(comb(h,j)*logbounds(comb(h,j))[0] for j in range(h+1))
    return h-lower_log_sum/(2**h*logbounds(2)[1])


def geometry():
    l2,u2 = logbounds(2)
    l3,u3 = logbounds(3)
    lo,hi = 1-u2/l3,1-l2/u3
    assert Q('0.3690702464') < lo < hi < Q('0.3690702465')
    # At the folded band width W, a gap of 2 subtracts a, a gap
    # of 3 adds b. At four the closest distance exceeds beta.
    amin,amax = 1-2*hi,1-2*lo
    bmin,bmax = 3*lo-1,3*hi-1
    assert 2*amin>hi and min(4*lo-1,2-4*hi)>hi
    W = Q('0.304501')
    assert logbounds(Q(419,300))[1]/l3 + Q(1,2500)+Q(1,10**9)<W
    assert 1 < l3 < u3 < Q('1.1')
    assert 1/(Q(9,2)*u3)>Q(1,16)+Q(1,1000)
    assert 2*bmax < amin and 3*bmin>W
    assert W-amin+2*bmax < amin
    assert amin-2*bmax>Q(1,2500)
    print('Gap geometry passed. Maximum width used for seven terms',W)

    # For the rotation count, the oscillation of the sum of 307
    # sawtooth functions uses their exact order and one-sided limits.
    q = 307
    assert W < q*lo-113 < q*hi-113 < Q('0.304566')
    cuts = []
    for j in range(q):
        # Breaks of x -> sum_{i=1}^q {x-i*beta}, translated by -beta.
        assert (j*lo)//1 == (j*hi)//1
        cuts.append((j*lo%1,j*hi%1))
    cuts.sort()
    assert all(a[1]<b[0] for a,b in zip(cuts,cuts[1:]))
    osc = 1+max(q*u-i for i,(_,u) in enumerate(cuts))-min(q*l-i for i,(l,_) in enumerate(cuts))
    assert osc < 4
    print('307-step sawtooth oscillation below',int(1000*osc)+1,'/1000')


def arithmetic():
    # Sweep every permitted digit difference at each return.
    for h,gaps in [(4,[2,3]),(7,[2,3,3,5])]:
        reached = set(range(-h,h+1))
        stages = []
        for gap in gaps:
            reached = {v for v in reached if v%(1 << gap)==0}
            stages.append(sorted(reached))
            if gap == gaps[-1]:
                break
            reached = {3**(gap-1)*(v//2**gap)+e
                       for v in reached for e in range(-h,h+1)}
        assert reached=={0}
        print('Summands',h,'successive admissible differences',stages)
    # Check nondecrease and uniqueness of the outgoing digit for an odd input.
    for a in (1,3):
        prev = -1
        for x in range(1,4096,2):
            y, = [(a*x+t)//2 for t in (1,3) if (a*x+t)%4==2]
            assert y>=prev
            prev = y


def constants():
    # Y=log2(n)>4096. All constant and linear comparisons below
    # use the left endpoint. Positive slopes cover the full interval.
    Y = 4096
    assert 2*2000*4*2*32 < 2**22
    assert Q(Y,5)+22<Y/3
    assert 2**(Y//5) > 10**10 and Q(19*Y,100) > 20
    assert (Q(1,2500)*2**13>3 and Q(1,16)*2**6>3)
    assert 7*3*(2*5*3+1)<2**12
    assert Q(1,4)*2**Y>10*Y+40
    assert 147*Y < 2**(Y//2)
    rows = [(7,Q('9.35'),Q('0.304566'),4,Q(1),13,Q('2.44664'),13),
            (4,Q('5.235'),Q('0.369071'),1,Q('.99'),6,Q('2.03064'),5)]
    for h,A,f,osc,rate,c,H,fac in rows:
        assert factorial(h)<2**fac
        assert entropy_upper(h) < H
        assert h*rate > H*f*A
        gap = h*(rate*Y-c)-fac-2-H*(f*(A*Y+13)+osc)
        assert gap > 0
        print('Summands',h,'binomial entropy below',H,
              'lower minus upper bound in bits exceeds',int(1000*gap),'/1000')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    geometry()
    arithmetic()
    constants()
