"""Exact checks for the paired-powers and prime-class notes (Python 3.9+).

From the repository root run with assertions enabled:
    python3 experiments/paired_powers.py

Only the small oriented cases in the same-depth theorem use finite
enumeration. The bit steering examples are independent checks, not
extrapolations to the infinite claims.
"""
from itertools import combinations
from math import comb
import json


def depth(p):
    return ((p+1) & -(p+1)).bit_length()-1


def word(x, length):
    out = []
    for _ in range(length):
        out.append(x & 1)
        x = (3*x+1)//2 if x & 1 else x//2
    return tuple(out)


def score(w):
    """Return 3^s, or zero at the first nonpositive height."""
    num = 1
    for i, b in enumerate(w, 1):
        if b:
            num *= 3
        if num <= 1 << i:
            return 0
    return num


def drop(x, limit):
    y = x
    for j in range(1, limit+1):
        y = (3*y+1)//2 if y & 1 else y//2
        if y < x:
            return j
    return None


def multiplier(p, q, r):
    """Return u with q == p^u mod 2^(d+r), using one new bit per lift."""
    d = depth(p)
    assert d == depth(q) and d >= 2 and r >= 1
    u = 1
    for j in range(1, r):
        mod = 1 << (d+j+1)
        if pow(p, u, mod) != q % mod:
            u += 1 << j
    assert pow(p, u, 1 << (d+r)) == q % (1 << (d+r))
    return u


def study(p, q, m, r):
    """Check separately aligned prefixes and the sufficient margins."""
    a, b = depth(p)+r, depth(q)+r
    x, y = pow(p, m, 1 << a), pow(q, m, 1 << b)
    A, B = score(word(x, a)), score(word(y, b))
    if not A or not B:
        return 'out'
    def direction(p, num):
        return (p * num * ((p*p-1) >> (depth(p)+1))) % 4
    z = int(direction(p, A) != direction(q, B))
    if A > 2 << a and B > 2 << b and (A > (2 << (a+z)) or B > (2 << (b+z))):
        return 'safe'
    return 'open'


def small_layers(d):
    """For the first split at d+2, normalize p=2^d-1 and q=p^u."""
    p = (1 << d)-1
    r = 10-d
    mod = 1 << (d+r)
    result = {}
    for u in range(3, 1 << r, 4):
        q = pow(p, u, mod)
        assert multiplier(p, q, r) == u
        tests = {m:study(p, q, m, r) for m in range(1, 1 << r, 2)}
        winners = [m for m in tests if tests[m] == 'safe']
        if d == 4 and u % 16 == 7:
            assert not winners and set(tests.values()) == {'out'}
            assert all(study(p, q, m, 4) == 'out' for m in range(1, 16, 2))
        else:
            assert winners
        result[u] = winners[0] if winners else None
    return result


def check_table():
    # Verify the smaller seeds in the proof as well as all cases at 10.
    table = [(4, 4, 3, 15, 7, 6, 0), (4, 4, 11, 13, 6, 7, 0),
             (4, 5, 31, 13, 7, 7, 1), (4, 6, 15, 13, 8, 7, 0),
             (4, 6, 47, 3, 7, 8, 0), (5, 3, 3, 5, 7, 6, 0),
             (5, 4, 15, 1, 7, 7, 1), (5, 5, 7, 1, 8, 7, 0),
             (5, 5, 23, 7, 7, 8, 0)]
    for d, r, u, w, s, t, z in table:
        p = (1 << d)-1
        q = p**u
        assert study(p, q, w, r) == 'safe'
        assert sum(word(p**w, d+r)) == s
        assert sum(word(q**w, d+r)) == t
        A = 3**s*p*((p*p-1) >> (d+1))
        B = 3**t*q*((q*q-1) >> (d+1))
        assert ((A-B) % 4 != 0) == z
    assert [min(drop(15**w, 8) or 9, drop(15**(7*w), 8) or 9)
            for w in range(1, 16, 2)] == [7, 8, 8, 7, 7, 8, 8, 7]


def lift(p, q, m, r, bits):
    """Follow the deterministic rule from a sufficient-margin seed."""
    assert study(p, q, m, r) == 'safe' and 0 < m < 1 << r
    last_loss = None
    def info(base, n, i):
        a = depth(base)+i
        w = word(pow(base, n, 1 << (a+2)), a+2)
        num = score(w[:a])
        assert num
        sign = base * num * ((base*base-1) >> (depth(base)+1)) % 4
        return w[a], w[a+1], sign, num << (max(depth(p), depth(q))-depth(base))
    for i in range(r, bits):
        choices = []
        for n in (m, m+(1 << i)):
            x, y = info(p, n, i), info(q, n, i)
            choices.append((x[0], y[0], x[1]^y[1], x[2] != y[2], x[3]>y[3]))
        b, c, g, z, first_higher = choices[0]
        assert choices[1] == (1-b, 1-c, g ^ z ^ b ^ c, z, first_higher)
        if b == c:
            take = 1-b
        elif not z:
            take = g  # force a matched pair next
            last_loss = choices[take][0]  # 0 means the first side lost
        else:
            lose_first = first_higher if last_loss is None else last_loss == 1
            take = b ^ int(not lose_first)
            last_loss = None
        m += take << i
    return m


def check():
    check_table()
    assert 3**7100 > 1 << 10000 and 3**17100 > 1 << 27100
    assert comb(10000, 2900) > 1 << 8672
    bases = (3, 7, 11, 19, 23, 31, 43, 47, 59)
    res = [x for x in range(1, 32, 2) if score(word(x, 5))]
    assert res == [7, 15, 27, 31]
    rows = {p:[m for m in (1, 3, 5, 7) if pow(p, m, 32) in res] for p in bases}
    for p in bases:
        for m in range(1, 129):
            assert (drop(p**m, 5) is None) == (m % 8 in rows[p])
    pairs = [(p, q) for p, q in combinations(bases[:4], 2) if set(rows[p]) & set(rows[q])]
    assert pairs == [(7, 11)]
    for p, q in combinations(bases, 2):
        if depth(p) != depth(q):
            continue
        for r in range(1, 12):
            u = multiplier(p, q, r)
            mod = 1 << (depth(p)+r)
            for m in range(1, 1 << r, 2):
                assert pow(q, m, mod) == pow(p, u*m % (1 << r), mod)
    # At a first crossing by step 8, n>=32 always gives a true drop.
    # Include all remaining starts here by direct iteration.
    for x in range(2, 32):
        for j in range(1, 9):
            assert bool(score(word(x, j))) == (drop(x, j) is None)
    assert [drop(p**5, 30) for p in bases[:4]] == [4, 10, 27, 4]
    examples = {}
    for k in (10, 32, 64, 128, 256):
        m = (1 << k) + lift(7, 11, 5, 5, k)
        assert m % 32 == 5 and 1 << k <= m < 2 << k
        waits = []
        for p in (7, 11):
            # The displayed examples have m>=1024. At these lengths
            # C_j < 3^j <= p^m, so the first crossing gives tau exactly.
            w = word(pow(p, m, 1 << 1024), 1024)
            first = next(j for j in range(1, 1025) if not score(w[:j]))
            assert first > k
            waits.append(first)
        examples[k] = dict(exponent=str(m), first_drop=waits)
    return dict(five_step_residues=res, odd_exponents_mod_8=rows,
                small_cases_at_ten={d:small_layers(d) for d in (4, 5)},
                shared_late_exponents_7_and_11=examples)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(check(), indent=2))
