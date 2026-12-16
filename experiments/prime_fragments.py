"""Six prime starts with a three-sum collision. Standard library only."""
from math import isqrt, prod
from functools import cache
from fractions import Fraction as Q
from three_sum_barrier import histories


STARTS = (1189610914941677707784179013859721,
 1189619947487261195157135073390201,
 1189692595938551634839504748273121,
 1189629060788667127494676974203041,
 1189639046941425075909812821322401,
 1189655350637398334376329039997601)

# Prime p maps to a generator and the factorization of p-1.
CERT = {
    59060657: (3, {2: 4, 53: 1, 257: 1, 271: 1}),
    162577: (5, {2: 4, 3: 2, 1129: 1}),
    12165636911: (7, {2: 1, 5: 1, 7: 1, 1069: 1, 162577: 1}),
    97325095289: (3, {2: 3, 12165636911: 1}),
    110489672000381972348807: (7, {2: 1, 7: 1, 1373: 1, 59060657: 1, 97325095289: 1}),
    1189610914941677707784179013859721: (29, {2: 3, 3: 1, 5: 1, 7: 1, 11: 1, 13: 1, 89633: 1, 110489672000381972348807: 1}),
    475091: (2, {2: 1, 5: 1, 7: 1, 11: 1, 617: 1}),
    10093532873: (3, {2: 3, 61: 1, 3529: 1, 5861: 1}),
    3582618745008367: (3, {2: 1, 3: 4, 7: 1, 313: 1, 10093532873: 1}),
    229287599680535489: (3, {2: 6, 3582618745008367: 1}),
    1189619947487261195157135073390201: (17, {2: 3, 3: 2, 5: 2, 7: 1, 11: 2, 13: 1, 19: 1, 29: 1, 475091: 1, 229287599680535489: 1}),
    284831: (7, {2: 1, 5: 1, 7: 1, 13: 1, 313: 1}),
    1187387: (2, {2: 1, 19: 1, 31247: 1}),
    9499097: (3, {2: 3, 1187387: 1}),
    56994583: (3, {2: 1, 3: 1, 9499097: 1}),
    2342508820941946009: (14, {2: 3, 3: 1, 11: 1, 17: 1, 191: 1, 47947: 1, 56994583: 1}),
    1189692595938551634839504748273121: (53, {2: 5, 3: 2, 5: 1, 7: 1, 11: 1, 13: 1, 1237: 1, 284831: 1, 2342508820941946009: 1}),
    97192421: (3, {2: 2, 5: 1, 13: 1, 157: 1, 2381: 1}),
    2915772631: (3, {2: 1, 3: 1, 5: 1, 97192421: 1}),
    134125541027: (2, {2: 1, 23: 1, 2915772631: 1}),
    6839401: (17, {2: 3, 3: 1, 5: 2, 11399: 1}),
    615546091: (21, {2: 1, 3: 2, 5: 1, 6839401: 1}),
    1153731580375303: (5, {2: 1, 3: 2, 31: 1, 3359: 1, 615546091: 1}),
    18459705286004849: (3, {2: 4, 1153731580375303: 1}),
    1189629060788667127494676974203041: (19, {2: 5, 3: 1, 5: 1, 7: 1, 11: 1, 13: 1, 134125541027: 1, 18459705286004849: 1}),
    5766373: (5, {2: 2, 3: 2, 31: 1, 5167: 1}),
    272959: (3, {2: 1, 3: 1, 7: 1, 67: 1, 97: 1}),
    1091837: (2, {2: 2, 272959: 1}),
    35539923248113: (5, {2: 4, 3: 1, 61: 1, 11117: 1, 1091837: 1}),
    1189639046941425075909812821322401: (31, {2: 5, 3: 2, 5: 2, 7: 1, 11: 1, 13: 1, 43: 1, 18731: 1, 5766373: 1, 35539923248113: 1}),
    16249687: (3, {2: 1, 3: 1, 29: 1, 47: 1, 1987: 1}),
    325673: (3, {2: 3, 40709: 1}),
    4650610441: (29, {2: 3, 3: 1, 5: 1, 7: 1, 17: 1, 325673: 1}),
    387888814442047: (3, {2: 1, 3: 1, 13901: 1, 4650610441: 1}),
    165064844965783984678700333: (2, {2: 2, 6547: 1, 16249687: 1, 387888814442047: 1}),
    1189655350637398334376329039997601: (17, {2: 5, 3: 2, 5: 2, 7: 1, 11: 1, 13: 1, 165064844965783984678700333: 1}),
}


@cache
def prove_prime(p):
    assert p > 1
    if p < 100000:
        assert all(p%d for d in range(2,isqrt(p)+1))
        return
    g, factors = CERT[p]
    assert all(0 < a and 1 < q < p for q,a in factors.items())
    assert prod(q**a for q,a in factors.items()) == p-1
    assert pow(g,p-1,p) == 1
    for q in factors:
        prove_prime(q)
        assert pow(g,(p-1)//q,p) != 1
    # Hence g has order p-1 modulo p. A composite has fewer than p-1 units.


def check():
    x=STARTS
    for v in x:
        prove_prime(v)
        assert v%15015 == 1
    assert len(set(x))==6 and sum(x[:3])==sum(x[3:])
    print('Certified prime starts, each 1 modulo 15015')
    for j,v in enumerate(x):
        print('Left' if j<3 else 'Right',v)
    print('Initial triple sum',sum(x[:3]))
    assert 10000*max(x)<10001*min(x)
    lo,hi,z,e,D,S,R=histories(Q(21,4),3)
    order=sorted(range(6),key=x.__getitem__)
    assert order[-1]==2
    all_values=[]
    for t in range(lo,hi+1):
        assert all(v>0 and v%3 for v in x)
        all_values.extend(x)
        Z=[3**(1-j)*(2*v+1) for j,v in zip(e[t],x)]
        assert sum(Z[3:])-sum(Z[:3])==D[t]
        assert all(Z[a]<Z[b] for a,b in zip(order,order[1:]))
        if t<hi:
            assert all(v%2 == int(z[t]<2)+e[t+1][i]-e[t][i]
                       for i,v in enumerate(x))
            x=tuple((3*v+1)//2 if v%2 else v//2 for v in x)
    assert sum(x[:3])==sum(x[3:])
    assert len(set(all_values))==len(all_values)==414
    assert min(all_values)==all_values[-6*lo+2]
    assert 4*max(all_values)<21*min(all_values)
    print('Final triple sum after',hi-lo,'steps',sum(x[:3]))
    print('Distinct states',len(all_values))
    print('Minimum',min(all_values),'maximum',max(all_values))
    print('Ratio in millionths (rounded up)',
          (max(all_values)*10**6+min(all_values)-1)//min(all_values))


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    check()
