"""Exact arithmetic checks for research/Cycle-block-rigidity.md."""
from itertools import combinations, product
from math import comb, gcd
from fractions import Fraction


def constant(word):
    c, t = 0, 0
    for e in word:
        c = 3*c + (1 << t)
        t += e
    return c


def words(E, L):
    for cut in combinations(range(1, E), L-1):
        yield tuple(y-x for x, y in zip((0,) + cut, cut + (E,)))


def sums(limit):
    # Compare appending bits, the closed form, and direct composition sums.
    row, count = [0, 1], 0
    for E in range(1, limit+1):
        U = 1 << E
        positive = negative = 0
        nxt = [0]*(E+2)
        for L in range(1, E+1):
            first = comb(E-1, L-1)*3**(L-1)
            S = first + U*positive - 2*negative
            assert row[L] == S
            if E <= 14:
                assert S == sum(constant(w) for w in words(E, L))
            if 3**L < U:
                # 2 A - 1 + S/U < U/2, and the binomial slack used in §2.
                A = Fraction(3**(L-1), 2**(L-1))
                assert 2*A-1 <= (L+1)*A/2 < U//2 - Fraction(S, U)
                count += 1
            if (L, E) == (3, 5):
                assert S == 188 and 2*A-1+Fraction(S,U) == Fraction(75,8)
            positive += comb(E-1, L-1)
            negative += first
            nxt[L] += row[L]
            nxt[L+1] += 3*row[L] + U*comb(E-1, L-1)
        row = nxt
    return count


def path(start, length):
    xs, es = [start], []
    for _ in range(length):
        z = 3*xs[-1]+1
        e = (z & -z).bit_length()-1
        es.append(e)
        xs.append(z >> e)
    return xs, es


def check_paths():
    xs, es = path(823, 6)
    assert xs == [823,1235,1853,695,1043,1565,587] and es == [1,1,3]*2
    samples = repeats = 0
    for x in range(3, 12000, 2):
        xs, es = path(x, 60)
        for L in range(1, 6):
            E = (3**L).bit_length()
            i, least = 0, x
            seen = {}
            while i+L <= len(es) and xs[i] > 1:
                j = i+1
                while j < i+L and sum(es[i:j]) < E:
                    j += 1
                word = tuple(es[i:j])
                f = sum(word)
                if f < E:
                    break
                assert xs[j] << f == 3**len(word)*xs[i]+constant(word)
                if word in seen:
                    delta = seen[word]-xs[i]
                    assert delta > 0 and delta % (2 << f) == 0
                    repeats += 1
                seen[word] = xs[i]
                assert xs[j]-least < 1 << (E-1)
                least = min(least, xs[j])
                samples += 1
                i = j
    assert repeats > 0
    return samples, repeats


def split_tests():
    count = 0
    for L in range(1, 5):
        for word in product(range(1, 5), repeat=2*L):
            N = sum(word)
            if N % 2 or (1 << N) <= 3**(2*L):
                continue
            E = N//2
            if max(word) <= 2:
                w = word*2
                assert any(sum(w[j:j+L]) == E for j in range(L+1))
            a, b = word[:L], word[L:]
            if sum(a) < E:
                a, b = b, a
            d = sum(a)-E
            U, V = 1 << E, 3**L
            D = U**2-V**2
            C, F = constant(a), constant(b) << d
            u = constant(a+b)
            v = constant(b+a) << d
            assert D*(C+F) == (U-V)*(u+v)
            assert D*(C-F) == (U+V)*(v-u)
            assert gcd(U-V, U+V) == 1
            assert (u % D == 0) == ((C+F) % (U-V) == (C-F) % (U+V) == 0)
            if d:
                assert (C-F) % 2 == 1
            count += 1
    assert constant((1,3,3,1)) == 221 and constant((3,1,1,3)) == 179
    return count


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    print('Contracting count pairs through E=256:', sums(256))
    print('Integer path blocks and repeated blocks:', check_paths())
    print('Two-block rational returns:', split_tests())
