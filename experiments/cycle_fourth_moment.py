"""Exact constants for research/Cycle-fourth-moment.md, Python 3.10+."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from itertools import product


@cache
def log2_bounds(u):
    """Enclose log2(u) between decimal rationals."""
    u = F(u)
    assert u > 0
    # Use the rapidly converging atanh series after range reduction.
    k = u.numerator.bit_length()-u.denominator.bit_length()
    u /= F(2)**k
    if u < 1:
        u *= 2
        k -= 1
    assert 1 <= u <= 2

    def log_bounds(v):
        t = (v-1)/(v+1)
        l = sum(2*t**(2*j+1)/(2*j+1) for j in range(18))
        return l, l+2*t**37/(37*(1-t*t))

    l, h = log_bounds(u)
    x, y = log_bounds(F(2))
    scale = 10**13
    return k+F((l*scale)//y, scale), k+F((h*scale)//x+1, scale)


def lo(u):
    return log2_bounds(u)[0]


def hi(u):
    return log2_bounds(u)[1]


def unit(j):
    """-1 gives B, nonnegative j gives A followed by j attached B's."""
    if j == -1:
        return ['110', '101', '011']
    slots = [(0, 1)]
    for i in range(j):
        t = 2+3*i
        slots.extend(((t-1, t, t+1), (t+1, t+2)))
    out = []
    for ps in product(*slots):
        if all(x < y for x, y in zip(ps, ps[1:])):
            out.append(''.join('1' if i in ps else '0' for i in range(2+3*j)))
    return out


def energy(words):
    assert len(set((len(w), w.count('1')) for w in words)) == 1
    base = 3**words[0].count('1')
    vals = []
    for w in words:
        c = 0
        for i, bit in enumerate(w):
            if bit == '1':
                c = 3*c+(1 << i)
        vals.append(c)
    counts = Counter((x-y) % base for x in vals for y in vals)
    return sum(n*n for n in counts.values())


def rate(R, q):
    a, b = lo(3), hi(3)-1
    if R <= 4:
        assert q <= F(1, 100)
        width = hi(R/2)
        value = min(b, width)*hi(6)+max(0, width-(a-1))*hi(F(5, 2))
        x, bits = 4*q, 3
    else:
        assert R == 5 and q <= F(1, 1000)
        e, ee = lo(F(5, 4)), hi(F(5, 4))
        g, gg = 2*(a-1)-1, 2*b-1
        w, ww = 1-b-ee, 1-(a-1)-e
        h, hh = 2*g-ee, 2*gg-e
        assert 0 < h <= hh < w and g > 2*ww-h
        value = hh*hi(2900)+(ww-h)*hi(398562100)+(gg-2*w+hh)*hi(7554)
        x, bits = 16*q, 8
    entropy = -x*lo(x)-(1-x)*lo(1-x) if x else F(0)
    return (value+4*b*(entropy+bits*x))/(3*a)


def check():
    assert F(5849625, 10**7) < lo(3)-1 < hi(3)-1 < F(5849626, 10**7)
    assert F(3219280, 10**7) < lo(F(5,4)) < hi(F(5,4)) < F(3219281, 10**7)
    # Verify the types immediately following a free B. The reference
    # phase is t in [e,1-b), with the next block at t+g mod b.
    for b1, e in product(log2_bounds(3), log2_bounds(F(5,4))):
        check_phases(b1-1, e)


def check_phases(b, e):
    g = 2*b-1
    edge = e+b-3*g
    assert e < edge < 1-b
    assert min(edge-e, 1-b-edge) > F(1, 100)
    for l, r, labels in [(e, edge, 'A++A++'), (edge, 1-b, 'A+B')]:
        for j, label in enumerate(labels, 1):
            u = ((l+r)/2+j*g)//b
            i, k = {'A': (1-b, b), '+': (0, e), 'B': (e, 1-b)}[label]
            # Affine inequalities checked at every corner of the box.
            assert u == [0,1,1,1,2,2][j-1]
            assert l+j*g-u*b >= i and r+j*g-u*b <= k
            for diff in (l+j*g-u*b-i, k-r-j*g+u*b):
                assert diff == 0 or diff > F(1, 10000)


def check_rates():
    assert [len(unit(i)) for i in (-1, 0, 1, 2)] == [3, 2, 8, 30]
    assert energy(unit(0)) == energy(['101', '011']) == 6
    assert energy(unit(-1)) == 15 and energy(unit(1)) == 258
    for tags, expected in [((2,), 7554), ((-1,1), 2900), ((-1,2,2), 398562100)]:
        words = [''.join(row) for row in product(*(unit(t) for t in tags))]
        assert energy(words) == expected
    for R, den in [('2.9', 1000), ('3', 2000), ('3.1', 20000),
                   ('3.11', 50000), ('3.116', 500000), ('5', 10**6)]:
        v = rate(F(R), F(1, den))
        assert v < (F(49975, 100000) if R == '5' else F(1, 3))
        print(R, 'q = 1 /', den, 'rate below', (v*10**8//1+1), '/ 10^8')
    assert rate(F('3.11682297'), F(0)) < F(1, 3)
    assert F(49975, 100000)*F(2001, 1000) < 1


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    check()
    check_rates()
