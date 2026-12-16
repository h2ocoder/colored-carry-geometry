"""CRT lower bounds in Drop-spine-crt.md. Python 3.10+, standard library."""
from fractions import Fraction as F
from math import prod

O, A, S, H = '11', '110', '1', '1000'


def log_bounds(x):
    t = F(x-1, x+1)
    lo = 2*sum(t**j/j for j in range(1, 1001, 2))
    return lo, lo+2*t**1001/(1001*(1-t*t))


def parameters(depth):
    # Verify the minimum cutoff without external computational bounds.
    for start in range(3, 4097, 2):
        x = start
        for _ in range(1000):
            x = (3*x+1)//2 if x % 2 else x//2
            if x < start:
                break
        assert x < start
    l2, h2 = log_bounds(2)
    l3, h3 = log_bounds(3)
    gl, gh = 2*l3/h2-3, 2*h3/l2-3
    assert F(1, 6) < gl < gh < F(1, 5)
    assert F(12, 3)*F(9, 5)/l2 < 11 and 5/(9*l2) < 1
    q = [0]
    for j in range(1, depth+1):
        k = int(j/gl)
        assert k == int(j/gh) and j-k*gh > F(12, 4096)
        q.append(k)
    b = [y-x-2 for x, y in zip(q, q[1:])]
    assert set(b) <= {3, 4}
    return b, gl, gh, l2


def options(b, mode):
    # The opening O and closing H of the current level are already read.
    # Read through the O and H of the next one.
    for p in range(b+1):
        if mode != 'binary' or p in (1, 2):
            yield A*p+O, H+A*(b-p)+S
        if mode == 'all' and p < b:
            yield A*p+O, H+A*(b-p-1)+S+A
    if mode == 'all':
        yield A*b+S+O, H


def affine(word):
    a, b, c = 1, 1, 0
    for bit in word:
        if bit == '1':
            b, c = 3*b, 3*c+a
        a *= 2
    return a, b, c


def level(choices, a, b):
    table = []
    slopes = set()
    for left, right in choices:
        l, f, c = affine(left)
        h, t, d = affine(right)
        slopes.add((a*l*h, b*f*t))
        # m -> m+M*j changes u by b*j and y by a*j.
        # Each lift fixes j modulo l*t by the two endpoint tests.
        il = -pow(f*b, -1, l)*t*pow(t, -1, l)
        ir = -pow(h*a, -1, t)*l*pow(l, -1, t)
        mod = l*t
        ucoef, ycoef, const = (il*f) % mod, (ir*h) % mod, (il*c-ir*d) % mod
        assert (f*(1+b*((ucoef+const) % mod))+c) % l == 0
        assert (h*(1+a*((ycoef+const) % mod))-d) % t == 0
        table.append((ucoef, ycoef, const, mod, l, f, c, h, t, d))
    (na, nb), = slopes
    return (a, b, table), na, nb


def minimum(bs, mode):
    first, a, b = level([(O, H)], 1, 1)
    tables = [first]
    for k in bs:
        row, a, b = level(list(options(k, mode)), a, b)
        tables.append(row)

    def visit(i, u, y, r, m):
        # The minimum positive lift from all extensions of this prefix.
        aa, bb, table = tables[i]
        if i == len(bs):
            lift = min((p*u+q*y+z) % den for p, q, z, den, *_ in table)
            return r+m*lift
        best = None
        for p, q, z, den, l, f, c, h, t, d in table:
            j = (p*u+q*y+z) % den
            un, yn = f*(u+bb*j)+c, h*(y+aa*j)-d
            assert un % l == yn % t == 0
            x = visit(i+1, un//l, yn//t, r+m*j, m*den)
            if best is None or x < best:
                best = x
        return best

    r = visit(0, 0, 0, 0, 1)
    assert r % 4 == 3 and r % 3 == 1
    return r, prod(len(row) for a, b, row in tables)


def period_floor(bound, gl, gh, l2, entire):
    # Adjacent enclosing fractions give a certificate valid at all q.
    # Search only for a certificate, verifying its determinant and bounds.
    a, b, c, d = 0, 1, 1, 1
    last = None
    while True:
        e, f = a+c, b+d
        # All periods with q < b+d would give n/q >= c/d.
        limit = F(11, bound) if entire else 2*f/(3*bound*l2)
        if c-d*gh > limit:
            last = (a, b, c, d)
        else:
            break
        if e < gl*f:
            a, b = e, f
        else:
            assert e > gh*f
            c, d = e, f
    if last is None:
        return 2  # q >= 1 even if no better certificate was found
    a, b, c, d = last
    assert b*c-a*d == 1 and F(a, b) < gl < gh < F(c, d)
    assert c-d*gh > (F(11, bound) if entire else 2*(b+d)/(3*bound*l2))
    return 2*(b+d)


def run(mode, depth, data):
    bs, gl, gh, l2 = data
    r, total = minimum(bs[:depth], mode)
    any_s = period_floor(r, gl, gh, l2, False)
    full_s = period_floor(r, gl, gh, l2, True)
    print(mode, depth, total, flush=True)
    for label, v in [('m', r), ('any', any_s), ('full', full_s)]:
        print(label, v.bit_length()-1, v, flush=True)
    return r, any_s, full_s


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    data = parameters(21)
    print('Simple counts', data[0], flush=True)
    for mode, depth, paths, bounds in [
        ('all', 7, 8_000_000, (96, 49, 94)),
        ('standard', 10, 6_250_000, (149, 74, 145)),
        ('binary', 21, 2_097_152, (340, 171, 335)),
    ]:
        values = run(mode, depth, data)
        assert all(v > 2**e for v, e in zip(values, bounds))
        assert paths == prod(len(list(options(k, mode))) for k in data[0][:depth])
