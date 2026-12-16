"""Exact interval and decoding checks for research/Drop-offset-support.md."""
from fractions import Fraction as F
from itertools import product

from drop_middle_interval import candidates, cut, maps, normalized


U = F(8, 9)
T = [F(4, 9)*U**p for p in range(5)]
G = [F(81, 128)/U**b for b in range(5)]


def constants():
    assert F(15, 4)*U-F(20, 9) == F(10, 9)
    assert F(15, 4)/F(9, 10)-F(20, 9) < 2
    r, t = T[1:3]
    assert 2*(r/(1-r)-t/(1-t)) < F(28, 125)
    assert (r-t)-2*((r-t)-r/(1-t)+t/(1-r)) > F(1, 80)
    assert 2*(U-1)+sum(U*T[0]**j-T[3]**j for j in range(1, 5)) > F(11, 1000)
    for p in (2, 3):
        def f(x):
            return T[p]/(1-T[4]*x) - T[p+1]/(1-T[2]*x)
        assert T[2]*G[4] < 1
        assert f(G[4]) > 0
        assert F(10, 3)*f(G[4])-F(20, 9)*f(1) > F(1, 600)


def prepare(bs, allowed):
    """At each level retain slope, translation, choices and exact hull."""
    rows = []
    slope = F(1)
    lo = hi = F(0)
    for b in reversed(bs):
        slope *= G[b]
        a = F(15, 4)/slope-F(20, 9)
        assert F(10, 9) <= a <= 2
        choices = [p for p in allowed if p <= b] if rows else [0]
        assert choices
        lo, hi = a+T[max(choices)]*lo, a+T[min(choices)]*hi
        rows.append((slope, a, choices, lo, hi))
    return rows[::-1]


def decode(rows, B):
    """Recover the placement tuple from an exact normalized offset, or None."""
    x = B-5+5/rows[0][0]
    out = []
    for i, (_, a, choices, lo, hi) in enumerate(rows):
        if not lo <= x <= hi:
            return None
        if i == len(rows)-1:
            return tuple(out) if x == a else None
        low, high = rows[i+1][-2:]
        possible = [p for p in choices if low <= (x-a)/T[p] <= high]
        assert len(possible) <= 1, 'use a separated alphabet'
        if not possible:
            return None
        p = possible[0]
        out.append(p)
        x = (x-a)/T[p]


def test_words(allowed):
    bs = [3]+[4]*7
    rows = prepare(bs, allowed)
    values = []
    for ps in product(*(r[2] for r in rows[:-1])):
        bits = '11'+'110'*bs[-1]+'11000'
        for b, p in reversed(list(zip(bs, ps))):
            bits = '11'+'110'*p+bits+'110'*(b-p)+'11000'
        x = normalized(bits)
        assert decode(rows, x) == ps
        values.append(x)
    assert all(a > b for a, b in zip(values, values[1:]))
    assert decode(rows, (values[0]+values[-1])/2) is None
    print('Decoded all', len(values), 'words using placements', allowed)


def test_example():
    z = F(9**7468, 2**23673)
    lam = z/G[3]
    a, b = F(15, 4)/lam-F(20, 9), F(15, 4)*G[4]/lam-F(20, 9)
    lower = a+T[4]*(b+T[4]*F(10, 9))
    assert lower > F(1576, 1000)
    survivors = []
    for left, right in maps(3):
        _, _, _, gain, shift = cut(left, right, z)
        for m in candidates(left, right, z):
            x = (gain*m+shift)/z-5+5/lam
            assert x < F(1531, 1000)
            survivors.append(m)
    assert sorted(survivors) == [27883, 30799, 31471, 31471, 33391]
    print('All five shifted targets below 1.531, standard lower bound above 1.576.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    constants()
    test_words([1, 2])
    test_words([2, 3, 4])
    test_example()
