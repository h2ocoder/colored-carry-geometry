"""Run the compiled enumeration. Compare with exact prefix-conditioned counts."""
from collections import Counter
from fractions import Fraction
import json
import subprocess
import sys
from prefix_barrier_cuts import counts, floor_counts

if not __debug__:
    raise RuntimeError("Enable assertions")

M = 385
floors = floor_counts(154, 98)
assert floors == [next(k for k in range(i+1) if 3**k >= 2**i) for i in range(155)]


def direct():
    hist = [Counter() for _ in range(8)]
    for x in range(1, 2**20):
        y, s = x, 0
        for i in range(1, 155):
            s += y % 2
            y = (3*y+1)//2 if y % 2 else y//2
            if 3**s < 2**i:
                break
            if i % 22 == 0 and i >= 44 and s == 14*(i//22):
                hist[i//22][(y-x) % M] += 1
    return hist


def summarize(hist):
    t = sum(hist)
    assert t
    return dict(total=t, occupied=M-hist.count(0), zero=hist[0],
                target_ratio=str(Fraction(M*hist[0], t)),
                by_prime={str(p): sum(hist[::p]) for p in (5, 7, 11)},
                colliding_pairs=sum(v*(v-1)//2 for v in hist),
                TV_uniform=str(Fraction(sum(abs(v*M-t) for v in hist), 2*t*M)))


def run(executable, bits):
    stream = subprocess.check_output([executable, str(bits)], text=True,
                                     input=" ".join(map(str, floors))).splitlines()
    passed, checked = map(int, stream[0].split())
    reference = direct()
    rows = []
    for line in stream[1:]:
        h, k, *hist = map(int, line.split())
        assert len(hist) == M
        if h == 20:
            assert all(hist[a] == reference[k][a] for a in range(M))
        rows.append(dict(bits=h, n=22*k, s=14*k, **summarize(hist)))
    assert len(rows) == 6*sum(b <= bits for b in (20, 24, 28, 30, 32))
    base = []
    for k in range(2, 8):
        n, s = 22*k, 14*k
        assert 3**(s-1) < 2**n < 3**s and (3**s-2**n) % M == 0
        # Carry = 2^n (endpoint-start) mod M, a permutation fixing zero.
        base.append(dict(n=n, s=s, **summarize(counts(n, s, M))))
    return dict(modulus=M, bound_exclusive=2**bits, first20_classes=passed,
                tested_after_prefix=checked, all_words=base, seeds=rows)


if __name__ == "__main__":
    print(json.dumps(run(sys.argv[1], int(sys.argv[2])), indent=2))
