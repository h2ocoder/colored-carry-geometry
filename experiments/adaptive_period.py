"""Exact adaptive bound in Adaptive-period.md. Needs signed_pade.py alongside."""
from bisect import bisect_left
from fractions import Fraction as Q
from math import ceil, gcd

from signed_pade import log_bounds


L = 2**71
K = 440
R = 2**60
H = 20
F = (1, 2, 3, 4, 5, 6, 8, 9, 10, 12, 16, 24, 32, 48, 64, 96, 128)
powers = [3**j for j in range(K+2)]


def prefixes():
    # W[t][a] is the last integer upper endpoint that fails the prefix test.
    W = [[(L*R << t)//(powers[a]*(R+1)) for a in range(H+1)]
         for t in range(H+1)]
    missing = L << H
    groups = {}
    for x in range(1, 1 << H, 2):
        y, a, v = x, 0, 0
        for t in range(1, H+1):
            if y & 1:
                a += 1
                y = (3*y+1)//2
            else:
                y //= 2
            v = max(v, W[t][a])
        assert 0 <= y < powers[a] and v < missing
        row = groups.setdefault((a, y), [missing]*3)
        row[x % 3] = min(v, row[x % 3])
    levels = sorted(set(sum(W, [])))
    once = [[0]*(H+1) for _ in levels]
    twice = [[0]*(H+1) for _ in levels]
    for (a, y), row in groups.items():
        v, w, _ = sorted(row)
        once[bisect_left(levels, v)][a] += 1
        if w < missing:
            twice[bisect_left(levels, w)][a] += 1
    for i in range(1, len(levels)):
        once[i] = [x+y for x, y in zip(once[i], once[i-1])]
        twice[i] = [x+y for x, y in zip(twice[i], twice[i-1])]
    return levels, once, twice


def grid():
    points = {L}
    for m in range(72, K+1):
        c = 128 if m <= 96 else 64 if m <= 144 else 16 if m <= 210 else 8 if m <= 270 else 2
        points.update(i << (m-c.bit_length()) for i in range(c+1, 2*c+1))
    points.update(f*powers[j] for j in range(1, K) for f in F
                  if L < f*powers[j] <= 1 << 200)
    return sorted(points)


def extend(table, upper, m):
    levels, once, twice = table
    i = bisect_left(levels, upper)-1
    assert i >= 0
    aa, bb = once[i], twice[i]
    rows = {j: [] for j in range(m*63//100-5, m*63//100)}
    assert min(rows) > H
    low = 0
    for d in range(H+1, m+1):
        while powers[low]*upper*(R+1) <= L*R << d:
            low += 1
        aa = [aa[0]] + [x+y for x, y in zip(aa, aa[1:])] + [aa[-1]]
        bb = [bb[0]] + [x+y for x, y in zip(bb, bb[1:])] + [bb[-1]]
        aa[:low] = [0]*low
        bb[:low] = [0]*low
        for j, row in rows.items():
            if d >= j and aa[j]:
                row.append((d, aa[j], bb[j]))
    return rows


def solve():
    assert R*(3*L+1)**K < (R+1)*(3*L)**K
    P, U = grid(), [0]
    table = prefixes()
    assert P[0] == L and P[-1] == 1 << K
    for index, x in enumerate(P[1:], 1):
        m = (x-1).bit_length()
        if m < 110:
            rows = extend(table, x, m)
        elif m != (P[index-1]-1).bit_length():
            rows = extend(table, 1 << m, m)
        best = x
        for j, row in rows.items():
            counts = [(((x-1) >> d)+1, a, b) for d, a, b in row]
            for f in F:
                i = bisect_left(P, f*powers[j])
                if i >= index:
                    break
                total = U[i]
                for u, a, b in counts:
                    if u <= f:
                        break
                    r = (u-f+1)//2
                    total += a*(r-r//3) + b*(r//3)
                best = min(best, total)
        assert best < x
        U.append(best)
    total = sum(u*Q(y-x, x*y) for u, x, y in zip(U[1:], P, P[1:]))
    rho = Q(967, 1000)
    assert 2*rho**20 > 1
    total += Q(U[-1], 2**K) + 4*rho**(K+1)/(1-rho)
    print('Grid intervals:', len(P)-1)
    print('Collective log gap below', ceil(total*10**9/3), '/ 10^9')
    cap = Q('.05191')
    assert total/3 < cap
    a, q = 753110839881, 1193652440098
    assert gcd(a, q) == 1 and 10**12 < q
    l2, h2 = log_bounds(2)
    l3, h3 = log_bounds(3)
    assert Q(a, q)-Q(1, q*q) < l2/h3 < h2/l3 < Q(a, q)+Q(1, q*q)
    count = 336000
    assert Q((count-3)*(count-2), 2*q)*l3 > cap
    print('Fewer than', count, 'distinct periods in any trillion consecutive lengths')
    for d in range(1, 20):
        b = min(max(d*l2-j*h3, j*l3-d*h2) for j in range(d+1))
        assert b > cap/(1 if d < 19 else 4)
    print('No period differences 1 through 18 and at most three pairs at difference 19')


def checks():
    # Independently check the exact threshold and merged capacities on
    # unrestricted finite inputs. Distinct images replace cyclic injectivity.
    cases = 0
    for X in (91, 512, 719, 1000, 1371):
        for h in (1, 3, 5):
            data = []
            for x in range(1, X, 2):
                if x % 3 == 0:
                    continue
                y, b, a = x, 0, 0
                for d in range((X-1).bit_length()+1):
                    if d == h:
                        z, a, word = y, b, ()
                    if d >= h and y & 1 and b > h:
                        key = (a, z % powers[a], word)
                        data.append((x, y, z, d, b, key))
                    if d >= h:
                        word += (y & 1,)
                    b += y & 1
                    y = (3*y+1)//2 if y & 1 else y//2
            for f in F[:7]:
                groups = {}
                for x, y, z, d, j, key in data:
                    assert (x >= f << d) == (y >= f*powers[j])
                    if x >= f << d:
                        addresses, images = groups.setdefault((d, key), (set(), set()))
                        addresses.add((x % (1 << h)) % 3)
                        images.add(z)
                for (d, key), (addresses, images) in groups.items():
                    r = ((((X-1) >> d)+1)-f+1)//2
                    assert len(images) <= (r if len(addresses) >= 2 else r-r//3)
                    cases += 1
    print('Small threshold and image-capacity groups checked:', cases)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    checks()
    solve()
