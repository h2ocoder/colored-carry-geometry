"""Exact local and global checks for research/Cycle-rational-control.md."""
from math import gcd, isqrt
from cycle_product_band import log_bounds

# The first five slots are 1. These are the additional slots carrying 1.
# Columns 0,1 start an index, columns 2,3 continue it. Column 4 breaks
# the congruence at the very first tile. All slot indices start at zero.
EXTRA = {
    11: [(6, 8, 11, 14), (6, 8, 11, 18), (6, 8, 12, 16),
         (6, 8, 13, 15), (6, 8, 10, 14)],
    12: [(6, 8, 10), (6, 8, 14), (6, 8, 18), (6, 10, 13)],
}
SMALL = 179, 306
LARGE = 3164239950824, 5409303924479


def tile(t, c):
    return tuple(1 if j < 5 or j in EXTRA[t][c] else 2 for j in range(20))


def affine(exponents):
    length = num = 0
    for e in exponents:
        num = 3*num+(1 << length)
        length += e
    return length, num


def local_checks():
    a, b = log_bounds(5, 500)
    c, d = log_bounds(3, 500)
    assert 5849*d < 10000*a < 10000*b < 5850*c
    for p, q in (SMALL, LARGE):
        # 0 < p/q - beta < 1/q^2
        assert 0 < p*c-q*b and (p*d-q*a)*q < d
        assert 11*q < 20*p < 12*q
        if (p, q) == LARGE:
            assert ((p*c-q*b) << 86) > c*q
    for t, rows in EXTRA.items():
        assert len(set(rows)) == len(rows)
        for col in range(len(rows)):
            word = tile(t, col)
            assert word.count(2) == t and word[-1] == 2
            assert [i for i in range(16) if word[i:i+5] == (1,)*5] == [0]
            length, num = affine(word)
            assert (num-(1 << length)+3**20) % 5 == int(col == 4)
            for j in range(21):
                n = word[:j].count(2)
                assert -10000 < 5849*j-10000*n <= 5850*j-10000*n < 40000


def labels(p, q):
    k = (q-1).bit_length()
    for b in range(k*q):
        index, pos = divmod(b, k)
        bit = (index >> (k-1-pos)) & 1
        col = 4 if b == 0 else bit+(2 if pos else 0)
        yield (20*(b+1)*p//q-20*b*p//q), col


def large_parameters():
    p, q = LARGE
    k = (q-1).bit_length()
    f = (k-1).bit_length()+1
    h = k-f
    assert q >= 1 << 40 and 40*k < q
    assert h > 0 and h+2 < (1 << f) <= q
    assert 33*32 < 31*h-7 == 1109
    print("Large example: k, h, s, N, window", k, h, 20*k*q, 20*k*(q+p),
          20*(2*k+1))
    print("Minimum exceeds", q*q//512, "and reduced denominator is divisible by 5")


def first_unique(bits, upper):
    """Least length at which all cyclic factors of the bit sequence differ."""
    def unique(length):
        mask = (1 << length)-1
        seen = set()
        code = 0
        for j, bit in enumerate(bits+bits[:length-1], 1):
            code = ((code << 1) | bit) & mask
            if j >= length:
                if code in seen:
                    return False
                seen.add(code)
        return len(seen) == len(bits)
    assert unique(upper)
    lo = 0
    while lo+1 < upper:
        mid = (lo+upper)//2
        if unique(mid):
            upper = mid
        else:
            lo = mid
    return upper


def small_primes(exps, start, D):
    found = 0
    for p in range(5, 8192, 2):
        if any(p % d == 0 for d in range(2, isqrt(p)+1)):
            continue
        y, a = start % p, D % p
        h = (p+1)//2
        inv = (0, h, h*h % p)
        for e in exps:
            if y == 0:
                found += 1
                break
            y = (3*y+a)*inv[e] % p
    return found


def direct():
    p, q = SMALL
    k = (q-1).bit_length()
    seq = list(labels(p, q))
    # A repeated 2k-tile factor would contradict the index encoding.
    twice = seq+seq
    assert len({tuple(twice[i:i+2*k]) for i in range(len(seq))}) == len(seq)
    exps = [e for t, c in seq for e in tile(t, c)]
    s = len(exps)
    N, num = affine(exps)
    assert s == 20*k*q and N == 20*k*(p+q)
    raw = (1 << N)-3**s
    common = gcd(raw, num)
    D, x = raw//common, num//common
    assert D > 1 and D % 5 == 0 and num % 5 == 1
    assert gcd(D, x) == 1
    start = low = high = x
    for e in exps:
        assert x > 0 and x & 1
        low = min(low, x)
        high = max(high, x)
        v = 3*x+D
        assert v % (1 << e) == 0
        x = v >> e
    assert x == start
    hits = 0
    for e in exps:
        hits += 10*x > 51*low
        x = (3*x+D) >> e
    assert 20*hits >= s
    # A private largest prime exponent for each visit in a short segment.
    r = isqrt(low.bit_length()-1)
    assert low > 1 << (r*(r-1))
    primes = small_primes(exps, start, D)
    parity = [bit for e in exps for bit in (1, 0)[:e]]
    exp_len = first_unique([e-1 for e in exps], 20*(2*k+1))
    par_len = first_unique(parity, 2*exp_len+3)
    assert common == 11 and (low//D, high//D) == (23733, 555077)
    assert hits == 31277 and primes == 1007 and (exp_len, par_len) == (172, 272)
    print("Direct: s, N, gcd, denominator bits", s, N, common, D.bit_length())
    print("Floors of minimum, maximum", low//D, high//D)
    print("Above 5.1 m", hits, "distinct primes below 8192", primes)
    print("First distinct window lengths, exponents and parity", exp_len, par_len)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    local_checks()
    large_parameters()
    direct()
