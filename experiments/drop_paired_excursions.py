"""Exact checks for research/Drop-paired-excursions.md. Python 3.10+, standard library."""
from collections import Counter
from fractions import Fraction as F
from math import gcd

MINIMUM = 1 << 17
S0, N0 = 72057431991, 114208327604


def ln_bounds(x):
    t = F(x-1, x+1)
    lower = 2*sum(t**j/j for j in range(1, 161, 2))
    return lower, lower + 2*t**161/(161*(1-t*t))


def constants():
    # A small, independent check of the minimum used in this note.
    for start in range(3, MINIMUM, 2):
        x = start
        for _ in range(2048):
            x = (3*x+1)//2 if x % 2 else x//2
            if x < start:
                break
        assert x < start
    a, A = ln_bounds(2)
    c, C = ln_bounds(3)
    lo, hi = c/A, C/a
    eps = F(1, 2*MINIMUM)
    rho_lo, rho_hi = 2*lo-3, 2*hi-3
    assert a > F(2, 3) and A < 1
    assert rho_hi + 2*eps < F(17, 100)
    assert 8-5*(hi+eps) > F(3, 40)
    assert 9**5 < 2*8**5 and 9**6 > 2*8**6
    gamma = F(59049, 65536) + F(131405, 65536*MINIMUM)
    assert 0 < gamma < 1 and F(15, 2)/(1-gamma) < 76
    assert 72**5 == 1934917632
    # The two denominator thresholds used to rule out just one rise.
    for p, q, r, t, error, limit in (
            (84, 53, 65, 41, eps, 94),
            (1054, 665, 485, 306, F(1, 2**36), 971)):
        assert p*t+1 == r*q and q+t == limit
        assert F(p, q) < lo < hi + error < F(r, t)
    assert 15+F(9, 40)*94 > 36 and 2**36 - 5 > 2**35
    assert 15+F(9, 40)*971 > 201
    assert 971**20 < 2**200
    assert F(972, 971)**(20*40) < 2**9
    # A constant-composition code for direct pairs.
    assert F(25, 16)**400 * F(16, 9)**68 < 2**317
    assert F(80, 9) * 8230 / a < 110000
    p, q = 77722111891822, 457390679606425
    u, v = 82178334690465, 483615324366283
    assert p*v - q*u == 1
    assert (3*v+u)*A < 2*v*c
    error = (3*(q+v)+p+u)*a - 2*(q+v)*C
    assert error > 0 and error**4 * 2**213 > F(80, 9)**4
    assert 2*(q+2*v) == 2849242656677982
    assert S0 % 2 and N0*a > S0*C
    assert 3 * (1 << 71) * (N0*a-S0*C) / S0 > F(54174, 100000)
    assert (F(80, 3) * 2**18) < F(54174, 100000)*S0
    # Parameters of the rational comparison family.
    assert 177*rho_lo - 30 > F(7, 100)
    assert 176*rho_hi < 30
    assert 0 < 177 - 30/rho_lo < 177 - 30/rho_hi < F(1, 2)
    assert F(7, 200*354) > F(1, 11000)


def de_bruijn(order):
    """Read the edge labels of an Euler circuit on binary (order-1)-words."""
    mask = (1 << (order-1)) - 1
    stack, out = [(0, None)], []
    count = [0]*(mask+1)
    while stack:
        v, label = stack[-1]
        if count[v] == 2:
            stack.pop()
            if label is not None:
                out.append(label)
        else:
            bit = count[v]
            count[v] += 1
            stack.append((((v << 1) | bit) & mask, bit))
    return out[::-1]


def groups(g, d):
    """Encode one Thue-Morse bit and one distinct-window bit in each group."""
    assert 0 < 2*d < g
    order = (g-1).bit_length()
    marks = de_bruijn(order)[:g]
    assert len({tuple(marks[i:i+order]) for i in range(g-order+1)}) == g-order+1
    assert len({tuple((marks*2)[i:i+3*order]) for i in range(g)}) == g
    parity = [i.bit_count() % 2 for i in range(g)]
    for r in range(1, g//3+1):
        for i in range(g-3*r+1):
            assert parity[i:i+r]*3 != parity[i:i+3*r]
    lengths = []
    for i in range(g):
        group = [6]*30
        group[0] = group[1] = 5
        group[5+2*parity[i]+marks[i]] = 5
        if i >= g-d:
            group[16] = 5
        lengths.extend(group)
    assert sum(lengths) == 177*g-d
    return lengths


def word(lengths):
    return ''.join('110'*j+'0' for j in lengths)


def rational_example(lengths, full=False):
    """Construct the exact positive rational fixed point, then use actual parity."""
    bits = word(lengths)
    n = sum(lengths)
    den = 2**len(bits) - 9**n
    assert den > 0 and gcd(den, 6) == 1
    c = 0
    for j, bit in enumerate(bits):
        if bit == '1':
            c = 3*c + 2**j
    x = minimum = maximum = c
    starts = []
    path = []
    for j in lengths:
        starts.append(x)
        next_boundary = (((9**j)*(x+5*den))//8**j-5*den)//2
        assert 8**j * (2*next_boundary+5*den) == 9**j * (x+5*den)
        assert (x+5*den) % 8**j == 0 and (2*next_boundary+5*den) % 9**j == 0
        for bit in '110'*j+'0':
            assert x % 2 == int(bit)
            minimum = min(minimum, x)
            if bit == '1':
                maximum = max(maximum, x)
            if full:
                path.append(x)
            x = (3*x+den)//2 if bit == '1' else x//2
        assert x == next_boundary
    assert x == c and minimum >= 256*den and min(starts) == minimum
    common = 72**min(lengths)
    assert all((v-c) % common == 0 for v in starts)
    assert all((v-11*den) % 72 == 0 for v in starts)
    if full:
        pos = path.index(minimum)
        path = path[pos:] + path[:pos] + [minimum]
        assert len(set(path)) == len(bits)
        stack, landings, matching = [], Counter(), Counter()
        for i, x in enumerate(path):
            while stack and stack[-1] > x:
                child = stack.pop()
                landings[i] += 1
                if (child-x) % 3 == 0:
                    assert (child-x) % common == 0
                    matching[i] += 1
            if x % 2:
                stack.append(x)
        assert sum(k == 1 for k in landings.values()) == n
        assert sum(matching.values()) == len(lengths)-1
        assert sum(max(0, k-1) for k in matching.values()) == sum(j >= 6 for j in lengths)-1
    return minimum, maximum, den


def comparisons():
    # The first word is one of the old single-ascent examples.
    for lengths in ([12]+[5]*7, [6]*7+[5], [5, 8, 5, 6, 5, 7, 5, 6]):
        rational_example(lengths, full=True)
    g, d = 31, 14
    lengths = groups(g, d)
    bits = word(lengths)
    assert sum(lengths) == 5473 and len(bits) == 17349
    marker = '00' + word([5, 5])
    assert len(marker) == 34 and len(marker)+561 <= 600
    assert 39*16 >= 600 and 39 >= 20
    assert len(word([5]*3+[6]*27)) == 561
    assert len(word([5]*4+[6]*26)) == 558
    expected = {(len(word(lengths[:30*i]))-2) % len(bits) for i in range(g)}
    actual = {i for i in range(len(bits)) if (bits + bits[:34]).startswith(marker, i)}
    assert actual == expected
    m, M, den = rational_example(lengths)
    assert m//den == 4147657 and M > 2*m
    print(f'Rational illustration: s={2*sum(lengths)}, N={len(bits)}, floor(m)={m//den}.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    constants()
    comparisons()
    print('All paired-excursion checks passed.')
