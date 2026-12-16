"""Integer checker for research/Cycle-arc-extension.md. Python 3.10+."""
from collections import Counter
from fractions import Fraction
from functools import cache
from itertools import accumulate, product
from math import isqrt

from cycle_phase_pair import preliminary
from cycle_phase_refine import min_bound, occupancy, TRIM
from cycle_product_band import P, Q, continued_fraction


def ceil_div(x, y):
    return -(-x // y)


def symbols(k):
    # Nominal odd positions q minus their permitted integer heights z.
    if k in (1, 2):
        slots = [(i, i+1) for i in range(k)]
    else:
        slots = [(0, 1)]
        for j in range((k-1)//2):
            a = 2+3*j
            slots.extend([(a-1, a, a+1), (a+1, a+2)])
    for positions in product(*slots):
        if all(x < y for x, y in zip(positions, positions[1:])):
            v = 0
            for x in positions:
                v = 3*v+(1 << x)
            yield v


L = {1: 2, 2: 3, 3: 5, 5: 8}
C = {k: tuple(symbols(k)) for k in L}
assert [len(C[k]) for k in L] == [2, 3, 8, 30]


def intervals(n, cut):
    assert 1 < n < 20000
    cuts = sorted([(-i*Q) % P for i in range(n+1)]+[P])
    arcs = []
    for x, y in zip(cuts, cuts[1:]):
        lo, hi = x+TRIM, y-TRIM
        lo += max(0, cut-min(lo, (lo+n*Q) % P))
        if (hi-lo)*50000 > P:
            arcs.append((hi-lo, hi))
    return sorted(arcs, key=lambda pair: (-pair[0], pair[1]))


def pattern(lo, n, cut):
    assert lo >= cut and (lo+n*Q) % P >= cut
    pat = []
    for i in range(-n, 0):
        k = (lo-i*Q)//P - (lo-(i+1)*Q)//P
        assert k in (1, 2)
        if (lo-i*Q) % P < cut:
            assert pat and pat[-1] in (1, 3) and k == 2
            k += pat.pop()
        pat.append(k)
    assert sum(pat) == (lo+n*Q)//P
    assert sum(L[k]-k for k in pat) == n
    return tuple(pat)


def differences(pat, radix):
    # Numerators of one subword, then pair differences.
    values, scale = [0], 1
    for k in pat:
        values = [3**k*v+scale*x for v in values for x in C[k]]
        scale <<= L[k]
    if radix == 0:
        return Counter(x-y for x in values for y in values)
    modulus = scale if radix == 2 else 3**sum(pat)
    return Counter((x-y) % modulus for x in values for y in values)


@cache
def energy(pat, radix):
    return sum(v*v for v in differences(pat, radix).values())


@cache
def signed_counts(k):
    # All fourfold integer differences for one unit, grouped by residue.
    out = [[] for _ in range(3**k)]
    pairs = differences((k,), 0)
    counts = Counter()
    for x, i in pairs.items():
        for y, j in pairs.items():
            counts[x-y] += i*j
    for t, count in counts.items():
        out[t % (3**k)].append((t, count))
    return out


@cache
def carry_count(pat, r, modular):
    # Count quadruples with signed difference 2^L r, exactly or modulo 3^O.
    if not pat:
        return int(modular or r == 0)
    k = pat[-1]
    z = r << L[k]
    row = signed_counts(k)[z % (3**k)]
    return sum(count*carry_count(pat[:-1], (z-t)//(3**k), modular)
               for t, count in row)


def long_bound(pat, modular):
    # Cut near 96 odd inputs, preferring to begin the next subword
    # at an unmerged two-odd block.
    i, value = 0, 1
    while i < len(pat):
        j, odd = i, 0
        while j < len(pat) and odd+pat[j] <= 96:
            odd += pat[j]
            j += 1
        if j < len(pat):
            b = j
            while b > i and pat[b] != 2 and j-b < 5:
                b -= 1
            if b > i and pat[b] == 2:
                j = b
        assert i < j and sum(pat[i:j]) <= 96
        value *= carry_count(pat[i:j], 0, modular or i > 0)
        i = j
    return value


def bound(pat, limit, modular=False):
    if limit == 96:
        return long_bound(pat, modular)
    # Smallest product of energies over subdivisions of <= limit odd inputs.
    values = [1]
    for j in range(1, len(pat)+1):
        choices = []
        for i in range(j-1, -1, -1):
            if sum(pat[i:j]) > limit:
                break
            choices.append(values[i]*energy(pat[i:j], 3 if i or modular else 0))
        values.append(min(choices))
    return values[-1]


def spacing(A, B, H, D):
    # Consecutive convergent denominators and absolute remainders.
    prev, q, a, b = 0, 1, B, A
    best = 2*D+1
    while True:
        if q.bit_length()+30 >= min(D.bit_length(), H.bit_length()):
            runs = ceil_div(2*D+1, q)
            best = min(best, runs*(1+ceil_div(2*B, H*a)))
        if q > 2*D or not b:
            return best
        k, rem = divmod(a, b)
        prev, q, a, b = q, prev+k*q, b, rem


@cache
def profile(pat, radix):
    # Signed fourfold counts, separated by residue.
    modulus = 3**sum(pat) if radix == 3 else 1 << sum(L[k] for k in pat)
    counts = [0]*modulus
    pairs = differences(pat, radix)
    for x, i in pairs.items():
        for y, j in pairs.items():
            counts[(x-y) % modulus] += i*j
    assert counts[0] == energy(pat, radix)
    return counts


def refined(pat, A, B, H, D, base, coarse):
    # Find p/q satisfying D |Aq-Bp| <= B.
    a, b = B, A
    p0, p, q0, q = 1, 0, 0, 1
    while q < D and b:
        k, rem = divmod(a, b)
        a, b = b, rem
        p0, p, q0, q = p, p0+k*p, q, q0+k*q
    if q > 2*D and q0:
        q, p = q0, p0
    assert D*abs(A*q-B*p) <= B
    W = max(12, 30*q//H+3)
    if W > 10000 or D//q > 2000:
        return coarse
    inv = pow(p, -1, q)
    runs = ceil_div(2*D+1, q)
    total = ceil_div(runs*q*q*base, 2*H*H*(W-1))

    # Short outside subwords constrain each signed difference d.
    i, j = 0, len(pat)
    while i < j and sum(pat[:i+1]) <= 7:
        i += 1
    while i < j and sum(pat[j-1:]) <= 7:
        j -= 1
    left = profile(pat[:i], 2)
    right = profile(pat[j:], 3)
    middle = bound(pat[i:j], 11)
    u = pow(3, -sum(pat[i:]), len(left))
    v = pow(2, -sum(L[k] for k in pat[:j]), len(right))

    for t in range(-W, W+1):
        for d in range(t*inv % q, D+1, q):
            count = min(base, left[d*u % len(left)]*right[d*v % len(right)]*middle)
            r = d*A % B
            r = min(r, B-r)
            if r:
                x = H*r % B
                x = min(x, B-x)
                num = min(B*B, 10*x*x)
                den = (9 if r*8 <= B else 4)*(H*r)**2
                count = min(count, ceil_div(count*num, den))
            total += count*(2 if d else 1)
    return min(total, coarse)


def moment(pat, i, j, lengths, odds, H, refine, limit):
    B = 3**odds[j]
    chunk = pat[i:j]
    if i == 0:
        r = H % B
        return ceil_div(bound(chunk, limit, True)*(H*H+r*(B-r)), H*H)
    A = pow(2, lengths[i]-lengths[-1], B)
    spread = 0
    for z in range(i, j):
        k = pat[z]
        spread = 3**k*spread+((max(C[k])-min(C[k])) << (lengths[z]-lengths[i]))
    D = 2*spread
    base = bound(chunk, limit)
    coarse = base*spacing(A, B, H, D)
    if refine:
        return refined(chunk, A, B, H, D, base, coarse)
    return coarse


def period_bound(m, n, width, hi, cut, radius, long_words=False):
    limit = 96 if long_words else (11 if radius >= 0 else 8)
    pat = pattern(hi-width, n, cut)
    c = occupancy(n+1, ceil_div(10000*width, P))
    coef = 2*(50000*width-P)-c*Q
    assert coef > 0
    lengths = list(accumulate((L[k] for k in pat), initial=0))
    odds = list(accumulate(pat, initial=0))
    B = 3**odds[-1]
    X = 812*m*(2*P+hi)*width//(2000*P*P)
    H = 3*B//(5*X)
    assert H >= 1 and 0 < X < B and 5*H*X <= 3*B

    # Three cuts close to the length quartiles, chosen by dynamic programming.
    prev = {0: 1}
    for t in range(1, 5):
        if t < 4:
            j = min(range(len(lengths)), key=lambda i: abs(4*lengths[i]-t*lengths[-1]))
            step = max(radius, 0)
            ends = range(j-step, j+step+1)
            assert min(ends) > 0 and max(ends) < len(pat)
        else:
            ends = [len(pat)]
        prev = {j: min(v*moment(pat, i, j, lengths, odds, H, radius >= 0, limit)
                       for i, v in prev.items() if i < j) for j in ends}
    return isqrt(isqrt(prev[len(pat)]*(400*100000*Q)**4))//(289*coef)


def shrink(m, cut, radius, offsets, cells):
    n0 = 4*(m.bit_length()-1)*P//(3*(P+Q))
    return min(period_bound(m, n, w, hi, cut, radius)
               for n in range(n0-offsets, n0+offsets+1)
               for w, hi in intervals(n, cut)[:cells])


def long_shrink(m, cut):
    n0 = 4*(m.bit_length()-1)*P//(3*(P+Q))
    for n in (n0, n0+1, n0-1):
        rows = intervals(n, cut)
        if rows:
            return period_bound(m, n, *rows[0], cut, -1, long_words=True)
    raise AssertionError('no eligible interval')


def stage(R, eps, start, stop):
    assert R**10000 * 2**eps < 400**10000 * 3**eps
    cut = ceil_div(eps*P, 10000)+TRIM
    s = 1 << start
    m = (1 << 32781) if start == 16384 else min_bound(s)
    for step in range(1, 1000):
        u = long_shrink(m, cut) if R >= 500 else shrink(m, cut, -1, 0, 1)
        if u >= s and s.bit_length() < 250:
            u = shrink(m, cut, 0, 3, 1)
        if u >= s and s.bit_length() < 180:
            u = shrink(m, cut, 1, 2, 2)
        if u >= s:
            print('FAILED', R, step, s.bit_length(), flush=True)
            raise AssertionError('no period decrease')
        if u < 1 << stop:
            print('R*100 =', R, 'steps', step, 'period below 2^', stop, flush=True)
            return
        s, m = u, min_bound(u)
    raise AssertionError('stage length')


def main():
    continued_fraction()
    preliminary()
    assert (20000*(Fraction(Q, P*(P+1))+Fraction(2, 1 << 71))
            + Fraction(2, 10**12) < Fraction(TRIM, P))
    for args in [(505, 5749, 16384, 8192), (500, 5504, 8192, 3000),
                 (480, 4497, 3000, 1400), (470, 3978, 1400, 600),
                 (460, 3447, 600, 350), (450, 2905, 350, 250),
                 (442, 2463, 250, 110)]:
        stage(*args)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
