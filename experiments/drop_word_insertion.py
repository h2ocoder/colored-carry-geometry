"""Check research/Drop-word-insertion.md. Run with Python 3.10+."""
from itertools import product
from math import gcd

from drop_prime_indices import RANK, classify, follow

A = ('11010', '11100')
B = ('1110100', '1111000', '1101100')
SPECIAL = '111111000100'


def C(w):
    c = 0
    for i, bit in enumerate(w):
        if bit == '1':
            c = 3*c+(1 << i)
    return c


def D(w):
    return (1 << len(w))-3**w.count('1')


def crossing(w):
    return D(w) > 0 and all(D(w[:i]) < 0 for i in range(1, len(w)))


def cuts(a, b):
    # Every proper prefix of the host at or after the cut must still
    # expand after multiplying its slope by the inserted slope.
    return tuple(j for j in range(1, len(b))
                 if all(D(b[:i]+a) < 0 for i in range(j, len(b))))


def fixed(w, p):
    return C(w)*pow(D(w), -1, p) % p


def trajectory(w, p):
    x = fixed(w, p)
    out = []
    for j, bit in enumerate(w):
        assert x == fixed(w[j:]+w[:j], p)
        out.append(x)
        x = ((3*x+1) if bit == '1' else x)*pow(2, -1, p) % p
    assert x == out[0]
    return tuple(out)


def insertion_check():
    assert all(crossing(w) for w in A+B)
    assert [C(w) for w in A+B] == [23, 19, 73, 65, 85]
    assert [D(w) for w in A+B] == [5, 5, 47, 47, 47]
    assert D(SPECIAL) == 23*83 and C(SPECIAL) == 2507
    assert pow(D(SPECIAL), -1, 4096) == 221
    for p in (23, 83):
        for w in A+B:
            print(p, w, trajectory(w, p))

    # The reverse direction only needs B3 inserted into A1 or A2.
    rows = list(product(A, B))+[(B[2], a) for a in A]
    seen, hits, totals = {}, [], []
    for a, b in rows:
        valid = cuts(a, b)
        lo = 4 if b in (B[2], A[0]) else 2 if b == A[1] else 1
        assert valid == tuple(range(lo, len(b)))
        added = []
        for j in range(1, len(b)):
            u, v = b[:j], b[j:]
            w = u+a+v
            assert (j in valid) == crossing(w)
            assert D(w) == 1909
            det = D(b)*C(a)-D(a)*C(v+u)
            assert D(b)*C(w)-C(b)*D(w) == (1 << j)*3**v.count('1')*det
            assert gcd(C(w), D(w)) == gcd(det, D(w))
            for p in (23, 83):
                hit = fixed(a, p) == trajectory(b, p)[j]
                assert hit == (C(w) % p == 0)
                if hit:
                    hits.append((p, a, b, j, j in valid))
            if j in valid and w not in seen:
                x = 221*C(w) % 4096
                assert 1 < x < 4096 and D(w)*x > C(w)
                assert follow(x, 12) == (w, (D(w)*x-C(w))//4096)
                seen[w] = x
                added.append(x)
        totals.append((len(added), sum(x < 1087 for x in added)))
    assert hits == [(23, A[1], B[0], 3, True), (23, A[1], B[2], 1, False)]
    assert totals == [(5, 2), (6, 1), (3, 1), (4, 1),
                      (5, 1), (3, 0), (1, 0), (3, 1)]
    assert sorted((x, w) for w, x in seen.items())[7] == (1087, SPECIAL)
    assert sorted(x for x in seen.values() if x < 1087) == [
        231, 383, 463, 615, 879, 935, 1019]
    assert [w for w in seen if gcd(C(w), 1909) != 1] == [SPECIAL]
    print("New words and earlier starts by row", totals)
    return seen


def check():
    seen = insertion_check()
    # Independent parity lifting with exact lower and upper bounds on
    # starts. In particular this rules out extra finite families.
    groups = classify(19)
    for h, words in [(8, A), (11, B), (19, sorted(seen, key=seen.get))]:
        fs = groups[h]
        assert [f.word for f in fs] == list(words)
        for f in fs:
            assert f.last is None and f.x < f.U and C(f.word) == f.C
            assert follow(f.x, len(f.word)) == (f.word, f.g)
            if h == 19:
                assert seen[f.word] == f.x
                assert gcd(f.g, 1909) == (23 if f.word == SPECIAL else 1)
    assert [f.x for f in groups[8]] == [11, 23]
    assert [f.x for f in groups[11]] == [7, 15, 59]
    assert [RANK[p] for p in (19, 23, 83, 17, 59)] == [8, 9, 23, 7, 17]
    assert SPECIAL == '111'+A[1]+'0100' == '11'+B[1]+'100'
    assert follow(7, 7) == (B[0], 2)
    assert C('0100111') == 358 and 47*19-5*358 == -23*39
    for t in (0, 1, 101):
        x = 1087+4096*t
        assert follow(x, 12) == (SPECIAL, 506+1909*t)
        assert x-506-1909*t == 581+2187*t
        L = 19+72*t
        y = (9*x+5)//4
        z = (3*y+1)//2
        assert y == 15+128*L and z == 23+32*6*L
        assert follow(y, 7) == (B[1], y-(10+81*L))
        assert follow(z, 5) == (A[1], z-2*(10+81*L))
        assert 2+2*6*L == 4*(2+3*L)-6
    print("30 families, exceptional slot 8, nested drops verified")


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
