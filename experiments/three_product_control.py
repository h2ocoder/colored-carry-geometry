"""Check the finite arithmetic in research/Three-product-control.md.

Run with Python 3.9 or newer, assertions enabled:
    python3 experiments/three_product_control.py
No floating-point comparisons enter the seed or slope tests.
"""
from math import comb


def margin(x, n):
    """Return the exponent of 3, or fail at any negative prefix."""
    s = 0
    for j in range(1, n+1):
        if x & 1:
            x = 3*x+1
            s += 1
        x //= 2
        if 3**s < 1 << j:
            return None
    return s


def depth(x):
    return ((x+1) & -(x+1)).bit_length()-1


def triple(d, e, s, i, x, y):
    """Sufficient margins in decreasing order exceed 1, 2-log2(3), 0."""
    r = s-e
    assert d == depth(x) and e == depth(y) and r >= 1
    assert i >= max(d+1, s+1)
    values = [(x, i), (y, i-r), (x*y**(1 << r), i)]
    scores = sorted((3**margin(v, n) << (i-n) for v, n in values))
    assert scores[0] > 1 << i
    assert 3*scores[1] > 4 << i
    assert scores[2] > 2 << i


def paired(e, s, i, y):
    """With d>=i we can use x=-1 for the two controlled prefixes."""
    r = s-e
    assert e == depth(y) and i >= s+1 and r >= 1
    a = margin(y, i-r)
    b = margin(-y**(1 << r), i)
    z = (a+b) % 2
    scores = [3**a << r, 3**b]
    assert min(scores) > 2 << i and max(scores) > 2 << (i+z)


def impossible(e, s, i, x):
    """x fixed mod 2^i, all y of depth e mod 2^(i-r)."""
    r = s-e
    for y in range(2**e-1, 1 << (i-r), 1 << (e+1)):
        assert margin(y, i-r) is None or margin(x*y**(1 << r), i) is None


def check_seeds():
    # d<s, the only row needing a separate check.
    for d, x in enumerate((123, 71, 79), 2):
        triple(d, 2, 5, 7, x, 11)
    # d>s. Each list starts at d=s+1. A zero means no triple.
    # The final entry, if present, is the seed for all larger d.
    table = [
        (2, 3, [0, 27, 27, 27, 91, 347], 91),
        (2, 4, [11, 27], None),
        (2, 5, [11, 27], 27),
        (2, 6, [11, 27, 27, 123, 251, 507], 251),
        (2, 7, [11, 27], 27),
        (2, 8, [11, 27], 27),
        (3, 4, [7, 39, 71], None),
        (3, 5, [7], 7),
        (3, 6, [7], 7),
        (4, 5, [15, 47], 111),
    ]
    for e, s, seeds, last in table:
        for d, y in enumerate(seeds, s+1):
            x = 2**d-1
            if y:
                triple(d, e, s, d+1, x, y)
            else:
                assert (d, e, s) == (4, 2, 3)
                impossible(e, s, d+1, x)
        i = s+1+len(seeds)
        if last is None:
            assert (e, s, i) in [(2, 4, 7), (3, 4, 8)]
            impossible(e, s, i, -1)
        else:
            paired(e, s, i, last)


def words(counts):
    """Number of words with the indicated symbol counts."""
    m, slots = 1, sum(counts)
    for k in counts:
        m *= comb(slots, k)
        slots -= k
    return m


def check_counts():
    assert 3**37860 > 1 << 60000
    blocks = [
        ((22140, 37860), 56940),
        ((3210, 18930, 18930, 18930), 108000),
        ((26790, 11070, 11070, 11070), 108000),
        ((11430,)*4+(3570,)*4, 167400),
        ((18120,)+(6580,)*6+(2400,), 167400),
    ]
    for counts, floor in blocks:
        assert sum(counts) == 60000
        assert words(counts) > 1 << floor
    assert 3210+18930 == 2*11070 == 22140
    assert 11430+3*3570 == 3*6580+2400 == 22140


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    check_seeds()
    check_counts()
    print('Checked all seed rows, finite obstructions, and five block counts.')
