"""Exact finite checks for the mixed residue law under sparse shell crossings.

Run with Python 3.9+ and assertions enabled. No external packages are needed.
The finite checks do not establish the limiting law.
"""
from functools import lru_cache
from math import gcd


@lru_cache(None)
def fp(i):
    """floor(i log_3 2), calculated by integer comparisons."""
    if i < 0:
        return -fp(-i) - 1
    lo, hi = 0, i + 1
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if 3**mid <= 1 << i:
            lo = mid
        else:
            hi = mid
    return lo


def horizon(b):
    h = 0
    while fp(h) < b:
        h += 1
    return h


def code(j, start, end, left=False):
    # theta = {jp} with an optional infinitesimal shift to the left.
    def f(k):
        return fp(k) - int(left and k == 0)
    return tuple(f(j-i) - f(j-i-1) for i in range(start, end))


def affine(w):
    """T_w(x) = (A*x+C) / 2^len(w)."""
    A, C = 1, 0
    for i, d in enumerate(w):
        assert d in (0, 1)
        if d:
            A, C = 3*A, 3*C + (1 << i)
    return A, C


def dyad(w):
    A, C = affine(w)
    M = 1 << len(w)
    return -C * pow(A, -1, M) % M


def tern(w, b):
    A, C = affine(w)
    M = 3**b
    assert A % M == 0
    return C * pow(1 << len(w), -1, M) % M


def decode_tern(y, b, width):
    out = []
    while len(out) < width and b:
        assert y % 3 in (1, 2)
        if y % 3 == 2:
            out.append(1)
            y = (2*y-1)//3
            b -= 1
        else:
            out.append(0)
            y = 2*y
        y %= 3**b
    out.extend([0] * (width-len(out)))
    return tuple(reversed(out))


def catalog(a, b):
    h = horizon(b)
    records = {}
    for j in range(1-h, a+1):
        w = code(j, -h, a)
        future, past = w[h:], w[:h]
        key = dyad(future), tern(past, b)
        assert key not in records
        assert decode_tern(key[1], b, h-1) == past[1:]
        records[key] = w[1:]
    # The extra breakpoint at -hp does not split any residue class.
    w = code(-h, -h, a)
    assert records[dyad(w[h:]), tern(w[:h], b)] == w[1:]
    assert len(records) == len(set(records.values())) == a+h
    return records


def check_swaps():
    count = 0
    for k in range(2, 100):
        for j in range(1, k):
            before, after = code(j, 0, k, True), code(j, 0, k)
            assert before[:j-1] == after[:j-1]
            assert before[j+1:] == after[j+1:]
            assert {before[j-1:j+1], after[j-1:j+1]} == {(0, 1), (1, 0)}
            A, C = affine(before)
            B, D = affine(after)
            assert A == B
            assert abs(C-D) == 2**(j-1) * 3**sum(before[j+1:])
            for m in range(2, 152):
                if gcd(m, 6) == 1:
                    # Inverse composition is a translation by a unit.
                    assert gcd((D-C)*pow(A, -1, m), m) == 1
                    count += 1
    return count


def check_lifts():
    count = 0
    for n in (24, 64, 128, 256):
        u, v, schedule = 5, 4, []
        for _ in range(n):
            d = int(u < 2*v)
            schedule.append(d)
            u, v = (1+2*d)*u, 2*v
        L = 3**(3*n+10)
        y = (5*L+3)//4
        x = y + (dyad(schedule)-y) % (1 << n)
        for m in (5, 7, 25, 35, 77):
            rows = []
            for r in range(m):
                states = [x + (r << n)]
                for bit in schedule:
                    z = states[-1]
                    assert z % 2 == bit
                    assert bit == int(z < 2*L)
                    states.append(((1+2*bit)*z + bit)//2)
                assert len(set(states)) == n+1
                assert all(L <= z < 3*L for z in states)
                rows.append(states)
            for a, b in ((2, 3), (5, 4), (9, 8)):
                h = horizon(b)
                lookup = catalog(a, b)
                for i in range(h, n-a+1):
                    residues = set()
                    for row in rows:
                        z = row[i]
                        key = z % (1 << a), z % (3**b)
                        assert lookup[key] == tuple(schedule[i-h+1:i+a])
                        residues.add(z % m)
                        count += 1
                    assert len(residues) == m
    return count



def schedules_and_floor(k):
    # Collect all k+1 k-bit factors as shifts of one 2k-bit trajectory.
    s, t, flips = 1, 1, []
    low, high = 1, 1
    for _ in range(k):
        s *= 2
        bit = int(s >= 3*t)
        t *= 3**bit
        flips.append(bit)
        for a, b in ((s-t, s), (3*t-s, 3*t)):
            if a*high < b*low:
                low, high = a, b
    # At j=0 the centered mechanical digit is 1, replacing flips[0]=0.
    return flips[::-1] + [1] + flips[1:], 1 + (k*high)//(3*low)


def worst_tv(w, m):
    k = len(w)//2
    half = pow(2, -1, m)
    trans = [[(s*half) % m for s in range(m)],
             [((3*s+1)*half) % m for s in range(m)]]
    worst = 0
    table = [abs(m*c-k) for c in range(k+1)]
    for seed in range(m):
        r = seed
        stream = []
        for bit in w:
            stream.append(r)
            r = trans[bit][r]
        hist = [0]*m
        for x in stream[:k]:
            hist[x] += 1
        score = sum(table[c] for c in hist)
        worst = max(worst, score)
        for x, y in zip(stream, stream[k:]):
            score += table[hist[x]-1]-table[hist[x]]
            hist[x] -= 1
            score += table[hist[y]+1]-table[hist[y]]
            hist[y] += 1
            worst = max(worst, score)
        assert score == sum(table[c] for c in hist)
    from fractions import Fraction
    return Fraction(worst, 2*m*k)


def certificates():
    for k in (64, 256, 1024, 4096, 16384):
        w, H = schedules_and_floor(k)
        if k <= 256:
            assert tuple(w) == code(k, 0, 2*k)
            assert len({tuple(w[i:i+k]) for i in range(k+1)}) == k+1
        print(k, H, *(str(worst_tv(w, m)) for m in (5, 7, 25, 35)))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    atoms = sum(len(catalog(a, b)) for a in range(17) for b in range(1, 17))
    print("Residue atoms:", atoms)
    print("Adjacent-swap/modulus checks:", check_swaps())
    print("Lifted-state checks:", check_lifts())
    certificates()

