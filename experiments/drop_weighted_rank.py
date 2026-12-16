"""Exact checks for Drop-weighted-rank.md. Run with Python 3.10+."""
from fractions import Fraction as F
from math import gcd
from drop_switch_lifts import affine, words

U,V = 8192,59049
lam = F(V,U)


def height_test(L,R,m,H):
    return (8*L*H*(m+2)*lam**(L-1) < U**R and
            6*m*lam**R > L*H*U**(L-1))


def rank_mod(rows,p):
    basis = {}
    for row in rows:
        v = [x%p for x in row]
        for i in sorted(basis):
            if v[i]:
                a = v[i]
                v = [(x-a*y)%p for x,y in zip(v,basis[i])]
        if any(v):
            j = next(i for i,x in enumerate(v) if x)
            a = pow(v[j],-1,p)
            basis[j] = [a*x%p for x in v]
    return len(basis)


def check():
    for ps,dc in [([1,2],0),([2,1],5760)]:
        l,_ = words([4,4],ps)
        assert affine(l)==(U,V,71225+dc)
    assert gcd(U,V)==1 and 7<lam<8 and 7**5>2*U and lam>F(36,5) and F(36,5)**5>F(7,6)*2*U
    assert 76985<2*(V-U) and F(5760,U)/(lam-1)<1
    L = 64
    H = 2**L
    assert height_test(L,5*L,2**(59*L),H)
    assert height_test(L,5*L,1,H)
    low = next(i for i in range(L+1) if (L*H+1)**i >= (H+1)**L)
    assert low == 59
    print('rank at least',low,'at 384 pairs')
    H = L**(L//2)
    assert height_test(L,6*L,2**(59*L),H) and height_test(L,6*L,1,H)
    print('full rank at 448 pairs')

    # Interleave two primitive periodic streams. A polynomial identity
    # gives an upper bound over Q, elimination modulo 101 a lower one.
    a,b = '1100001001000','11011110011010111'
    assert len(a)==13 and len(b)==17
    e = [int((b if i%2 else a)[(i//2)%(17 if i%2 else 13)]) for i in range(448)]
    ps = [p for bit in e for p in ((2,1) if bit else (1,2))]
    assert len({tuple(ps[i:i+64]) for i in range(len(ps)-63)})==len(ps)-63
    # (X^26-1)(X^34-1)/(X^2-1) annihilates e. Divide by X-1
    # to annihilate its first differences.
    poly = [0]*59
    for i in range(0,26,2):
        poly[i] -= 1
        poly[i+34] += 1
    w = [-sum(poly[:i+1]) for i in range(58)]
    assert w[-1]==1 and sum(poly)==0
    dif = [y-x for x,y in zip(e,e[1:])]
    assert all(sum(c*x for c,x in zip(w,dif[t:]))==0 for t in range(len(dif)-57))
    assert rank_mod([dif[t:t+L] for t in range(5*L)],101)==57
    print('example rank 57, 896 levels without a repeated 64-level window')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
