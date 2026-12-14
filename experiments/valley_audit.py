"""Independent small-period audit and exact ranked-valley contradiction.
Run with python3 experiments/valley_audit.py. No external verification is rerun.
"""
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("Assertions are required")

X = 2**71
M = 164
A = F(631, 500)
# (T, first forbidden rank, upper numerator/denominator, lower pair)
BRACKETS = [
    (None, None, 206745572560704147, 130441933147714940,
     423372672964960618, 267118416222671843),
    (54, 22, 630118245525664765, 397560349370386783,
     6724555128221608268, 4242721909926539673),
    (54, 11, 7354673373747273033, 4640282259296926456,
     36143248623210700400, 22803850947114245497),
    (54, 4, 43497921996957973433, 27444133206411171953,
     79641170620168673833, 50247984153525417450),
    (70, 1, 325919355854421968365, 205632218873398596256,
     12261796429850908150604, 7736332199829210068325),
]


def logs(x, n=100):
    """Enclose log((1+x)/(1-x)) by summing a positive series."""
    assert 0 < x < 1
    lo = 2*sum(x**(2*i+1)/(2*i+1) for i in range(n))
    return lo, lo + 2*x**(2*n+1)/((2*n+1)*(1-x*x))


def geo(d, a=A):
    return (a**d-1)/(a-1)


def legacy(b):
    """First positive deficit by bit length, strict quadratic via isqrt."""
    assert b in (1, 2)
    rows, seeds = [], set()
    for s in range(3*b, 600 if b == 1 else 1800):
        n = 3**s
        # Increasing k strictly increases E and weakly increases the floor.
        for k in range(max(s+2*b, n.bit_length()), 2*s-b+1):
            d = 2**k
            e = d-n
            u = max(b, 2*k-3*s)
            if b == 1:
                lo, hi = 3**u, (n-1)//e
            else:
                lo = (5*3**u + 2**u-1)//2**u
                hi = (n+isqrt(n*d-1))//e
            if lo > hi:
                break
            if b == 1:
                rows.append(dict(s=s, k=k, u_min=u, x_max=hi))
            else:
                rows.append(dict(s=s, k=k, U=u, L=lo, upper=hi))
            seeds.update(6*y+1 for y in range(lo, hi+1, lo if b == 1 else 1))
    lengths = []
    for n in sorted(seeds):
        steps = 0
        while n != 1:
            assert steps < 10000
            n = step(n)
            steps += 1
        lengths.append(steps)
    name = 'single_even_cluster' if b == 1 else 'coherent_valley_propagation'
    old = json.loads(Path(__file__).with_name(name+'_results.json').read_text())
    assert rows == old['survivors'] and sum(lengths) == old['steps']
    if b == 1:
        assert sorted(seeds) == [a['n'] for a in old['uniqueSeeds']]
    else:
        assert len(seeds) == old['uniqueSeeds']
    return dict(rows=rows, seeds=len(seeds), steps=sum(lengths))


def certify():
    l2, u2 = logs(F(1, 3))
    l3, u3 = logs(F(1, 2))
    assert 1 < l3 and u2 < F(7, 10) and 3**12 > 2**19
    assert 3**100 > 1200**14 and 5*3**300 > 2*2**300*3600**14
    s0, c = 137500000000, 59000000
    assert 4**80 < 3**101 and geo(71, F(101, 80)) < c
    assert s0 > 84*c and 2*s0 < 2**39
    assert sum(F(3**i, f) for i, f in enumerate([1, 1, 2, 6, 24])) > F(71, 5)
    assert F(s0, 6*c) > 14*39*u2 + 3
    assert 4**500 < 3**631 and 3**44 < X < 3**45
    assert 3**44*2**18 < 4**44 < 3**44*2**19
    s, rows = 1, []
    for T, j, p, q, r, t in BRACKETS:
        cap = F(6*M, X-1)
        threshold = 0
        if T is not None:
            assert 1 <= j <= M and 3**T > X
            cost = 6*T*(geo(M-j+1)+j-1)
            assert cost <= s
            threshold = -(-cost.numerator//cost.denominator)
            cap = 6*(F(j-1, X-1)+F(M-j+1, 3**T-1))
        assert p*t-r*q == 1 and min(p,q,r,t) > 0
        assert r*u2-t*l3 < 0
        gap = p*l2-q*u3
        assert cap < gap and s < q+t
        rows.append(dict(T=T, first_forbidden_rank=j, required_s=threshold,
                         scaled_cap_ceiling=-(-10**6*cap*X//6),
                         scaled_gap_floor=10**6*gap*X//6, new_s=q+t))
        s = q+t
    tail = 10**21
    assert s >= tail and 2*tail < X and 71*u2 < 50
    assert 12*M < 2**11 and 11*u2 < 8
    assert tail > 84*geo(M) and tail > 708*6*geo(M)
    return dict(excluded_through=M, scaled_by='1000000 * 2^71 / 6',
                brackets=rows, tail=tail, tail_exponent_floor=tail//(6*geo(M)))


def independent_brackets():
    """Cross-check the five gap signs with a second series and integer rounding.
    -log(1-1/n) has tail after m terms at most 1/((m+1)*(n-1)*n**m).
    """
    scale = 10**68
    m = 130

    def bounds(n):
        lower = sum(scale//(i*n**i) for i in range(1,m+1))
        return lower, lower + m + scale//((m+1)*(n-1)*n**m) + 1

    # log(2)=log(3/2)+log(4/3), log(3)=2log(3/2)+log(4/3).
    lo, hi = bounds(3)
    a, b = bounds(4)
    for T,j,p,q,r,t in BRACKETS:
        ceiling = 6*M*scale//(X-1)+1 if T is None else (
            6*(j-1)*scale//(X-1)+6*(M-j+1)*scale//(3**T-1)+2)
        assert p*(lo+a)-q*(2*hi+b) > ceiling
        assert r*(hi+b)-t*(2*lo+a) < 0
    return len(BRACKETS)


def dimer():
    """Use the end brackets with the concurrent bidirectional height chain."""
    m = 705
    a, b = F(317, 300), F(631, 500)
    assert 9**300 < 8**317 and 4**500 < 3**631
    assert 9**(16*41)*3**(15*18) < 8**(16*41)*4**(15*18)
    W = sum(min(a**i,b**(m-i)) for i in range(m))
    assert W < 2*10**15
    l2,u2 = logs(F(1,3))
    _,u3 = logs(F(1,2))
    _,_,p,q,_,t = BRACKETS[0]
    assert F(6*m,X-1) < p*l2-q*u3
    c = F(82,100)/(2*10**15)
    assert 3*l2 > 2 and c*(q+t) > 71*u3
    assert F(16*m,15*3**71) < F(6*M,3**70-1)
    assert 16*m < 15*2**11 and c*10**21 > 708
    return dict(excluded_through=m, W_ceiling=-(-W//1),
                first_log_height_floor=(c*(q+t))//1)


def step(n):
    return (3*n+1)//2 if n%2 else n//2


if __name__ == '__main__':
    print(json.dumps(dict(legacy=[legacy(1), legacy(2)], ranked=certify(),
                          alternate_gap_checks=independent_brackets(), dimer=dimer()), indent=2))
