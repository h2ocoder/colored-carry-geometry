"""Exact checks for research/Drop-incompatibility.md. Python 3.10+, no packages."""
from fractions import Fraction as F
from itertools import combinations
from math import gcd
from drop_landing_tree import log_interval, rational_cycle


L2, U2 = log_interval(2)
L3, U3 = log_interval(3)
ALO, AHI = L3/U2, U3/L2
S0, N0 = 209585477303, 332185122221
D, SCALE = 256, 10**24


def ceil(a, b):
    return -(-a//b)


def fraction_up(f):
    return ceil(f.numerator*SCALE, f.denominator)


def phase_bounds():
    out = []
    for q in [1, 3, 5, 41, 306, 15601, 190537]:
        p = int(q*ALO)+1
        assert p > q*(AHI+F(1, 2**72))
        out.append((q, fraction_up(p-q*ALO)))
    return out


def profile(s, b):
    """Upper bound the normalized reciprocal sum assuming B/s <= b."""
    size = D*6+1
    # Downward rounding of log shifts, verified without logs.
    h, a, e = 299, 149, 352
    for k, r in [(h, F(9, 4)), (a, F(3, 2)), (e, F(13, 5))]:
        assert 2**k <= r**D
    # A cutoff at log height i/D. Initial list starts and deleted edges.
    init = [fraction_up(F(1, s)+b*(4+2*(i//D))) for i in range(size)]
    f, counts = init, init.copy()
    qs = phase_bounds()
    for j in range(6):
        integral = 0
        nf = []
        for i, u in enumerate(f):
            if i:
                integral += u
            bound = u+min(ceil(q*integral, D)+eps for q, eps in qs)
            nf.append(min(bound, SCALE))
        f = nf
        for offset in (0, a, e):
            shift = j*h+offset
            for i in range(shift, size):
                counts[i] += f[i-shift]
    assert 6*h > size-1
    # Replace mass in each bin by the mass at its lower edge.
    # r/SCALE is an upper bound for 2^(-1/D).
    r = 997296056085470200000000
    assert 2*r**D >= SCALE**D
    total, last, power = 0, 0, SCALE
    for c in counts[1:]:
        now = min(SCALE, c)
        assert last <= now
        total += (now-last)*power
        power = ceil(power*r, SCALE)
        last = now
    return F(total+(SCALE-last)*power, SCALE**2)


def numerical():
    thresholds = [1, 5, 8, 10, 16, 20, 25, 32]
    cdf = [0, 5, 3200, 3500, 55000, 110000, 160000, 400000, 1000000]
    cutoff = sum(F(cdf[i+1]-cdf[i], 10**6*r) for i, r in enumerate(thresholds))
    assert cutoff == F('0.040119')
    a, b, c, d = 1193652440098, 753110839881, 217976794617, 137528045312
    assert b*c-a*d == 1 and b+d == 890638885193
    assert F(a, b) < ALO < AHI+cutoff/(3*2**71*L2) < F(c, d)
    assert F("0.04628") < 3*2**71*(F(c,d)*L2-U3)
    assert 3*2**73*(F(c,d)*U2-L3) < F("0.72136")
    assert 2*F("0.04628") > F("0.086") and 4*F("0.04628") > F("0.169")
    assert 4*F("0.21662") > F("0.72136")
    assert 3*2**71*(F(114208327604,72057431991)*L2-U3) > F("0.54174")
    print("First possible odd count under avoidance is at least", b+d)
    assert F(3*2**71)*(N0*L2-S0*U3)/S0 > F('0.21662')
    for s, b, upper in [(S0, F(1, 100000), '0.212'),
                        (72057431991, F(1, 1000000), '0.169'),
                        (72057431991, F(1, 10**8), '0.120'),
                        (72057431991, F(1, 10**10), '0.086'),
                        (72057431991, F(0), '0.068')]:
        w = profile(s, b)
        print(f's >= {s}, B/s <= {b}, bound {float(w):.8f}')
        assert w < F(upper)
    assert S0//100000+1 == 2095855


def test_tree(path, den):
    # Cut at the minimum, keep both copies. Locate odd visits and valleys.
    from collections import defaultdict
    odd = [i for i, x in enumerate(path) if x % 2]
    assert odd[0] == 0 and path[-1] == path[0]
    s = len(odd)-1
    x = [path[i] for i in odd]
    e = [j-i for i, j in zip(odd, odd[1:])]
    hits = defaultdict(list)
    for i in range(1, s):
        j = next(k for k in range(odd[i]+1, len(path)) if path[k] < x[i])
        hits[j].append(i)
    valleys = [i+1 for i, a in enumerate(e) if a > 1]
    shared = {i for i in valleys if len(hits[odd[i]]) > 1}
    good, bad = {}, set()
    for i in valleys:
        if i in shared or hits[odd[i]][0] in shared:
            bad.add(i)
            continue
        a = max([0]+[k for k in range(i) if x[k] < x[i]])
        assert hits[odd[i]] == [a+1] and a not in good and e[a] == 1
        good[a] = i
        if i == a+2:
            assert e[a+1] == 2
        else:
            assert e[a+1] == 1 and e[i-1] >= 3
            assert all(z > 2*x[i] for z in x[a+2:i])
            assert 5*x[i-1] > 13*x[a]
    assert len(bad) <= 2*len(shared)
    clean, dirty = {}, {}
    for a, c in good.items():
        assert all(not (a < b < c < d) for b, d in good.items())
        if any(a < j < c for j in bad):
            dirty[a] = c
            assert any(a < j < c for j in bad)
        else:
            clean[a] = c
            assert all(4*v >= 9*x[a] for v in x[a+2:c])
    for b in bad:
        stack = sorted((a, c) for a, c in dirty.items() if a < b < c)
        for (a, c), (d, f) in zip(stack, stack[1:]):
            assert x[f] > 2*x[c] and a < d < f < c
    def parse(a, c, depth):
        while a < c:
            if a in clean:
                j = clean[a]
                assert j <= c and x[a] <= x[j]
                assert 4**depth*x[a] >= 9**depth*x[0]
                if j > a+2:
                    parse(a+2, j-1, depth+1)
                a = j
            else:
                if e[a] > 1:
                    assert depth == 0 and (a+1 in bad or a+1 in dirty.values())
                else:
                    assert 4**depth*x[a] >= 9**depth*x[0]
                a += 1
    parse(0, s, 0)
    return len(shared), len(dirty)


def forest_checks():
    total = mixed = 0
    for s in range(3, 14):
        n = (3**s).bit_length()
        for ones in combinations(range(1, n), s-1):
            bits = ['0']*n
            bits[0] = '1'
            for i in ones:
                bits[i] = '1'
            r = rational_cycle(''.join(bits))
            if not r or r[0][0] != r[0][-1]:
                continue
            # Each rotated word may give the same least-period cycle.
            _, d = test_tree(*r)
            total += 1
            mixed += d > 0
    print('Forest checks on rotated rational words', total, 'with mixed intervals', mixed)
    assert mixed > 0


def family_checks():
    # The elementary period bound applies to rationals by the same product proof.
    assert 400**20 < 2**200 and 401**40 < 2*400**40
    assert F(32, 9)-F(9, 4) < 2
    assert F(32, 33)*627-1-F(634, 3) > F(62, 100)*634
    assert F(32, 33)-F(1, 3) > F(62, 100)
    assert 6487**50 < 2**634
    assert 5/F(97, 8) > F(41, 100)
    defects = [2**(3*r+4)-3**(2*r+2) for r in range(5)]
    assert defects == [7, 47, 295, 1631, 6487]
    assert (7-4*AHI)/(12*AHI-19) > 33
    assert (7-4*ALO)/(12*ALO-19) < 34
    d, k, w, copies = 2, 3, '110', 0
    for j in range(4):
        lo = (7-4*AHI)/(d*AHI-k)
        hi = (7-4*ALO)/(d*ALO-k)
        assert int(lo) == int(hi)
        t = int(lo)+1
        r = t-1
        s, n = 4+r*d, 7+r*k
        if j > 0:
            assert r >= 33 and s >= 400 and n >= s
            assert 97*r*copies >= 8*s
            assert (r-1)*k > s//2
            print('Root level', j, 'odd count', s, 'shortened count', n,
                  'marked copies', r*copies)
        if j == 1:
            root = '11'+w*r+'11000'
            assert len(root) == n and root.count('1') == s
            rc = rational_cycle(root)
            assert rc
            path, den = rc
            assert len(path) == len(root)+1
            h = den//gcd(path[0], den)
            assert h*path[0] > 2**((r-1)*k-1)*den
            assert h.bit_length() == 628 and h**50 > 2**(31*n)
            assert test_tree(path, den)[0] == 0
            for i in range(r):
                y = 2+(i+1)*k-1
                for index, defect in enumerate(defects):
                    z = y-4-3*index
                    assert path[z] % 2 == 1 and path[y] < path[z]
                    assert min(path[z+1:y]) > path[z]
                    gap_den = den//gcd(path[z]-path[y], den)
                    assert gap_den == h//gcd(h, defect)
                    assert gap_den**5 > 2**(3*n)
                    if index:
                        assert den//gcd(path[z+3]-path[z], den) == h
            print('First denominator bits', h.bit_length())
        if j == 0:
            w = '11'+w*t+'11000'
        copies = (1 if j == 0 else t*copies)
        d, k = 4+t*d, 7+t*k


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    numerical()
    family_checks()
    forest_checks()
