"""Rational phase integrals for research/Cycle-energy-average.md."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from math import prod
from cycle_fourth_moment import hi, lo, unit

J = 40
MOD = F(3, 2)
STEP = F(9, 8)
SPLIT = F(4, 3)


def rotate(x):
    x *= STEP
    return x/MOD if x >= MOD else x


def patterns(start):
    # Compare only rational powers 2^t. Endpoints have measure zero.
    assert F(5, 4) <= start < SPLIT
    cuts = {start, MOD}
    for threshold in (F(1), start, SPLIT):
        x = threshold
        for _ in range(4*J+1):
            if x >= start:
                cuts.add(x)
            x /= STEP
            if x < 1:
                x *= MOD
    keys = sorted(cuts)
    terms = {}
    for x, y in zip(keys, keys[1:]):
        v = (x+y)/2
        pat = []
        for _ in range(J):
            assert start < v < MOD
            if v < SPLIT:
                pat.append(-1)
                v = rotate(v)
            else:
                v = rotate(v)
                j = 0
                while v < start:
                    assert v < SPLIT and j < 3
                    v = rotate(v)
                    j += 1
                assert 1 <= j <= 3
                pat.append(j)
        key = tuple(pat)
        terms[key] = terms.get(key, F(1))*y/x
    assert prod(terms.values()) == MOD/start
    return terms


@cache
def counts(j):
    words = unit(j)
    a = words[0].count('1')
    length = len(words[0])
    assert all(len(w) == length and w.count('1') == a for w in words)
    cs = []
    for w in words:
        v = 0
        for i, bit in enumerate(w):
            if bit == '1':
                v = 3*v+(1 << i)
        cs.append(v)
    pairs = Counter(x-y for x in cs for y in cs)
    quadruples = Counter()
    for x, m in pairs.items():
        for y, n in pairs.items():
            quadruples[x-y] += m*n
    assert sum(quadruples.values()) == len(words)**4
    rows = [[] for _ in range(3**a)]
    for d, n in quadruples.items():
        rows[d % (3**a)].append((d, n))
    return length, 3**a, rows


@cache
def energy(pat, r=0):
    if not pat:
        return 1
    length, base, rows = counts(pat[-1])
    z = r << length
    head = pat[:-1]
    return sum(n*energy(head, (z-d)//base) for d, n in rows[z % base])


def upper_log(n):
    # Round n up using its leading 44 bits, then use the log series.
    k = max(0, n.bit_length()-44)
    return k+hi((n+(1 << k)-1) >> k)


def run(R, exponent):
    patterns_by_weight = patterns(R/4)
    integral = F(0)
    penalty = F(0)
    for word, weight in patterns_by_weight.items():
        e = energy(word)
        integral += hi(weight)*upper_log(e)
        single = prod(energy((j,)) for j in word)
        assert single >= e
        penalty = max(penalty, upper_log((single+e-1)//e))
    d = F(16, 10**6)
    h = -d*lo(d)-(1-d)*lo(1-d)
    bound = (integral/J+4*hi(MOD)*(h+d*(11+penalty/4)))/(3*lo(3))
    print('R', R, 'patterns', len(patterns_by_weight), 'penalty <',
          int(penalty)+1, 'rate <', int(10**8*bound)+1, '/ 10^8', flush=True)
    assert bound*exponent < 1


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    assert [energy((j,)) for j in (-1, 1, 2, 3)] == [15, 258, 7554, 202748]
    assert energy((-1, 1)) == 2900 and energy((-1, 2, 2)) == 398562100
    assert energy((-1, 2, 2)*2) == 130741008065886800
    assert hi(F(51, 40)) < F(36, 100) and lo(MOD) > F(58, 100)
    run(F(5), F(202, 100))
    run(F(51, 10), F(2001, 1000))
