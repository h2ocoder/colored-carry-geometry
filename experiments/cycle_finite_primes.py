"""Exact checks for research/Cycle-finite-primes.md, Python 3.10+."""
from functools import cache
from math import gcd
from cycle_product_band import log_bounds

# Require 5^2 and 7 in the gcd. Prescribe x_0 mod 5 and mod 7.
LOCAL = [(5, 2, 1, 3), (7, 1, 1, 4)]  # p, minimum valuation, precision, residue
OUTSIDE = 11
S, N = 1353420, 2145120


@cache
def tile(t, c, switch):
    ones = {0, 1, 2, 3, 4, 6, 10+switch, 14+c}
    if t == 11:
        ones.add(8)
    return tuple(1 if i in ones else 2 for i in range(20))


@cache
def numerator(word):
    length = C = 0
    for e in word:
        C = 3*C+(1 << length)
        length += e
    return C


def check_tiles():
    a, b = log_bounds(5, 400)
    c, d = log_bounds(3, 400)
    assert 5849*d < 10000*a < 10000*b < 5850*c
    # 0 < Delta < 0.053 and the minimum exceeds 99000.
    assert 0 < (N-S)*c-S*b and 1000*((N-S)*d-S*a) < 53*d
    assert S*1000 > 99000*256*53
    for t in (11, 12):
        for col in range(4):
            for switch in range(2):
                w = tile(t, col, switch)
                assert w.count(2) == t and w[-1] == 2
                assert [j for j in range(16) if w[j:j+5] == (1,)*5] == [0]
                assert [j-14 for j in range(14, 18) if w[j] == 1] == [col]
                for j in range(21):
                    z = w[:j].count(2)
                    assert -5000 < 5849*j-10000*z <= 5850*j-10000*z < 35000
            w, z = tile(t, col, 0), tile(t, col, 1)
            assert w[10:12] == (1, 2) and z[10:12] == (2, 1)
            assert numerator(z)-numerator(w) == 3**8 << (sum(w[:10])+1)


def labels(s, N):
    n = s//20
    assert 20*n == s and 11*n < N-s < 12*n
    k = (n-1).bit_length()
    assert n > 3*k+2
    for b in range(n):
        index, j = divmod(b, k)
        bit = (index >> (k-1-j)) & 1
        col = bit + 2*int(j != 0)
        t = (b+1)*(N-s)//n-b*(N-s)//n
        yield t, col


def combine(rows, switches, modulus):
    """Return the exact global numerator residue by concatenating tiles."""
    C, scale = 0, 1
    for b, (t, col) in enumerate(rows):
        w = tile(t, col, int(b in switches))
        C = (pow(3, 20, modulus)*C+scale*numerator(w)) % modulus
        scale = (scale << (20+t)) % modulus
    assert scale == pow(2, N, modulus)
    return C


def choose(rows, modulus, target):
    """Reachable subset sums as exact bitsets, then backtrack."""
    mask = (1 << modulus)-1
    reachable = [1]
    weights = []
    for b, (t, col) in enumerate(rows[:modulus-1]):
        i = 20*b+10
        E = 20*b+b*(N-S)//len(rows)+sum(tile(t, col, 0)[:10])
        h = pow(3, S-i-2, modulus)*pow(2, E+1, modulus) % modulus
        assert gcd(h, modulus) == 1
        prev = reachable[-1]
        curr = prev | ((prev << h) & mask) | (prev >> (modulus-h))
        assert curr.bit_count() > prev.bit_count()
        reachable.append(curr)
        weights.append(h)
        if curr == mask:
            break
    assert reachable[-1] == mask
    switches = set()
    for b in reversed(range(len(weights))):
        if not ((reachable[b] >> target) & 1):
            switches.add(b)
            target = (target-weights[b]) % modulus
    assert target == 0
    return switches


def check():
    check_tiles()
    M, target = OUTSIDE, 1
    for p, need, precision, value in LOCAL:
        z = p**(need+precision)
        D = (pow(2, N, z)-pow(3, S, z)) % z
        assert D % p**need == 0 and D % p**(need+1) != 0
        target += M*((D*value-target)*pow(M, -1, z) % z)
        M *= z
    rows = list(labels(S, N))
    assert len(rows) >= M-1
    base = combine(rows, set(), M)
    swaps = choose(rows, M, (target-base) % M)
    C = combine(rows, swaps, M)
    D = (pow(2, N, M)-pow(3, S, M)) % M
    assert D % OUTSIDE == 0 and C % OUTSIDE == 1
    for p, need, precision, value in LOCAL:
        assert (C-D*value) % p**(need+precision) == 0
        assert C % p**need == 0 and C % p**(need+1) != 0
    k = (len(rows)-1).bit_length()
    print("M, D mod M, C mod M", M, D, C)
    print("Switched tiles", sorted(swaps))
    print("s, N, distinct window length", S, N, 20*(3*k+2))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    check()
