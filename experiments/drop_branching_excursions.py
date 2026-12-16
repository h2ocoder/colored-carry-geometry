"""Exact checks for Drop-branching-excursions.md. Python 3.10+, standard library."""
from collections import Counter
from fractions import Fraction as F
from math import gcd


def logarithm(x):
    z = F(x-1, x+1)
    lo = 2*sum(z**j/j for j in range(1, 321, 2))
    return lo, lo + 2*z**321/(321*(1-z*z))


lo2, hi2 = logarithm(2)
lo3, hi3 = logarithm(3)
LOW = 2*lo3/hi2-3
HIGH = 2*hi3/lo2-3
SIMPLE = '110'
OPEN = '11'
CLOSE = '11000'
SIDE = (OPEN + SIMPLE*4 + CLOSE, OPEN + SIMPLE*3 + '1' + SIMPLE + '1000')


def offset(word):
    c = 0
    for j, bit in enumerate(word):
        if bit == '1':
            c = 3*c + (1 << j)
    return c


def check_constants():
    assert F(1, 6) < LOW < HIGH < F(1, 5)
    assert F(2, 3) < lo2
    assert 6**128 < 2**340 and 6 < 2**3
    assert 5**514 < 2**1200 and 5**100 < 2**240
    assert F(128*7-23, 27*7) > 4 and F(256, 81) < 4
    assert SIDE[0][:11] == SIDE[1][:11] and SIDE[0][15:] == SIDE[1][15:]
    assert [w[11:15] for w in SIDE] == ['1101', '1110']
    assert all(len(w) == 19 and w.count('1') == 12 for w in SIDE)
    assert abs(offset(SIDE[0])-offset(SIDE[1])) == 4*2**11*3
    assert 19+12+2 <= 40 and 19+5+2 <= 40


def convergents():
    """Certified upper convergents by exact interval arithmetic."""
    lo, hi = LOW, HIGH
    n0, n, d0, d = 0, 1, 1, 0
    for _ in range(15):
        a = int(lo)
        assert a == int(hi)
        n0, n, d0, d = n, n0 + a*n, d, d0 + a*d
        if n-d*HIGH > 0:
            assert 0 < n-d*HIGH < n-d*LOW < F(1, d)
            assert n*d0-n0*d == 1 and n0 < d0*LOW
            yield n, d
        lo, hi = 1/(hi-a), 1/(lo-a)


def leaves(c):
    # ceil(c/beta) - 2c for a proper subtree.
    assert int(c/LOW) == int(c/HIGH)
    return int(c/LOW)+1-2*c


def tree(n, d, stem):
    """Core 0,...,size-1. Sentinel -1 is a switchable side child."""
    size, extra = divmod(n, 3)
    assert 3 <= stem < size and n-d*LOW < F(1, 50)
    children, counts, direct = {}, {}, {}
    for v in reversed(range(size)):
        if v < stem:
            core = [v+1]
        else:
            i = v-stem+1
            core = [w for w in (stem+2*i-1, stem+2*i) if w < size]
        kids = [-1]*(1+int(1 <= v <= extra)) + core + [-1]
        children[v] = kids
        assert 2 <= len(kids) <= 4
        c = counts[v] = 1 + sum(1 if w == -1 else counts[w] for w in kids)
        target = leaves(c) if v else d-2*n
        a = direct[v] = target - sum(4 if w == -1 else leaves(counts[w]) for w in kids)
        assert 0 <= a <= 4
        if v:
            assert 0 < (target+2*c)*LOW-c
            assert (target+2*c)*HIGH-c+n-d*LOW < LOW
    assert counts[0] == n
    return children, direct


def expand(n, d, stem, seed):
    children, direct = tree(n, d, stem)
    chunks, shifts = [], []
    length = 0
    tasks = [0]
    while tasks:
        task = tasks.pop()
        if task == -1:
            shifts.append(length+11)
            seed = (1664525*seed+1013904223) % 2**32
            task = SIDE[seed >> 31]
        if isinstance(task, str):
            chunks.append(task)
            length += len(task)
        else:
            kids = children[task]
            tasks.extend(reversed([OPEN, -1, SIMPLE*direct[task], *kids[1:], CLOSE]))
    bits = ''.join(chunks)
    assert len(bits) == 3*d+n and bits.count('1') == 2*d
    gaps = [b-a for a, b in zip(shifts, shifts[1:]+[shifts[0]+length])]
    assert min(gaps) >= 19 and max(gaps) <= 40
    assert len(shifts) == n - n//3 and 18*len(shifts) > 2*d
    return bits, shifts


def direct_orbit(bits):
    """Verify parity, all actual first drops and simultaneous avoidance."""
    den = 2**len(bits)-3**bits.count('1')
    x = offset(bits)
    den, x = den//gcd(x, den), x//gcd(x, den)
    path = []
    for b in bits:
        assert x % 2 == int(b)
        path.append(x)
        x = (3*x + den)//2 if x % 2 else x//2
    assert x == path[0] == min(path) and x > 7*den
    assert len(set(path)) == len(path) and gcd(den, 6) == 1
    path.append(x)
    hits, even, ternary = Counter(), Counter(), Counter()
    for i in range(1, len(bits)):
        if path[i] % 2:
            j = next(t for t in range(i+1, len(path)) if path[t] < path[i])
            hits[j] += 1
            even[j] += int((path[i]-path[j]) % 2 == 0)
            ternary[j] += int((path[i]-path[j]) % 3 == 0)
    assert sum(hits.values()) == bits.count('1')-1
    assert max(even.values()) <= 1 and max(ternary.values()) <= 1
    return F(x, den), Counter(hits.values())


def test_switch(bits, start):
    """Verify the scaled two-arc difference at a switch."""
    n = len(bits)
    for u, v in ((0, start+4), (start, start+6), (start-3, n-1)):
        if v >= n:
            continue
        arc, rest = bits[u:v], bits[v:]+bits[:u]
        assert start >= u and start+4 <= v
        new = '1110' if bits[start:start+4] == '1101' else '1101'
        changed = bits[u:start]+new+bits[start+4:v]
        diff = offset(arc+rest)-offset(rest+arc)
        other = offset(changed+rest)-offset(rest+changed)
        factor = 2**len(rest)-3**rest.count('1')
        assert abs(diff-other) == 4*2**(start-u)*3**bits[start+4:v].count('1')*abs(factor)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    check_constants()
    upper = list(convergents())
    assert (26, 153) in upper and (32377, 190537) in upper
    for seed in (0, 1, 2, 3, 12345):
        word, shifts = expand(26, 153, 3, seed)
        m, counts = direct_orbit(word)
        for i in shifts:
            test_switch(word, i)
        print(f'small model seed={seed}, floor(m)={int(m)}, '
              f'denominator bits={m.denominator.bit_length()}, '
              f'landing multiplicities={dict(sorted(counts.items()))}')
    n, d = 32377, 190537
    stem = 512*(2*d-1).bit_length()
    word, shifts = expand(n, d, stem, 12345)
    print(f'large model, s={2*d}, N={len(word)}, stem={stem}, '
          f'independent switches={len(shifts)}')
