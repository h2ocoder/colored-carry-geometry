"""Integer and rational checks for research/Cycle-width-structure.md.

Python 3.10+, run with assertions enabled. Phases are represented by
2**phase, so that both the rotation and the partition use rationals.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product

B = F(3, 2)
S = 1 << 72


def ceildiv(a, b):
    return -((-a)//b)


def band(r):
    """Return K and r/2**K."""
    k = r.numerator.bit_length()-r.denominator.bit_length()
    if r < 1 << k:
        k -= 1
    return k, F(r, 1 << k)


def ln_unit(r):
    """Bound S ln r for 1 <= r <= 2 via outward rounded series."""
    assert 1 <= r <= 2
    a, b = r.numerator-r.denominator, r.numerator+r.denominator
    left, right = S*a//b, ceildiv(S*a, b)
    x, y = left, right
    lo = hi = 0
    for j in range(1, 49, 2):
        lo += (2*x)//j
        hi += ceildiv(2*y, j)
        x = x*left*left//(S*S)
        y = ceildiv(y*right*right, S*S)
    assert 9*S < 4*3**49  # the tail in scaled units is less than 1
    return lo, hi+1


LN2 = ln_unit(2)


def log2_bounds(r):
    assert r >= 1
    k, t = band(r)
    if t == 1:
        return k*S, k*S
    lo, hi = ln_unit(t)
    return k*S+lo*S//LN2[1], k*S+ceildiv(hi*S, LN2[0])


def rotate(x):
    x *= B
    return x if x < 2 else x/2


def cells(r, n):
    """All sites j=0,...,n, with wrapped phases compared to 0, beta, eps."""
    cuts = {F(1), F(2)}
    for x in (F(1), B, band(r)[1]):
        for _ in range(n+1):
            cuts.add(x)
            x /= B
            if x < 1:
                x *= 2
    xs = sorted(cuts)
    return zip(xs, xs[1:])


def phases(r, x, n):
    """Letters (carry, cap) starting at x."""
    k, t = band(r)
    for _ in range(n):
        yield int(x < B), k-1+int(x < t)
        x = rotate(x)


def paths(symbols, k, start):
    """Direct count of label paths for a given initial label."""
    v = [0]*(k+1)
    v[start] = 1
    for c, h in symbols:
        for i in range(k-1, -1, -1):
            v[i] += v[i+1]
        v = [v[max(0, i-c)] if i <= h else 0 for i in range(k+1)]
    return sum(v)


def rate(r, n):
    """Bounds from the n-step integral, valid even without resets."""
    k = band(r)[0]
    lower = upper = 0
    for x, y in cells(r, n):
        symbols = list(phases(r, rotate(x), n))
        a, b = paths(symbols, k, 0), paths(symbols, k, k)
        lo, hi = log2_bounds(y/x)
        lower += lo*log2_bounds(a)[0]
        upper += hi*log2_bounds(b)[1]
    return lower//(S*n), ceildiv(upper, S*n)


@lru_cache(None)
def local_words(length, times, caps):
    """Choose all admissible positions of odd decisions in one block."""
    out = []
    for slots in combinations(range(length), len(times)):
        if all(0 <= t-j <= h for t, j, h in zip(times, slots, caps)):
            affine, word = 0, ''
            for j in range(length):
                word += str(int(j in slots))
                if j in slots:
                    affine = 3*affine+(1 << j)
            out.append((word, affine % (3**len(times))))
    residues = [x for _, x in out]
    if len(set(residues)) != len(out):
        assert {w for w, _ in out} >= {'001', '100'}
    else:
        ds = [(a-b) % (3**len(times)) for a in residues for b in residues
              if a != b]
        assert len(ds) == len(set(ds))
    return out


def count_by_cuts(symbols, k):
    """Transfer using the number of inputs already moved before each cut."""
    assert symbols[0][0] == 1
    n = len(symbols)
    q = [-1]
    for c, _ in symbols:
        q.append(q[-1]+1+c)
    del q[0]
    q.append(q[-1]+2)
    boundaries = [i for i, (c, _) in enumerate(symbols) if c]+[n]
    row = [1]+[0]*(k-1)
    for i, j in zip(boundaries, boundaries[1:]):
        new = [0]*k
        for a, b in product(range(k), repeat=2):
            if not row[a] or not i+a <= j+b <= n:
                continue
            times = tuple(q[t]-q[i]+1 for t in range(i+a, j+b))
            caps = tuple(symbols[t][1] for t in range(i+a, j+b))
            new[b] += row[a]*len(local_words(q[j]-q[i], times, caps))
        row = new
    return row[0]


def resets(r, n=64):
    """Exact masses, as powers of two, for all first return words."""
    k, eps = band(r)
    assert k == 2 and eps < B
    masses = {}
    for x, y in cells(r, n):
        if not eps <= x < B:
            continue
        syms = list(phases(r, x, n+1))
        length = syms.index((1, 1), 1)  # raises if a longer return is needed
        seq = tuple(syms[:length])
        masses[seq] = masses.get(seq, F(1))*y/x
    total = F(1)
    rows = []
    for seq, mass in masses.items():
        total *= mass**len(seq)
        forward = paths(seq, 2, 0)
        assert forward == count_by_cuts(seq, 2)
        word = ''.join({(1, 1): 'D', (1, 2): 'A', (0, 1): 'B'}[s] for s in seq)
        rows.append((word, forward, mass))
    assert total == 2
    return sorted(rows, key=lambda t: len(t[0]))


def reset_rate(rows):
    lo = hi = 0
    for _, count, mass in rows:
        a, b = log2_bounds(count)
        x, y = log2_bounds(mass)
        lo += a*x
        hi += b*y
    return lo//S, ceildiv(hi, S)


def interval(bounds):
    d = 10**8
    a, b = bounds
    def fmt(x):
        return f"{x//d}.{x%d:08d}"
    return f"[{fmt(a*d//S)}, {fmt(ceildiv(b*d, S))}]"


def check():
    # Exhaust every letter pattern at these widths for ten odd visits.
    for r in (2, F(5, 2), 3, 4, F(22, 5), 5, F(11, 2), 6, 7, 8, 13, 16, 64):
        k = band(r)[0]
        for x, _ in cells(r, 10):
            if x < B:
                seq = list(phases(r, x, 10))
                assert count_by_cuts(seq, k) == paths(seq, k, 0)
    # Check the closed formula including each transition between regimes.
    for r in (4, F(41, 10), F(17, 4), F(22, 5), F(9, 2), F(24, 5), 5,
              F(81, 16), F(53, 10), F(16, 3), F(11, 2), F(59, 10)):
        rows = resets(r)
        if r <= F(16, 3):
            g = F(9, 8)
            t = F(r, 4)
            p = 0
            while t >= g:
                t /= g
                p += 1
            counts = [2, 8, 30, 112]
            expected = [('DB', 3, F(16, 3*r)),
                        ('D'+'AB'*p, counts[p], g/t),
                        ('D'+'AB'*(p+1), counts[p+1], t)]
            assert set(rows) == {v for v in expected if v[2] != 1}
        a, b = reset_rate(rows)
        c, d = rate(r, 24)
        assert c <= a <= b <= d
        print(str(r), interval((a, b)), [(len(w), k) for w, k, _ in rows])
    for r in (6, 8, 16):
        print(str(r), interval(rate(r, 192)))


if __name__ == '__main__':
    check()
