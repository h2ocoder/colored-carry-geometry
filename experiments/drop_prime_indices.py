"""Exact first-drop families, prime ranks, and modular tests. Python 3.10+."""
from collections import Counter, defaultdict
from dataclasses import dataclass
from itertools import product
from math import gcd
from pathlib import Path
import csv
import io

BASE = Path(__file__).parent
CSV = BASE / 'drop_prime_indices.csv'


@dataclass(frozen=True)
class Family:
    x: int
    word: str
    C: int
    last: int | None

    @property
    def U(self):
        return 1 << len(self.word)

    @property
    def V(self):
        return 3**self.word.count('1')

    @property
    def g(self):
        return ((self.U-self.V)*self.x-self.C)//self.U


def classify(limit):
    """Split exact parity classes and intersect with survivor intervals."""
    groups = defaultdict(list)

    def visit(h, r, U, V, C, w, upper):
        # Current inputs are x>=2, x=r mod U, and x<=upper if bounded.
        # Their current value is (V*x+C)/U.
        if h >= limit:
            return
        for a in (r, r+U):
            assert (V*a+C) % U == 0
            bit = ((V*a+C)//U) % 2
            t = h+1+bit
            if t > limit:
                continue
            M = 2*U
            b, c = (3*V, 3*C+U) if bit else (V, C)
            z = w+str(bit)
            start = a+M if a < 2 else a
            if upper is not None and start > upper:
                continue
            hi = upper
            if M > b:
                cut = c//(M-b)
                first = start + max(0, (cut-start)//M+1)*M
                if hi is None or first <= hi:
                    last = None if hi is None else hi-(hi-first) % M
                    groups[t].append(Family(first, z, c, last))
                hi = cut if hi is None else min(hi, cut)
            if hi is None or start <= hi:
                visit(t, a, M, b, c, z, hi)
    visit(0, 0, 1, 1, 0, '', None)
    return {h: sorted(fs, key=lambda f: f.x) for h, fs in sorted(groups.items())}


def follow(x, length):
    y, w = x, ''
    for j in range(length):
        bit = y % 2
        w += str(bit)
        y = (3*y+1)//2 if bit else y//2
        assert (y < x) == (j+1 == length)
    return w, x-y


def check_family(f):
    u, v, c = 1, 1, 0
    assert f.last is None
    for bit in f.word:
        if bit == '1':
            v, c = 3*v, 3*c+u
        u *= 2
        if u < f.U:
            assert v > u
    assert (u, v, c) == (f.U, f.V, f.C) and u > v
    for t in (0, 1, 27):
        x, g = f.x+t*u, f.g+t*(u-v)
        assert follow(x, len(f.word)) == (f.word, g)
        assert u*g == (u-v)*x-f.C


def prime_ranks(limit=5000):
    ranks = {}
    for n in range(2, limit+1):
        if all(n % p for p in ranks if p*p <= n):
            ranks[n] = len(ranks)+1
    return ranks


RANK = prime_ranks()


def indexed(n):
    out = []
    for p, j in RANK.items():
        if n == 1:
            break
        e = 0
        while n % p == 0:
            e += 1
            n //= p
        if e:
            out.append('P(%d)'%j + ('^%d'%e if e > 1 else ''))
    assert n == 1
    return ' * '.join(out) or '1'


def make_csv(groups):
    data = io.StringIO()
    table = csv.writer(data, lineterminator='\n')
    table.writerow(['ordinary_steps','slot_i','family_count_R','word','start_a',
                    'start_in_prime_indices','start_stride_U','destination_b',
                    'destination_stride_V','gap_g','gap_in_prime_indices',
                    'gap_stride_D','gcd_gap_D','next_start_spacing','gcd_slot_R',
                    'offset_C','offset_in_prime_indices','reduced_start','reduced_end'])
    for h, fs in groups.items():
        if h > 19:
            break
        for i, f in enumerate(fs, 1):
            U, V, a, g = f.U, f.V, f.x, f.g
            spacing = (fs[i].x if i < len(fs) else fs[0].x+U)-a
            reduced = check_normalization(fs) if h>1 else ('','')
            table.writerow([h,i,len(fs),f.word,a,indexed(a),U,a-g,V,g,
                            indexed(g),U-V,gcd(g,U-V),spacing,gcd(i,len(fs)),
                            f.C,indexed(f.C) if f.C else '0',*reduced])
    return data.getvalue()


def switches(s, M):
    """Residues of full offsets C using special admissible words."""
    k = (3**s).bit_length()
    assert (2**k - 3**s) % M == 0
    q = (s-1)//2
    w = '1'+'110'*q+'1'*(s-1-2*q)+'0'*(k-s-q)
    assert len(w) == k and w.count('1') == s
    C = 0
    for i, bit in enumerate(w):
        if bit == '1':
            C = 3*C+(1 << i)
    residues = {C % M}
    for j in range(q):
        delta = (2**(2+3*j)*3**(s-3-2*j)) % M
        assert gcd(delta,M) == 1
        residues |= {(a+delta) % M for a in residues}
        if len(residues) == M:
            return j+1
    raise AssertionError('not all residues covered')


def check_switch_example():
    # Directly re-evaluate all the special words at level s=30, up to
    # and including the 13th switch. The last triple stays fixed.
    seen = set()
    for bits in product(('110','101'),repeat=13):
        word = '1'+''.join(bits)+'110'+'1'+'0'*4
        U, V, C = 2**48, 3**30, 0
        for j, b in enumerate(word):
            if b == '1':
                C = 3*C + (1 << j)
        x = (-C*pow(V,-1,U)) % U
        w, g = follow(x, 48)
        assert w == word and 0 < g and len(w)+w.count('1') == 78
        seen.add(g % 1273)
    assert len(seen) == 1273


def phi(n):
    result = n
    for p in RANK:
        if p*p > n:
            break
        if n % p == 0:
            result -= result//p
            while n % p == 0:
                n //= p
    if n > 1:
        result -= result//n
    return result


def check_normalization(fs):
    U, V = fs[0].U, fs[0].V
    a = (-pow(V,-1,U)) % U
    if (U-V)*a <= 1:
        a += U
    b = (V*a+1)//U
    assert U*b == V*a+1 and gcd(a,b)==1 and b<a
    for f in fs:
        assert gcd(f.C,6)==1
        x, y = f.C*a, f.C*b
        assert x >= f.x and (x-f.x) % U == 0
        assert follow(x, len(f.word)) == (f.word, x-y)
        assert gcd(x,y) == f.C
    return a,b


def check():
    groups = classify(34)
    counts = {1:1,3:1,6:1,8:2,11:3,13:7,16:12,19:30,21:85,24:173,
              26:476,29:961,32:2652,34:8045}
    assert {h:len(fs) for h,fs in groups.items()} == counts
    for h, fs in groups.items():
        assert len({(f.U, f.V) for f in fs}) == 1
        assert fs[-1].x < fs[0].x + fs[0].U
        for f in fs:
            check_family(f)
        if h > 1:
            assert max(f.C for f in fs) < 5000**2
            a,b = check_normalization(fs)
            if h == 8:
                assert (a,b) == (13,11) and [f.C for f in fs]==[23,19]
                assert (RANK[23],RANK[19]) == (9,8)
            coprime = sum(phi(f.C)/f.C for f in fs)/len(fs)
            print(h, 'families', len(fs), 'gap residues',
                  len({f.g % (f.U-f.V) for f in fs}), 'coprime %.8f' % coprime)
    assert [RANK[p] for p in (5,11,23,83,1087,181,67,31,59,17)] == [
        3,5,9,23,181,42,19,11,17,7]
    fs = groups[19]
    assert [(i,f.x,f.g) for i,f in enumerate(fs,1) if f.g%23 == 0] == [(8,1087,506)]
    assert all(f.g%83 for f in fs) and all(f.U-f.V == 23*83 for f in fs)
    assert fs[7].word == '111111000100'
    assert 506 == 2*11*23 and fs[7].x-fs[7].g == 581
    assert [i for i in range(1,31) if gcd(i,30)==1] == [1,7,11,13,17,19,23,29]
    assert [(f.x, f.g) for f in groups[8]] == [(11,1),(23,3)]
    assert all(len({f.g % (f.U-f.V) for f in fs}) == len(fs)
               for h, fs in groups.items() if h <= 24)
    def start8(j):
        t, i = divmod(j-1, 2)
        return groups[8][i].x+32*t

    assert [start8(j) for j in (52,44,37,103,87)] == [823,695,587,1643,1387]
    assert RANK[103] == 27 and min(p for p in RANK if p%64 == 39) == 103
    for j in range(1, 4096, 2):
        x = start8(j)
        w, g = follow(x, 5)
        assert x == 16*j-5 and w == '11010' and 2*g == 5*j-3
        assert (g%32 == 0) == (j%64 == 39)
        if j%64 == 39:
            assert follow(x-g,5) == (w,27*g//32)
    assert [f.x for f in groups[26] if f.g == 2802] == [28319,28327]
    assert len(Counter(f.g % 6487 for f in groups[26])) == 474
    for s, M, expected in [(30,19*67,13),(38,7*17,18),(142,5*11,8),
                           (990,5*11*31,14),(998,23*83,15)]:
        k = (3**s).bit_length()
        assert switches(s,M) == expected
        print('h, s, k, M, switches:',s+k,s,k,M,expected)
    check_switch_example()
    print('Total families:',sum(counts.values()))


if __name__ == '__main__':
    import sys
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
    content = make_csv(classify(19))
    if sys.argv[1:] == ['--write-csv']:
        CSV.write_text(content, encoding='utf-8')
    else:
        assert not sys.argv[1:]
        assert CSV.read_text(encoding='utf-8') == content
    print('CSV families:',len(content.splitlines())-1)
