"""Bounded exhaustive search for Drop-pruned-lifts.md. Standard library."""
from drop_spine_crt import O, H, parameters, level, options
from math import prod
from fractions import Fraction as F


def search(bs, mode, cap):
    first, a, b = level([(O, H)], 1, 1)
    tables = [first]
    for k in bs:
        row, a, b = level(list(options(k, mode)), a, b)
        tables.append(row)
    n = len(tables)
    hits = [0]*n
    # Count a path once, even if it carries more than one m <= cap.
    def visit(i, u, y, r, modulus):
        aa, bb, table = tables[i]
        limit = (cap-r)//modulus
        for p, q, z, den, l, f, c, h, t, d in table:
            j = (p*u+q*y+z) % den
            if j > limit:
                continue
            hits[i] += 1
            if i+1 < n:
                x1, y1 = f*(u+bb*j)+c, h*(y+aa*j)-d
                assert x1 % l == y1 % t == 0
                visit(i+1, x1//l, y1//t, r+modulus*j, modulus*den)
    visit(0, 0, 0, 0, 1)
    return hits, prod(len(t) for _, _, t in tables)


K = 5-4*F(8, 9)**5


def bracket(r, gl, gh, l2, scale):
    # scale = 0 on a full line, 1/(depth growth) otherwise.
    a, b, c, d = 0, 1, 1, 1
    def works(b, c, d):
        return (c-d*gh)*r*l2 > K+F(2*(b+d), 3)*scale
    last = None
    while works(b, c, d):
        last = a, b, c, d
        e, f = a+c, b+d
        if e < gl*f:
            a, b = e, f
        else:
            assert e > gh*f
            c, d = e, f
    a, b, c, d = last
    assert b*c-a*d == 1 and F(a,b) < gl < gh < F(c,d) and works(b,c,d)
    return 2*(b+d)


CASES = [
    ('all', 9, 120, 1_595_655, 88),
    ('standard', 12, 178, 6_250_000, 8_644),
    ('binary', 24, 380, 1_950_380, 8)
]


def floors(mode, depth, power, gl, gh, l2):
    scale = (F(32, 81) if mode == 'binary' else F(4, 9))**depth
    general, line = (bracket(2**power, gl, gh, l2, x) for x in (scale, 0))
    # W < 170 v^.433, v < 8u/7. Bound the log correction as in the note.
    assert (9+F(5,4096))/8 < F(8,7)
    assert (170*5*K/9)**1000 * F(8,7)**433 < 281**1000
    w = int(2**power/scale).bit_length()-1
    inner_bound = F(281, 2**(567*w//1000))
    exponent_bound = K/2**power+inner_bound
    degree_free = bracket(K/exponent_bound, gl, gh, l2, 0)
    return max(general, degree_free), line


def check():
    bs, gl, gh, l2 = parameters(24)
    for mode, depth, power, early, late in CASES:
        hits, count = search(bs[:depth], mode, 2**power)
        print(mode, depth, power, count, hits, flush=True)
        assert hits[-3:] == [early, late, 0]
        values = floors(mode, depth, power, gl, gh, l2)
        powers = {'all': (66, 120), 'standard': (99, 176), 'binary': (225, 378)}
        assert all(v > 2**j for v, j in zip(values, powers[mode]))
        print('period floors', *values, flush=True)
        print('binary exponents', *(v.bit_length()-1 for v in values), flush=True)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
