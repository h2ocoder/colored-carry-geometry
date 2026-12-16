"""Exact checks for Odd-density.md, using only Python's standard library.

External numerical premise: a nontrivial positive cycle has minimum >= 2^71.
No irrationality-measure estimate enters this certificate.
"""
from fractions import Fraction as F
from math import gcd
from cycle_spread import DISC, logs
from exact_phase_transfer import N, S, SCALE, weight

L2, U2 = logs(2, 160)
L3, U3 = logs(3, 160)
PL, PU = L2/U3, U2/L3
M = 2**71
K = 68
A, B = 6586818670, 10439860591
C, D = 65470613321, 103768467013
OLD, NEW = F("0.15176"), F("0.128")


def counts(i, j):
    return B*i + D*j, A*i + C*j


def slope(i, j):
    n,s = counts(i,j)
    return M*(L2-F(s,n)*U3), M*(U2-F(s,n)*L3)


def check_inputs():
    assert B*C-A*D == 1 and F(A,B) < PL < PU < F(C,D)
    assert slope(1,0)[0] > 2
    assert slope(1,1)[1] < NEW
    assert slope(6,5)[0] > OLD
    assert slope(13,12)[0] > F('0.1303')
    assert slope(14,13)[0] > F('0.129')
    assert slope(15,14)[0] > NEW
    assert counts(7,6)[0]**10 > 2**393
    assert counts(14,13)[0]**10 > 2**404
    assert counts(15,14)[0]**50 > 2**2027
    assert OLD / NEW < F(6,5)
    assert U3 < F('1.1')
    assert F(2,3) < L2 < U2
    a, q = 10590737, 16785921
    assert gcd(a,q) == 1
    assert F(a,q)-F(1,q*q) < PL < PU < F(a,q)+F(1,q*q)
    assert F(4,q)+F(2*q,3*M)/L3 < DISC
    assert 2/L3+2*DISC < F('1.8205') < OLD*12
    # The 160-term logarithms above enclose p well enough for these cuts.
    assert N > K and gcd(N,S) == 1
    assert F(S,N) < PL < PU < F(S,N)+F(1,2*K*N)
    assert F(6931,10000) < L2


def transfer(remove_multiples=True, height_cap=F(6,5)):
    # Rational indices only order the cuts. The actual cut heights are
    # exact rational powers, since 3^(j log_3 2) = 2^j.
    phases = {j*S % N:j for j in range(K+1)}
    cuts = sorted(list(phases)+[N])
    assert len(cuts) == K+2
    def height(cut):
        if cut == N:
            return F(3)
        j = phases[cut]
        return F(2**j,3**(j*S//N))
    # Charge 2/3 at shell 1 and shells >= 4. Charge the full cost at 2 and 3.
    costs = (F(2,3), F(8,9), F(26,27))
    weights = {d:tuple(weight(d, c) for c in costs) for d in range(-K,K)}
    mass = 0
    for l,u in zip(cuts,cuts[1:]):
        j = phases[u%N]
        width = height(u)-height(l)
        assert width > 0
        mult = [1+(height_cap*M*3**h*width)//2**K for h in range(4)]
        if remove_multiples:
            # The candidate residue class is contained in at most U consecutive
            # lifts of a progression of step 2^K. At least floor(U/3) of these
            # U lifts are divisible by 3 and therefore unavailable on a cycle.
            mult = [x-x//3 for x in mult]
        v = [SCALE*x for x in mult]
        for t in range(K):
            lower, upper = (l-t*S) % N, (u-t*S) % N or N
            assert upper-lower == u-l and not lower < S < upper
            w1, w2, w3 = weights[t-j]
            for h in range(1, len(v)):
                w = w2 if h == 2 else w3 if h == 3 else w1
                v[h] = (v[h]*w+SCALE-1)//SCALE
            if lower < S:
                v = [a+b for a,b in zip(v, v[1:]+[0])]
            else:
                v = [a+b for a,b in zip([0]+v, v+[0])]
        mass += sum(v)
    if height_cap == F(4,3):
        assert remove_multiples and mass**50 < SCALE**50 * 2**1059
        print("Upper mass times 2^256 at floor multiplier 4/3 =", mass)
    elif remove_multiples:
        assert height_cap == F(6,5)
        assert mass**20 < SCALE**20 * 2**423
        print("69 cells, 68 steps, upper mass times 2^256 =",mass)
    else:
        assert mass**40 < SCALE**40 * 2**849
        print("Upper mass before removing multiples of three times 2^256 =",mass)
    return mass


def charges():
    bad = 4*(K+1)*(54*K+2)
    assert F(K,3*M) < F(1,10**12)
    assert F(bad,counts(7,6)[0]) < F(2,10**6)
    for logn, cap in [(F('39.3'), F('0.1303')), (F('40.4'), F('0.129')),
                      (F('40.54'), NEW)]:
        b = (logn-F(423,20))/K
        cost = b+F(2,K)
        assert cost < F(26,81)
        loss = (1-F(1,10**12))*(b-cost*F(2,10**6))
        assert (F("1.8205")-loss)/12 < cap
        print("Assuming scaled gap >= 0.128 and log2(n) >=",logn,
              "gives scaled gap <",cap)


def first_pair():
    n,s = counts(1,1)
    q = slope(1,1)[0]
    assert q > F("0.113934") and n**100 > 2**3673
    assert OLD/q < F(4,3)
    transfer(height_cap=F(4,3))
    bad = 4*(K+1)*(54*K+2)
    for bits, target in [(F('21.18'), F(6,5)), (F('21.15'), F(2384,2048))]:
        b = (F('36.73')-bits)/K
        cost = b+F(2,K)
        assert cost < F(26,81)
        loss = (1-F(1,10**12))*(b-cost*F(bad,n))
        assert (F("1.8205")-loss)/(12*q) < target
    assert counts(1,2) == (217976794617,137528045312)
    assert 2*n > counts(1,2)[0]
    print("First period", n, "requires m < 2384 * 2^60")


def census(limit, threshold=NEW):
    old, new = set(), set()
    for i in range(1,limit//B+1):
        for j in range(1,(limit-B*i)//D+1):
            n,s = counts(i,j)
            lo,hi = slope(i,j)
            if hi <= 0 or lo >= OLD:
                continue
            assert 0 < lo < hi < OLD
            assert n not in old
            old.add(n)
            if hi < threshold:
                new.add(n)
            else:
                assert lo >= threshold
    print("Through",limit,"old admissible",len(old),"new admissible",len(new))
    print("Removed", sorted(old-new))
    return len(old), len(new), old-new


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    check_inputs()
    assert transfer() <= transfer(remove_multiples=False)
    charges()
    first_pair()
    assert census(2**40) == (34,30,{695689826215,809898153819,924106481423,1038314809027})
    assert census(2**41)[:2] == (141,120)
    assert counts(15,14)[0] == 1609356447047
    assert 0 < slope(1,1)[0] < slope(1,1)[1] < NEW
    assert counts(16,15)[0] == 1723564774651
