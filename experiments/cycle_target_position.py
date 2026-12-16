"""Exact certificate for research/Cycle-target-position.md."""
from fractions import Fraction as F
from itertools import product

from cycle_product_band import P, Q, one_sided, continued_fraction
from cycle_product_transfer import anchored, number

WIDTH = Q + 2*(P+1) + (1 << 20)
BLOCK = 256
E = (1, 2, 3)
# Entries are forward strings of odd-step exponents. Requiring a
# fourth digit at 15 prevents ambiguity with 31 at a window edge.
WORDS = {7: ((1,1,2),), 11: ((1,2,2), (1,2,3)),
         15: ((1,1,1,2), (1,1,1,3)), 23: ((1,1,3),), 27: ((1,2,1),)}
SIGNS = {(x,t): [(a,)+w for w in words for a in E if a % 2 == t]
         for x, words in WORDS.items() for t in (0,1)}
PAIRS = (9, 13, 25, 29)


def patterns():
    yield WORDS[7]
    # A survivor outside +/-1 (mod 9).
    yield tuple((a,b,1,j) for a,b,j in product(E,E,(1,2))
                if (3*(-1)**a+1)*pow(2,-b,9) % 9 not in (1,8))
    for h,t in product(PAIRS, (0,1)):
        edges = []
        for x,a in SIGNS:
            z = (h*pow(x,-1,32) % 32, t ^ a)
            if z in SIGNS and z >= (x,a):
                edges.append(sorted({z, (x,a)}))
        assert 1 <= len(edges) <= 6
        for forbidden in product(*edges):
            yield tuple(w for v in forbidden for w in SIGNS[v])


def small_cases():
    caps = []
    for a,b,end,hi in one_sided():
        cap = 1+int(F(3*b,8*(a-hi*b)))
        if cap < 1 << 71:
            continue
        j = 1
        while 4*3**j <= 7*cap:
            j += 1
        assert j <= BLOCK and b >= 1 << 36
        caps.append((j,b))
    assert len(caps) == 162
    return caps


def count(pattern, caps):
    data = anchored(pattern, BLOCK, WIDTH)
    A = [number(data,i) for i in range(BLOCK+1)]
    assert A[-1]**2 < 3**BLOCK
    for k in range(1,2*BLOCK+1):
        B = A[-1]**(k//BLOCK)*A[k % BLOCK]
        if k <= BLOCK and 2*B < 1 << 130:
            continue
        assert 4*8230*B**2 < 3**(k-1)
    return max(F(A[j],b) for j,b in caps)


def verify_words_and_lifts():
    for x,words in WORDS.items():
        for w in words:
            # Recover the input from a generic odd final value.
            y, bits = 1, 1
            for e in reversed(w):
                bits += e
                y = ((1 << e)*y-1)*pow(3,-1,1 << bits) % (1 << bits)
            assert bits >= 5 and y % 32 == x
    lifts = [t for t in range(96) if t % 32 in PAIRS and t % 3]
    assert len(lifts) == 8
    for bits in product((0,96), repeat=8):
        U = [a+b for a,b in zip(lifts,bits)]
        assert len({a*b*c % 192 for a,b,c in product(U,repeat=3)}) == 32
    for x in (11,27):
        assert 19 in {(x*a) % 32 for a in PAIRS}
        assert {3,7,11,15,19,23,27,31} == {
            (u*a*b) % 32 for u,a,b in product((7,x),PAIRS,PAIRS)}
    assert {5,21} <= {a*b % 32 for a,b in product(PAIRS,repeat=2)}
    # All low-code generating sets contain a 7 and one of 11 or 27.
    for mask in range(1 << len(SIGNS)):
        S = [c for i,c in enumerate(SIGNS) if mask & (1 << i)]
        if not any(x == 7 for x,a in S):
            continue
        pairs = {(x*y % 32,a^b) for (x,a),(y,b) in product(S,repeat=2)}
        if not set(product(PAIRS,(0,1))) <= pairs:
            continue
        assert any(x in (11,27) for x,a in S)
        assert len({(x % 8,a) for x,a in S}) >= 3


def check():
    continued_fraction()
    verify_words_and_lifts()
    caps = small_cases()
    tests = list(patterns())
    assert len(tests) == 118
    peak = max(count(p,caps) for p in tests)
    assert peak < F(18,25)
    assert 21001*(F(1,100000)+6*F(1,10**6)) < F(1,2)
    assert (BLOCK+1)*(F(1,100000)+6*F(1,10**6)) < F(7,25)
    print("signatures", len(tests), "small-period intervals", len(caps))
    print("largest small-period fraction", peak)
    print("verified all 256 lifts of eight pair classes modulo 192")


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
