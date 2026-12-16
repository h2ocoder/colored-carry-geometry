"""Integer checks for Drop-nested-compatibility.md, Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, count, product
from math import gcd, lcm

from drop_common_landing import (
    choose, factors, iterate, offset, parity_start, valuation,
)


def slopes(word):
    b = [1 << len(word)]
    for bit in word:
        b.append(b[-1] * (3 if bit == '1' else 1) // 2)
    return b


def arrows(word, values):
    """Every odd start maps to its first strictly smaller later value."""
    pending = []
    groups = defaultdict(list)
    for j, x in enumerate(values):
        while pending and values[pending[-1]] > x:
            groups[j].append(pending.pop())
        if j < len(word) and word[j] == '1':
            pending.append(j)
    return {j: sorted(starts) for j, starts in groups.items()}


def bezout(a, b):
    r, s = 1, 0
    x, y = 0, 1
    while b:
        q, remainder = divmod(a, b)
        a, b = b, remainder
        r, s = s, r-q*s
        x, y = y, x-q*y
    return a, r, x


def gcd_law(lines):
    """Reduce to J*gcd(R,t-tau). A line is an (intercept, slope) pair."""
    d, c = 0, 0
    for a, b in lines:
        assert b > 0
        d, r, s = bezout(d, b)
        c = r*c + s*a
    minors = [abs(a*v-b*u) for (a, b), (u, v) in combinations(lines, 2)]
    assert minors and min(minors) > 0
    H, rem = divmod(gcd(*minors), d)
    assert not rem
    J = gcd(H, c, d)
    R = H // J
    while (g := gcd(d//J, R)) > 1:
        R //= g
    tau = (-(c//J)*pow(d//J, -1, R)) % R
    return J, R, tau


def joint_density(laws, targets):
    f = []
    primes = set()
    for (J, R, _), g in zip(laws, targets, strict=True):
        if g <= 0 or g % J or R % (g//J):
            return Fraction(0)
        f.append(g//J)
        primes |= factors(R)
    density = Fraction(1)
    for p in primes:
        e = [valuation(g, p) for g in f]
        E = max(e)
        star = laws[e.index(E)][2]
        forbidden = set()
        for (_, R, tau), a in zip(laws, e):
            cap = valuation(R, p)
            if (star-tau) % p**a:
                return Fraction(0)
            if a < E and a < cap and (star-tau) % p**(a+1) == 0:
                return Fraction(0)
            if a == E and a < cap:
                forbidden.add(tau % p**(E+1))
        density *= Fraction(p-len(forbidden), p**(E+1))
    return density


def check_distribution(laws):
    period = lcm(*(R for _, R, _ in laws))
    measured = Counter(tuple(J*gcd(R, t-tau) for J, R, tau in laws)
                       for t in range(period))
    choices = [[J*d for d in range(1, R+1) if R % d == 0] for J, R, _ in laws]
    for requested in product(*choices):
        assert joint_density(laws, requested) == Fraction(measured[requested], period)


def check_table(word, start, rows, p):
    assert parity_start(word, 3, 1) == start
    x = iterate(start, word, 3, 1)
    b = slopes(word)
    groups = arrows(word, b)
    assert arrows(word, x) == groups
    assert 0 in groups[len(word)]
    laws = []
    for j, ii, expected, law in rows:
        assert groups[j] == ii
        lines = [(x[i]-x[j], b[i]-b[j]) for i in ii]
        assert lines == expected and gcd_law(lines) == law
        laws.append(law)
    # Verify the actual trajectories for every lift in the joint period.
    period = lcm(*(R for _, R, _ in laws))
    attained = set()
    for t in range(period):
        path = iterate(start + (t << len(word)), word, 3, 1)
        assert arrows(word, path) == groups
        divisible = []
        for j, ii, _, (J, R, tau) in rows:
            g = gcd(*(path[i]-path[j] for i in ii))
            assert g == J*gcd(R, t-tau)
            if g % p == 0:
                divisible.append(j)
        assert len(divisible) <= 1
        attained.update(divisible)
    assert attained == {j for j, *_ in rows}
    check_distribution(laws)
    print(f'Conflict at {p} verified over {period} lifts.')


def strict_example(p, d, n, dc, nc):
    """Build A and C by switches, checking every height by integer slopes."""
    assert pow(3, d, p) == pow(2, n, p)
    assert pow(3, dc+1, p) == pow(2, nc+2, p)
    A = choose(3, 1, d, n, 1, p, '', 1 << n)
    # C has offset -5/3 modulo p, making CT a translation by -1.
    C = choose(3, 1, dc, nc, 1, p, '', -5*(1 << nc)*pow(3, -1, p))
    B = C+'10'
    assert (offset(A, 3, 1)-(1 << n)) % p == 0
    assert (offset(B, 3, 1)+(1 << len(B))) % p == 0
    a, c = slopes(A), slopes(C)
    assert 4*a[0] < 3*a[-1] and 2*a[-1] < 3*a[0]
    assert min(a[1:-1]) > a[-1]
    assert c[-1] < c[0] < 2*c[-1] and min(c[1:-1]) > c[0]
    word = A*p+B*p
    b = slopes(word)
    assert 3*b[0] < 4*b[-1] < 4*b[0]
    groups = arrows(word, b)
    start = parity_start(word, 3, 1)
    # A lift larger than the offsets guarantees the stable comparison signs.
    start += (1 << len(word)) * (1 + max(iterate(start, word, 3, 1)))
    indices = []
    for t in range(p):
        x = iterate(start + (t << len(word)), word, 3, 1)
        assert arrows(word, x) == groups
        marked = []
        for i in range(p):
            j = len(word)-i*len(B)
            assert groups[j] == [i*n, j-2]
            assert x[i*n] % p == x[j] % p == (x[0]+i) % p
            assert 4*x[j] == 3*x[j-2]+1
            g = gcd(x[i*n]-x[j], x[j-2]-x[j])
            assert (g % p == 0) == (x[j] % p == 1)
            if g % p == 0:
                marked.append(i)
        assert len(marked) == 1
        indices.extend(marked)
    assert sorted(indices) == list(range(p))
    print(f'{p} strictly nested landings verified in {len(word)} bits.')


def disjoint_example():
    W = '1111101000'
    word = '1'*5 + W*5 + '0'
    b = slopes(word)
    groups = arrows(word, b)
    assert 0 in groups[len(word)]
    start = parity_start(word, 3, 1)
    x = iterate(start, word, 3, 1)
    laws = []
    for i in range(5):
        k = 5 + i*len(W)
        j = k+9
        assert groups[j] == [k+1, k+2]
        lines = [(x[r]-x[j], b[r]-b[j]) for r in groups[j]]
        law = gcd_law(lines)
        assert law[:2] == (3, 5)
        laws.append(law)
    assert joint_density(laws, [3]*5) == 0
    for sublist in combinations(laws, 4):
        assert joint_density(sublist, [3]*4) == Fraction(1, 5)
    check_distribution(laws)
    print('All five four-way choices work separately in the 56-bit example.')


def tree_example():
    """Section 4. Small cases with S={2,3,5} and three exact valuations."""
    u, w, B = 4, 3, 25
    modulus = 2**u * 3**w * B
    switches = B-1
    q = 2*(8*w+2+u)
    ones = '1'*u

    def tail(target):
        t = ''
        for j in range(w, 0, -1):
            d = next(r for r in range(3, 9)
                     if (target << r) % 9 in (4, 7))
            target = ((target << d) - 1)//3
            t = '1'+'0'*(d-1)+t
        t = t.rjust(8*w, '0')
        assert t.count('1') == w
        return t

    def connect(left, right, source, dest):
        """Transmit the residue modulo B using the four-bit choices."""
        raw = left + '1101'*switches + right
        want = ((dest << len(raw)) - pow(3, raw.count('1'), B)*source
                - offset(raw, 3, 1)) % B
        masks = {0: 0}
        for j in range(switches):
            step = (-4 * pow(2, len(left)+4*j, B)
                    * pow(3, right.count('1')+3*(switches-1-j), B)) % B
            for x, bits in list(masks.items()):
                masks.setdefault((x+step) % B, bits | (1 << j))
        middle = ''.join('1110' if masks[want] >> j & 1 else '1101'
                         for j in range(switches))
        return left + middle + right

    def node(labels, M, children):
        # Each label lists the exact orders at 2,3,5 before division by M.
        K, k = len(labels), max(3, len(labels))
        assert len(children) == K
        f2, f3, f5 = zip(*labels)
        y3 = 1 if f3[0] == 0 else 2+3**f3[0]
        x3 = [2] + [y3+3**f if f or y3 % 3 == 1 else y3-1 for f in f3[1:]]
        x5 = [5**f for f in f5]
        ybits = ones
        startbits = [('1'*f + '0').ljust(u, '1') for f in f2]
        if min(f2) < 2 or min(f2) == max(f2) == 2:
            ybits = startbits[0]
            startbits = [ones]*K
        widths = [1]*K
        if K == 2:
            widths[int(startbits[0].startswith('110'))] = 2
        parts = []
        for i in range(K):
            piece, src, records = startbits[i], x5[i], []
            for child, first5, lastbits, marked in children[i]:
                piece = connect(piece+'1'*q, tail(1)+'1', src, first5)
                records += [(j+len(piece), [r+len(piece) for r in ii], lab, val)
                            for j, ii, lab, val in marked]
                piece += child + lastbits
                src = 0
            last = i == K-1
            end = tail(2*y3 if last else x3[i+1])
            parts.append((piece, src, end, 0 if last else x5[i+1], records))
        for d in count(1):
            V = 3**d
            n = V.bit_length()-1
            U = 1 << n
            if not (4*U**k < 3*V**k < 6*U**k and 8*V < 9*U):
                continue
            if all(L.count('1')+R.count('1')+3*switches <= d*r
                   and L.count('0')+R.count('0')+switches <= (n-d)*r
                   for (L, _, R, _, _), r in zip(parts, widths)):
                break
        word, marked, starts = '', [], []
        for i, ((L, src, R, dst, records), r) in enumerate(zip(parts, widths)):
            starts.append(len(word))
            marked += [(j+len(word), [a+len(word) for a in ii], lab, val)
                       for j, ii, lab, val in records]
            fill = ('1'*(d*r-L.count('1')-R.count('1')-3*switches)
                    + '0'*((n-d)*r-L.count('0')-R.count('0')-switches))
            last = i == K-1
            block = connect(L, fill+R+'0'*last, src, dst)
            b = slopes(block[:n*r])
            assert len(block) == n*r+last and min(b[1:-1]) > b[-1] > b[0]
            word += block
        return word, x5[0], ybits, marked+[(len(word), starts, labels, M)]

    def verify(tree):
        word, first5, lastbits, marked = tree
        x0 = parity_start(word, 3, 1)
        y = iterate(x0, word, 3, 1)[-1]
        b = slopes(word)
        tests = [(3**w, (2-x0)*pow(b[0], -1, 3**w)),
                 (B, (first5-x0)*pow(b[0], -1, B)),
                 (2**u, (parity_start(lastbits, 3, 1)-y)*pow(b[-1], -1, 2**u))]
        t0 = sum(z*(modulus//m)*pow(modulus//m, -1, m) for m, z in tests) % modulus
        expected = arrows(word, b)
        for step in range(1000):
            t = t0 + modulus*(b[0]+step)
            path = iterate(x0 + b[0]*t, word, 3, 1)
            assert arrows(word, path) == expected
            ok = True
            for j, ii, labels, M in marked:
                assert expected[j] == ii
                gaps = [path[i]-path[j] for i in ii]
                assert [tuple(valuation(g, p) for p in (2, 3, 5))
                        for g in gaps] == labels
                ok &= all(gcd(a, b) == M for a, b in combinations(gaps, 2))
            if ok:
                print(f'Prescribed gcds {[m for _, _, _, m in marked]} '
                      f'verified in {len(word)} bits.')
                return
        raise AssertionError('No small lift in this test')

    child = node([(2, 1, 0), (3, 2, 1)], 12, [[], []])
    other = node([(1, 0, 1), (1, 1, 1)], 10, [[], []])
    verify(node([(3, 1, 1), (2, 0, 0)], 4, [[child, other], []]))
    verify(node([(0, 0, 0), (0, 2, 0), (0, 0, 1)], 1, [[], [], [child]]))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check_table('1111111000010', 2431, [
        (10, [2, 3], [(277, 936), (3013, 10152)], (1, 7, 2)),
        (13, [0, 11], [(483, 1631), (649, 2187)], (1, 2198, 59)),
    ], 7)
    check_table('110111111110001000', 118555, [
        (17, [4, 5], [(39831, 88074), (139863, 309258)], (3, 23, 4)),
        (18, [0, 3], [(38439, 84997), (53259, 117765)], (1, 86388, 22137)),
    ], 23)
    check_distribution([(2, 72, 7), (1, 108, 19), (1, 54, 43), (4, 6, 4)])
    check_distribution([(1, 27, 3), (1, 9, 0), (3, 9, 6)])
    strict_example(5, 42, 66, 39, 62)
    strict_example(7, 42, 66, 51, 81)
    disjoint_example()
    tree_example()
