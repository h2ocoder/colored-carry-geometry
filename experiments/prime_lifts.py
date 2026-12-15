"""Realize arbitrary words with an exclusive prime at every state.

A witness is certified by stripping all possible shared or small prime
factors with repeated gcds. No factoring of the remaining integer is needed.
"""
from math import gcd, prod
from prime_cuts import path
import json

if not __debug__:
    raise RuntimeError("Enable assertions")


def small_product(limit):
    # All integers from 2 through limit divide this product.
    return prod(range(2, limit+1))


def test(q, n, w, scale, small):
    c, a = 0, 1
    for i in range(n):
        if (w >> i) & 1:
            a *= 3
            c = 3*c + 2**i
    period = 1 << n
    start = (-q*c*pow(a, -1, period)) % period
    for offset in range(1024):
        seed = start + period*((1 << scale)+offset)
        xs = path(seed, n, q)
        assert sum((x & 1) << i for i, x in enumerate(xs[:-1])) == w
        z = [2*x+q for x in xs]
        all_z = prod(z)
        for y in z:
            v = y
            bad = small*(all_z//y)
            while (g := gcd(v, bad)) > 1:
                v //= g
            if v == 1:
                break
            assert v > (n+1)**2 and gcd(v, bad) == 1
        else:
            assert len(set(xs)) == n+1
            return offset, seed
    raise AssertionError((q, n, w))


def exhaustive(q, n, scale):
    small = small_product((n+1)**2)
    shifts = [test(q, n, w, scale, small)[0] for w in range(1 << n)]
    return dict(Q=q, steps=n, scale=scale, words=len(shifts), largest_offset=max(shifts),
                largest_offset_word_lsb_first=shifts.index(max(shifts)),
                successes_at_offset_zero=shifts.count(0))


def long_examples():
    n = 108
    small = small_product((n+1)**2)
    ref = path(192751, n)
    word = sum((x & 1) << i for i, x in enumerate(ref[:-1]))
    records = []
    for tag, w in [('zero', 0), ('one', 2**n-1), ('192751', word)]:
        offset, seed = test(1, n, w, 160, small)
        records.append(dict(word=tag, offset=offset, seed=str(seed), bits=seed.bit_length()))
    return records


if __name__ == "__main__":
    print(json.dumps(dict(all_words=[exhaustive(q, n, 40) for q in (1, 3)
                                     for n in (6, 8, 10, 12)],
                          longer=long_examples()), indent=2))
