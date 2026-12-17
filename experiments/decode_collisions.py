"""Exact ternary collision counts for Decode-collisions.md."""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache

K = 4


def clocks(P, q, length):
    """All clocks of width P/q. The height band is half open."""
    base, split = 2**q, 2**(P % q)
    # x = 2**(q * initial_phase). Use right limits at breakpoints.
    points = set()
    for a in (1, split):
        x = Q(a)
        for _ in range(length+1):
            points.add(x)
            x /= 3**q
            while x < 1:
                x *= base
    for x in sorted(points):
        word = []
        for _ in range(length):
            assert 1 <= x < base
            H = P//q - int(x >= split)
            x *= 3**q
            b = 0
            while x >= base:
                x /= base
                b += 1
            assert b in (1,2)
            word.append((b, H))
        yield tuple(word)


@lru_cache(None)
def rows(mode, b, H, i, j):
    return tuple((u, v, (1 << (K-v))-(1 << (K-u)))
                 for u in range(H+1) for v in range(H+1)
                 if b+u > i and b+v > j and
                 ((mode == 'nonzero' and u != v)
                  or (mode == 'odd' and (u-v)%2)
                  or (mode == 'unit' and abs(u-v) == 1)))


@lru_cache(None)
def predecessors(mode, b, H, state):
    i, j, k, l, r = state
    return tuple((u, v, w, x, t//3)
                 for u, v, f in rows(mode, b, H, i, j)
                 for w, x, g in rows(mode, b, H, k, l)
                 if (t := (r << b)-f+g) % 3 == 0)


def count(mode, clock):
    vec = {(0,0,0,0,0): 1}
    for b, H in reversed(clock):
        out = {}
        for state, n in vec.items():
            for prev in predecessors(mode, b, H, state):
                out[prev] = out.get(prev, 0)+n
        vec = out
    return sum(vec.values())


def brute(mode, clock):
    """Independently enumerate each *single* path and histogram residues."""
    words = [(0,0,())]
    for b, H in reversed(clock):
        words = [(u, v, ((b, f),)+history)
                 for i, j, history in words for u, v, f in rows(mode,b,H,i,j)]
    hist = Counter()
    M = 3**len(clock)
    for _, _, history in words:
        z = 0
        for b, f in history:
            z = (3*z+f)*pow(2, -b, M) % M
        hist[z] += 1
    return sum(n*n for n in hist.values())


def run(mode, P, q, R, B):
    assert R**q < 2**P and P < K*q
    for clock in clocks(P,q,4):
        assert count(mode,clock) == brute(mode,clock)
    values = [count(mode, clock) for clock in clocks(P,q,B)]
    maximum = max(values)
    print(mode, P, q, 'length', B, 'clocks', len(values),
          'max', maximum, 'versus', 3**B, flush=True)
    assert maximum < 3**B
    return maximum


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    for mode, P, q, R in [('nonzero', 53,20,6), ('odd',16,5,9),
                           ('unit',13,4,Q(19,2))]:
        run(mode, P,q,R,40)
    # Entropy margins. The geometric entropy at 8/5 is below 1.53.
    assert 8**160 < (1 << 153)*5**100*3**60
    assert 3**12 > 2**19 and 3**5 < 2**8
    assert Q(1016,1000)*Q(153,100) < (1-Q(1,10**6))*Q(19,12)
    # Worst table entry saves more than 3/4 bit.
    assert 8*7018389423902396400**4 < 3**160
    q = Q(82,10**6)
    assert 5/q < 2**16
    assert Q(1006,1000)*(Q(8,5)-Q(3,160)+4*q*16+2*q*16/40) < (1-Q(2,10**6))*Q(8,5)
    print('all collision and entropy margins verified')
