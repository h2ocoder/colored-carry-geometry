"""Exact finite checks for research/Cycle-actual-primes.md. Run with assertions."""

from itertools import product
from math import isqrt


def v2(x):
    return (x & -x).bit_length() - 1


def character(c, x):
    """For x positive and prime to six, compute the two supplementary symbols."""
    two = 1 if x % 8 in (1, 7) else -1
    three = 1 if x % 12 in (1, 11) else -1
    return {2: two, 3: three, 6: two * three}[c]


def signs(prev, e, nxt):
    c2 = -1 if (e == 1 and nxt >= 2) or e >= 3 else 1
    c3 = (-1) ** (prev + (e == 1))
    return {2: c2, 3: c3, 6: c2 * c3}


def check_states():
    count = peaks = 0
    for x in range(1, 200_002, 2):
        if x % 3 == 0:
            continue
        prev = 1 if x % 3 == 2 else 2
        e = v2(3 * x + 1)
        y = (3 * x + 1) >> e
        nxt = v2(3 * y + 1)
        assert signs(prev, e, nxt) == {c: character(c, x) for c in (2, 3, 6)}
        count += 1
        if x <= 7 or prev != 1 or e < 2:
            continue
        before = (2 * x - 1) // 3
        if before % 3 == 0:
            continue
        near = [x, before]
        if before % 3 == 1:
            earlier = (4 * before - 1) // 3
            if earlier % 3 != 2:
                continue
            assert (4 * earlier - 1) > 3 * x
            near.append(earlier)
        for c in (2, 3, 6):
            assert any(z >= before and character(c, z) < 0 for z in near)
        peaks += 1
    return count, peaks


def check_words():
    checked = 0
    for s in range(2, 10):
        for word in product(range(1, 5), repeat=s):
            q = 2 * s - sum(word)
            if not 0 < q < s:
                continue
            ending = [i for i in range(s) if word[i] == 1 and word[(i + 1) % s] > 1]
            for c in (2, 3, 6):
                chosen = set()
                retained = 0
                for i in ending:
                    length = 1
                    while word[(i - length) % s] == 1:
                        length += 1
                    if c == 6 and length == 1 and word[(i + 1) % s] >= 3:
                        continue
                    j = (i + (c == 3 or (c == 6 and length == 1))) % s
                    assert j not in chosen
                    chosen.add(j)
                    assert signs(word[j - 1], word[j], word[(j + 1) % s])[c] == -1
                    retained += length
                assert retained >= q
            checked += 1
    return checked


def check_periods():
    primes = [p for p in range(5, 500) if all(p % d for d in range(2, isqrt(p) + 1))]
    tested = hits = 0
    for s in range(2, 101):
        for N in range(s + 1, 2 * s):
            if 2**N <= 3**s:
                continue
            h = min(v2(N), v2(s))
            n, t = N >> h, s >> h
            c = 2**(n % 2) * 3**(t % 2)
            for p in primes:
                if character(c, p) > 0:
                    continue
                a = pow(2, n, p) * pow(3, -t, p) % p
                assert pow(a, (p - 1) // 2, p) == p - 1
                assert a != 1
                j = v2(p - 1)
                factors = [i for i in range(1, h + 1) if pow(a, 2**(i - 1), p) == p - 1]
                if (2**N - 3**s) % p == 0:
                    assert factors == [j]
                    hits += 1
                else:
                    assert not factors
                tested += 1
    assert (2**10 - 3**6) % 59 == 0 and character(6, 59) == -1
    return tested, hits


if __name__ == "__main__":
    states, peaks = check_states()
    words = check_words()
    period_tests, hits = check_periods()
    print(f"Checked {states} states, {peaks} possible peak neighborhoods, {words} cyclic words.")
    print(f"Checked {period_tests} negative prime/period pairs, including {hits} hits to D.")
