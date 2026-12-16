"""Exact proof checks for Drop-spine-spacing.md. Python 3.10+, standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import comb, gcd

from drop_landing_tree import log_interval

# Number of simple children before a deeper child, listed outside to inside.
# The seed defines a fixed finite witness. After the prefix use 1 plus each
# successive bit, least significant first. No random generator is needed.
PREFIX = '2420413303410442334420331414312134104231434330322340344202333003'
MASK = int(
    '23d99d80f28db45c5844e2927247780e4be972a8266547d73fec554c651628bbc02cd766f1b0'
    '2807f4be2b58b7b24b60155718afda91516f519566fe42aa861bb2fee793cdb5e8ef087017a5'
    'f64611cb60fff5a5f27099727174ea1f0bf22022589b00d03557014f6f1496bb3523e5d079b'
    '2c4c5099d3f72629771b8a7f06ab31a38d30e143e85825703b08cd9302d9e068b733806327', 16)


def counts(n, q):
    l2, u2 = log_interval(2)
    l3, u3 = log_interval(3)
    lo, hi = 2*l3/u2-3, 2*u3/l2-3
    assert F(1, 6) < lo < hi < F(1, 5)
    assert 0 < n-q*hi < n-q*lo < 1/F(q)
    # Certify every smaller denominator is farther from its nearest integer.
    for j in range(1, q):
        k = int(j*lo)
        assert min(j*lo-k, k+1-j*hi) > n-q*lo
    z = [0]
    for i in range(1, n):
        assert int(i/lo) == int(i/hi)
        z.append(1+int(i/lo))
    z.append(q)
    return [b-a-2 for a, b in zip(z, z[1:])][::-1]


def example():
    n, q = 1269, 7468
    b = counts(n, q)
    assert set(b) == {3, 4} and b[-1] == 4
    before = list(map(int, PREFIX))
    before.extend(1+((MASK >> i) & 1) for i in range(n-1-len(before)))
    assert len(before) == n-1 and all(0 <= p <= k for p, k in zip(before, b))
    up = ''.join('11'+'110'*p for p in before)
    top = '11'+'110'*4+'11000'
    down = ''.join('110'*(b[i]-before[i])+'11000' for i in reversed(range(n-1)))
    w = up+top+down
    assert (len(w), w.count('1')) == (3*q+n, 2*q) == (23673, 14936)
    return w


def states(word):
    # Initial rational fixed point C/D. All entries retain the denominator D.
    d = 2**len(word)-3**word.count('1')
    c = 0
    for i, b in enumerate(word):
        if b == '1':
            c = 3*c+2**i
    assert d > 0 and gcd(c, d) == 1 and d.bit_length() == 23660
    x, path = c, []
    for b in word:
        path.append(x)
        assert x % 2 == int(b)
        x = (3*x+d)//2 if x % 2 else x//2
    assert x == c == min(path) and len(set(path)) == len(path)
    assert 34320*d < c < 34321*d
    assert 2**1816*c < max(path) < 2**1817*c
    assert sum(x % 2 and x > 10*c for x in path) == 14919
    assert sum(x % 2 and x > 32*c for x in path) == 14908
    print('Minimum between 34320 and 34321, denominator bits', d.bit_length())
    print('Peak/minimum between 2^1816 and 2^1817.')
    return path, d


def landings(path):
    # Cut immediately after the minimum. Unfinished starts remain in
    # increasing order until the first lower station pops them off the stack.
    waiting = []
    sizes = Counter()
    for j in range(1, len(path)+1):
        y = path[j % len(path)]
        group = []
        while waiting and waiting[-1] > y:
            group.append(waiting.pop())
        if group:
            sizes[len(group)] += 1
        if len(group) >= 2:
            assert y % 2 == 0
            assert sum((v-y) % 3 == 0 for v in group) == 1
        if j != len(path) and y % 2:
            waiting.append(y)
    assert not waiting
    assert sum(k*v for k, v in sizes.items()) == 14935 and sizes[1] == 7468
    print('Landing multiplicities', dict(sorted(sizes.items())))


def longest_match(path, den):
    # Reversed low bits have the same common-prefix lengths as future
    # parity words. Multiplication by the common odd denominator preserves
    # the exact valuation of a difference. A longest match occurs between
    # adjacent entries after lexicographic sorting.
    r = [x % 2**300 for x in path]
    order = sorted(range(len(r)), key=lambda i: f'{r[i]:0300b}'[::-1])
    assert len(set(r)) == len(path)
    lengths = [0]*len(path)
    for i, j in zip(order, order[1:]):
        u = gcd(2**300, r[i]-r[j]).bit_length()-1
        lengths[i], lengths[j] = max(lengths[i], u), max(lengths[j], u)
    i, j = 12620, 13682
    gap = abs(path[i]-path[j])
    assert max(lengths) == 237 and gcd(2**300, gap) == 2**237
    assert gcd(3**200, gap) == 3 and 2**1336*den < gap < 2**1337*den
    print('Longest common parity prefix', max(lengths), 'bits at', (i, j))
    return lengths


def spacing(path, den):
    # No two positions agree modulo the cap powers. Thus the gcd below
    # recovers the complete p-part of each rational difference.
    m, h = 2**300, 3**200
    r = [x % m for x in path]
    t = [x % h for x in path]
    n = len(path)
    assert len(set(r)) == len(set(t)) == n
    order = sorted(range(n), key=path.__getitem__)
    nearest = [0]*n
    for j, i in zip(order, order[1:]):
        gap = path[i]-path[j]
        nearest[i] = gap if not nearest[i] else min(nearest[i], gap)
        nearest[j] = gap if not nearest[j] else min(nearest[j], gap)
    # If the ratio is below 2, then |x-y| < 2 * max(2^u,3^v)^2.
    # Group orders of the maximizing prime into short ranges [a,a+step).
    # The two positions must have equal residues mod p^a and be closer
    # than 2*p^(2*(a+step)). Neither can be isolated at that radius.
    best, pair = F(2), None
    candidates = set()
    for p, residues, cap, step in [(2, r, 300, 8), (3, t, 200, 5)]:
        for a in range(0, cap, step):
            modulus = p**a
            limit = 2*den*p**(2*(a+step))
            buckets = defaultdict(list)
            for i in order:
                if nearest[i] >= limit:
                    continue
                bucket = buckets[residues[i] % modulus]
                for j in reversed(bucket):
                    if path[i]-path[j] >= limit:
                        break
                    candidates.add((j, i))
                bucket.append(i)
    for j, i in sorted(candidates):
        p2, p3 = gcd(m, r[i]-r[j]), gcd(h, t[i]-t[j])
        gap = path[i]-path[j]
        if gap*best.denominator < best.numerator*den*p2*p3:
            best = F(gap, den*p2*p3)
            pair = j, i
    assert pair == (8, 32) and F('1.02959') < best < F('1.02960')
    assert gcd(m, r[32]-r[8]) == 2**21 and gcd(h, t[32]-t[8]) == 1
    assert 2159210*den < path[32]-path[8] < 2159211*den
    assert comb(n, 2) == 280193628
    print('Pairs certified', comb(n, 2), 'explicit candidate pairs', len(candidates))
    print('Minimum ratio between 1.02959 and 1.02960, attained at', pair)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    word = example()
    assert word[8:29] == word[32:53] and word[29] != word[53]
    path, den = states(word)
    landings(path)
    longest_match(path, den)
    spacing(path, den)
