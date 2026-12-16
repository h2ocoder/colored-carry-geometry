"""Exact checks for Drop-middle-interval.md. Python 3.10+, standard library."""
from fractions import Fraction as F
from itertools import product
from math import prod
from drop_spine_crt import A, H, O, S, affine, options, log_bounds
from drop_spine_spacing import example

K = 5 - 4*F(8, 9)**5
K0 = 5*K/9


def slope(word):
    a, b, c = affine(word)
    return F(b, a), F(c, a)


def normalized(word):
    a, b, c = affine(word)
    return F(c, b)


def bare():
    # Allow S in any position even though the tree only uses the last two.
    values = [normalized(O+A*p+S+A*(b-p)+H)
              for b in range(5) for p in range(b+1)]
    assert max(values) == K0 == normalized(O+A*4+S+H)
    assert K0 < F(31, 20) and K < F(279, 100)
    # Paths at one level must spend either four, five, eight or ten
    # placement choices according to the order restriction and simple count.
    for b in (3, 4):
        for mode, size in [('all', 2*b+2), ('standard', b+1), ('binary', 2)]:
            assert len(list(options(b, mode))) == size
    print('All 15 bare offsets and six placement counts verified.')


def maps(b, mode='all'):
    # Move O and H to the current level, leaving the interior intact.
    for left, right in options(b, mode):
        assert left.endswith(O) and right.startswith(H)
        yield O+left[:-len(O)], right[len(H):]+H


def cut(left, right, z):
    l, f, c = affine(left)
    h, t, d = affine(right)
    a = F(f, l)
    # m must solve both congruences. Combine by a single lift.
    r2, r3 = (-c*pow(f, -1, l)) % l, (d*pow(h, -1, t)) % t
    r = r2+l*(((r3-r2)*pow(l, -1, t)) % t)
    modulus = l*t
    assert (f*r+c) % l == (h*r-d) % t == 0
    shift = a*(1-z)*modulus
    assert shift == (1-z)*3**(left.count('1')+right.count('1'))
    intercept = -a*F(d, h)-z*F(c, l)
    return r, modulus, shift, a*(1-z), intercept


def candidates(left, right, z, cap=K):
    r, modulus, shift, slope0, c = cut(left, right, z)
    lower = 5*z/9
    assert shift > cap-lower
    base = slope0*r+c
    # First lattice value strictly above the lower bound.
    j = (lower-base)//shift+1
    if j >= 0 and base+j*shift < cap:
        return [r+j*modulus]
    return []


def witness():
    w = example()
    q, n = 7468, 1269
    z = F(9**q, 2**(3*q+n))
    assert (len(w), w.count('1')) == (3*q+n, 2*q)
    assert F('3.65199') < 3**10*(1-z) < F('3.65200')
    assert K-5*z/9 < F('2.225')
    assert 5*K-5*z/9 < 3**22*(1-z)
    # Check the identity at all cuts of the first 12 levels of the example.
    m = slope(w)[1]/(1-z)
    start, end = 0, len(w)
    from drop_spine_spacing import PREFIX, counts
    for b, p in zip(counts(n, q)[:12], map(int, PREFIX)):
        left, right = O+A*p, A*(b-p)+S+H
        start += len(left)
        end -= len(right)
        l, u, r = w[:start], w[start:end], w[end:]
        assert l.endswith(left) and r.startswith(right)
        _, _, _, gain, c = cut(l, r, z)
        assert 5*z/9 < gain*m+c == z*normalized(u) < K
    print('Exact lattice identity at twelve cuts of the 23,673-bit example.')
    for bs in [[3], [3, 4]]:
        survivors = []
        for blocks in product(*(maps(b) for b in bs)):
            left = ''.join(l for l, r in blocks)
            right = ''.join(r for l, r in reversed(blocks))
            survivors.extend(candidates(left, right, z))
        assert sorted(survivors) == ([27883, 30799, 31471, 31471, 33391] if len(bs) == 1 else [])
        print(len(bs), 'levels,', prod(2*b+2 for b in bs),
              'paths, proposed minima', sorted(survivors))


def exponents():
    l2, h2 = log_bounds(2)
    l3, h3 = log_bounds(3)
    l5, h5 = log_bounds(5)
    g0, g1 = 2*l3/h2-3, 2*h3/l2-3
    # g*((6-1/g)log a + (1/g-5)log b) / log 9
    for x, y, lo, hi in [(3*h2, h2+h5, '0.17608', '0.17609'),
                         (2*h2, h5, '0.12248', '0.12249'),
                         (h2, h2, '0.05360', '0.05361')]:
        z = ((6*g1-1)*x+(1-5*g0)*y)/(2*l3)
        assert F(lo) < z < F(hi)
    print('Three counting exponent upper bounds verified.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    bare()
    witness()
    exponents()
