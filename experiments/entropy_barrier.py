"""Integer-only tests of the intermediate-drop recurrence and parity path counts."""
from collections import Counter
from math import comb
import json

from complement_prefix import scalar


def depth(j):
    # ceil(4*log2(j))
    return (j**4-1).bit_length()


def high(j, ones):
    return 4*3**ones > 2**j


def survives(t, ones, D):
    return 3**ones * 2**(D+1) >= 2**t


def extend(row):
    return [a+b for a, b in zip(row+[0], [0]+row)]


def paths(j, D):
    # row[s] counts all surviving words ending with s ones.
    row = [1]
    for t in range(1, j+1):
        row = [c if survives(t, s, D) else 0 for s, c in enumerate(extend(row))]
    return row


def outer_thirds(j, D, final):
    # For a fixed final count, impose only the first and reversed final
    # constraints, leaving a free middle block of known length.
    l = j//3
    front = paths(l, D)
    back = [1]
    for t in range(1, l+1):
        back = [c if final >= s and survives(j-t, final-s, D) else 0
                for s, c in enumerate(extend(back))]
    mid = [comb(j-2*l, i) for i in range(j-2*l+1)]
    return sum(a*b*mid[final-i-k]
               for i, a in enumerate(front) for k, b in enumerate(back)
               if 0 <= final-i-k < len(mid))


def test_paths():
    direct = 0
    for j in range(1, 15):
        for D in (0, 2, depth(j)):
            brute = Counter()
            for word in range(2**j):
                if all(survives(t, (word % 2**t).bit_count(), D) for t in range(1, j+1)):
                    brute[word.bit_count()] += 1
                direct += 1
            assert paths(j, D) == [brute[s] for s in range(j+1)]
    rows = []
    for j in (24, 32, 64, 128, 256, 512, 1024, 2048):
        D = depth(j)
        row = paths(j, D)
        m = next(i for i in range(j+1) if high(j, i))
        total = sum(comb(j, s) for s in range(m, j+1))
        count = sum(row[m:])
        assert 0 < count <= total
        for s in (m, m+1, j):
            assert row[s] <= outer_thirds(j, D, s) <= comb(j, s)
        rows.append(dict(j=j, D=D, threshold=m, high_words=total, both=count))
    # High endpoint alone does not prevent an earlier deep drop.
    assert high(128, 98) and not survives(30, 0, depth(128))
    return direct, rows


def segments():
    # Start from an integer numerator, stopping before any repeated input.
    stats = Counter()
    for q in (1, 3, 5, 11, 31):
        for seed in range(-64, 65):
            x, values, seen = seed, [], set()
            while x not in seen and len(values) < 256:
                values.append(x)
                seen.add(x)
                x = scalar(x, q)
            stats['segments'] += 1
            for j in range(2, 21):
                # Small D stresses the path restriction at short lengths.
                D = min(j-1, 2)
                bound = q*2**j
                small = sum(abs(x) < bound//2 for x in values)
                deep = sum(abs(x) < bound//2**D for x in values)
                classified = Counter()
                for i, x in enumerate(values):
                    if abs(x) >= bound:
                        continue
                    if i+j >= len(values):
                        classified['terminal'] += 1
                        continue
                    s = sum(v % 2 for v in values[i:i+j])
                    if not high(j, s):
                        assert abs(values[i+j]) < bound//2
                        classified['small'] += 1
                    elif any(abs(v) < bound//2**D for v in values[i+1:i+j+1]):
                        classified['drop'] += 1
                    else:
                        for t in range(1, j+1):
                            assert survives(t, sum(v % 2 for v in values[i:i+t]), D)
                        classified['survivors'] += 1
                assert classified['terminal'] <= j and classified['small'] <= small
                assert classified['drop'] <= j*deep
                assert classified['survivors'] <= 2*q*sum(
                    c for s, c in enumerate(paths(j, D)) if high(j, s))
                stats.update(classified)
    return stats


if __name__ == '__main__':
    direct, rows = test_paths()
    print(json.dumps(dict(brute=direct, segments=segments(), paths=rows), indent=2))
