"""Exact certificates for Finite-band.md, using the sibling cycle_spread.py."""
from fractions import Fraction as Q
from math import gcd
from cycle_spread import scaled_log, logs, check_periods, prove

W = Q(5251,1000)
TARGET = Q(1,10000)
DISCREPANCY = Q(1,10**6)
EPS = Q(1,10**15)
SCALE = 1 << 340
L2,U2 = (Q(x,SCALE) for x in scaled_log(3,SCALE))
L3,U3 = (Q(x,SCALE) for x in scaled_log(2,SCALE))
P0,P1 = L2/U3,U2/L3
CAP = 1+logs(W/3,40)[1]/L3
K = Q(152,1000)


def exp_bounds(x):
    assert 0 <= x <= Q(11,10)
    total = term = Q(1)
    for j in range(1,25):
        term = term*x/j
        total += term
    return total,total+term*x/25/(1-x/26)


def ranges():
    """List lower Stern-Brocot records. M bounds m until the next lower record."""
    a,b,c,d = 6586818670,10439860591,65470613321,103768467013
    assert b*c-a*d == 1 and Q(a,b) < P0 < P1 < Q(c,d)
    assert K*b/(b*L2-a*U3) < 2**71
    while b+d < 2**125:
        if Q(a+c,b+d) < P0:
            a,b = a+c,b+d
            yield b,K*b/(b*L2-a*U3)
        else:
            assert Q(a+c,b+d) > P1
            c,d = a+c,b+d
        assert b*c-a*d == 1


def capacity(k,u,v):
    """Count possible words from low sector [u,v] with all k endpoints low."""
    assert CAP < 1+u and 0 < u < v < 1
    ways = {0:1}
    for j in range(1,k+1):
        nextways = {}
        for s,n in ways.items():
            for t in (s,s+1):
                if u+t-j*P1 <= CAP and v+t-j*P0+EPS >= 0:
                    nextways[t] = nextways.get(t,0)+n
        ways = nextways
    return sum(ways.values())


def overlap(k,w):
    """Possible earlier windows charging the same high position."""
    count = 1
    for j in range(1,k+1):
        q = j*P0//1
        assert j*P1 < q+1
        if min(j*P0-q,q+1-j*P1) <= w+EPS:
            count += 1
    return count


# Columns are the inclusive range indices, observation length, sector endpoints / 10^8.
ROWS = [
    (0, 0, 66, 53232637, 54412982),
    (1, 1, 70, 79418588, 80628567),
    (2, 4, 74, 57976440, 58825691),
    (5, 8, 79, 73441317, 74674775),
    (9, 9, 82, 51138443, 52292113),
    (10, 10, 85, 54648778, 55882226),
    (11, 17, 90, 51138443, 51959690),
    (18, 28, 98, 55882246, 56925624),
    (29, 46, 106, 60626049, 61669427),
    (47, 49, 114, 60626049, 61669427),
    (50, 51, 123, 51138443, 51979630),
    (52, 53, 133, 54648778, 55620523),
    (54, 54, 139, 59392581, 60435959),
    (55, 57, 149, 58159113, 59202491),
    (58, 75, 161, 54648778, 55692156),
    (76, 113, 177, 55882246, 56847842),
    (114, 119, 192, 77324394, 78164036),
    (120, 137, 207, 54648778, 55502086),
    (138, 146, 225, 60626049, 61479357),
    (147, 156, 242, 58159113, 59012421)
]


def sectors():
    a,q = 10590737,16785921
    assert gcd(a,q)==1 and Q(a,q)-Q(1,q*q)<P0<P1<Q(a,q)+Q(1,q*q)
    assert Q(4,q)+Q(2*q,3*2**71)/L3 < DISCREPANCY
    assert (2/L3+2*DISCREPANCY)/12 < K
    rs = list(ranges())
    assert len(rs) == 157 and rs[0][0] > 2**36
    assert all(u<x and v<y for (u,v),(x,y) in zip(rs,rs[1:]))
    idx = 0
    print('First/last record, k, capacity, overlap, lower proportion in billionths')
    for i,j,k,U,V in ROWS:
        assert i==idx<=j and 0<k<=242
        idx = j+1
        assert Q(k,3*2**71)/L3 < EPS
        N,M = rs[i][0],rs[j][1]
        u,v = Q(U,10**8),Q(V,10**8)
        assert M*(exp_bounds(v*U3)[1]-exp_bounds(u*L3)[0]) < 2**k
        C = capacity(k,u,v)
        A = overlap(k,v-u)
        lower = (v-u-DISCREPANCY-Q(C,N))/A
        assert lower > TARGET
        print(i,j,k,C,A,lower*10**9//1)
    assert idx == len(rs)
    for regime in ((125,2,6),(256,2,12)):
        margin = prove(('5.251','1/10000',9,12),regime)
        print('Long regime',regime,'margin in millionths',margin*10**6//1)


def prefix_band():
    H = Q(21,4)
    assert H*exp_bounds(Q(1,6000))[1] < W
    ell = 51
    # A circular interval meeting the maximum number of cuts can start at a cut.
    z = logs(H/3)[1]/L3
    def possible(t):
        a = t*(P0 if t>=0 else P1)
        b = t*(P1 if t>=0 else P0)
        assert a//1 == b//1
        return a-a//1 <= z
    occ = max(sum(possible(j-i) for j in range(ell+1)) for i in range(ell+1))
    assert occ == 28
    count = (ell+1)*(1 << occ)
    upper = count*(Q(1,2**36)+Q(21000,2**ell))+Q(ell,2**36)
    assert upper < Q(1,2)
    print('Prefix band: sites, maximum flexible, word bound, upper covering fraction',
          ell+1,occ,count,upper)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    check_periods()
    sectors()
    prefix_band()
