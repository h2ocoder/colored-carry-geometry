"""Exact checks for research/Drop-spine-primes.md. Python 3.10+, standard library."""
from collections import deque
from fractions import Fraction as F
from functools import cache

M = 7*11
N_BLOCKS, Q = 67_555_442_940_169_181, 397_560_349_370_386_783


def log_interval(x):
    u = F(x-1, x+1)
    lo = 2*sum(u**j/j for j in range(1, 160, 2))
    return lo, lo+2*u**161/(161*(1-u*u))


def convergent():
    l2, u2 = log_interval(2)
    l3, u3 = log_interval(3)
    lo, hi = 2*l3/u2-3, 2*u3/l2-3
    assert F(1, 9) < 6-1/lo < 6-1/hi < F(1, 8)
    assert 0 < N_BLOCKS-Q*hi < N_BLOCKS-Q*lo < F(1, Q)
    a, b, c, d = 0, 1, 1, 0
    while d < Q:
        k = int(lo)
        assert k == int(hi)
        a, b, c, d = b, k*b+a, d, k*d+c
        lo, hi = 1/(hi-k), 1/(lo-k)
    assert (b, d) == (N_BLOCKS, Q)
    def residue(p):
        return (pow(2, 3*Q+N_BLOCKS, p)-pow(9, Q, p)) % p
    assert [residue(p) for p in (25, 7, 11)] == [20, 2, 9]
    print('Upper convergent verified. D modulo 25, 7 and 11 is 20, 2 and 9.')


def infinite_family():
    for modulus, period in ((25, 20), (7, 6), (11, 10)):
        assert 60 % period == 0 and 2**period % modulus == 9**period % modulus == 1
        assert (2**10-9**3) % modulus == 295 % modulus != 0
    assert 295 % 5 == 0
    # Coarse block lengths and the two decoding directions.
    assert 8*8*2 >= 128 and (8*9+2)*17 <= 1600
    assert 16*10 >= 128 and (16+7*9)*19 <= 1600
    assert 20*128*5 >= 1600*(5+2)
    assert 1600*(3000+2) < 5_000_000 and 20*64 == 1280
    assert 3000 > 2*(1280+1)+4 and 64 > 24+4 and 24 > 20+1


def choices(b, h):
    """h is the new, outer phase. Count matches on the two sides separately."""
    allowed = []
    for p in range(b+1):
        count = sum((j-h+1) % 4 == 0 for j in range(p+1)) + int(b-p >= 2)
        # Check against the actual token maps for all four possible units.
        for u in range(1, 5):
            y = pow(3, h, 5)*u % 5
            left = [(9*u+5)*pow(4, -1, 5) % 5]
            for _ in range(p):
                left.append((9*left[-1]+5)*pow(8, -1, 5) % 5)
            right = [(32*y-5)*pow(9, -1, 5) % 5]
            for _ in range(b-p):
                right.append((8*right[-1]-5)*pow(9, -1, 5) % 5)
            assert sum((v-2*y) % 5 == 0 for v in left+right) == count
        if count <= 1:
            allowed.append(p)
    return allowed


def outer_points(z):
    """Recover u,y modulo 77 and test all distances at this landing."""
    u = (4*z[0]-5)*pow(9, -1, M) % M
    y = (9*z[-1]+5)*pow(32, -1, M) % M
    if any(sum((v-2*y) % prime == 0 for v in z) > 1 for prime in (7, 11)):
        return None
    return M*u+y


def forward(x):
    return (9*x+5)*pow(8, -1, M) % M


@cache
def boundaries(b, p):
    """Lookup table on inner endpoint pairs indexed by M*x+y."""
    result = []
    for x in range(M):
        left = [x]
        for _ in range(p):
            left.insert(0, (8*left[0]-5)*pow(9, -1, M) % M)
        for y in range(M):
            z = left+[y]
            for _ in range(b-p):
                z.append(forward(z[-1]))
            result.append(outer_points(z))
    return result


def offset(b, p, h, w):
    """Apply the scaled maps at zero, using the inner phase h and offset w."""
    x = pow(4, -1, 5)
    for _ in range(p):
        x = (9*x+1)*pow(8, -1, 5) % 5
    x = (pow(3, h, 5)*x+w) % 5
    for _ in range(b-p):
        x = (9*x+1)*pow(8, -1, 5) % 5
    return (9*x+1)*pow(32, -1, 5) % 5


def initial():
    states = {}
    w = offset(4, 4, 0, 0)  # Empty central word, slope one and offset zero.
    for v in range(M):
        z = [v]
        for _ in range(4):
            z.append(forward(z[-1]))
        pair = outer_points(z)
        if pair is not None:
            states[5*pair+w] = 1
    return 3, states


@cache
def edges(b, h):
    """Include every permitted p, retaining multiplicities."""
    result = [[] for _ in range(5*M*M)]
    for p in choices(b, (h+b+3) % 4):
        ws = [offset(b, p, h, w) for w in range(5)]
        assert len(set(ws)) == 5
        for pair, out in enumerate(boundaries(b, p)):
            if out is not None:
                for w in range(5):
                    result[5*pair+w].append(5*out+ws[w])
    return result


def step(h, states, b):
    table = edges(b, h)
    out = {}
    for i, count in states.items():
        for j in table[i]:
            out[j] = out.get(j, 0)+count
    return (h+b+3) % 4, out


def checkpoint(h, states):
    return h, frozenset(states)


def verify():
    assert [choices(3, h) for h in range(4)] == [
        [0, 1, 2, 3], [2, 3], [0, 2, 3], [0, 1, 2, 3]]
    assert [choices(4, h) for h in range(4)] == [
        [0, 1, 2, 3, 4], [3], [0, 3, 4], [0, 1, 3, 4]]
    h, states = initial()
    for b in [4]*7+[3]+[4]*7:
        h, states = step(h, states, b)
    first = checkpoint(h, states)
    assert h == 3 and len(states) == 26_599
    pending = deque([first])
    labels = {first: 'A'}
    rows = []
    while pending:
        old_h, domain = pending.popleft()
        row = [labels[old_h, domain], old_h, len(domain)]
        for extra in (0, 1):
            h, states = old_h, dict.fromkeys(domain, 1)
            if extra:
                h, states = step(h, states, 4)
            h, states = step(h, states, 3)
            if h == 0:
                accepted = {s for s in states if s % 5 and (s//5) % (M+1) == 0}
                assert len(accepted) == 308
                assert len(states) == 28_510
            for _ in range(7):
                h, states = step(h, states, 4)
            block = checkpoint(h, states)
            if block not in labels:
                assert len(labels) < 5
                labels[block] = 'ABCDE'[len(labels)]
                pending.append(block)
            row.extend([labels[block], min(states.values())])
        rows.append(tuple(row))
    assert rows == [
        ('A', 3, 26599, 'B', 14, 'C', 29),
        ('B', 2, 26635, 'C', 12, 'D', 4),
        ('C', 1, 20210, 'D', 4, 'E', 40),
        ('D', 0, 24140, 'E', 11, 'B', 40),
        ('E', 3, 26600, 'B', 14, 'C', 29)]
    assert 4**8 > max(row[2] for row in rows)
    for row in rows:
        print(*row)
    print('All reachable sets checked. Every allowed final phase has 308 terminal triples.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    convergent()
    infinite_family()
    verify()
