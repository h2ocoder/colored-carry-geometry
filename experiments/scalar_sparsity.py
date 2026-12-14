"""Exact tests of the parity weights, reciprocal estimate and affine distortion."""
from fractions import Fraction
from math import comb
from collections import Counter
import json

from complement_prefix import scalar


def boxes():
    starts = 0
    boxes = []
    for h in range(4):
        k = 5*h
        for q in (1, 3, 5):
            X = q*32**h
            words = Counter()
            light, heavy = set(), 0
            for x in range(-X, X):
                z, word = x, 0
                for i in range(k):
                    word |= (z % 2) << i
                    z = scalar(z, q)
                words[word] += 1
                s = word.bit_count()
                assert 2**k*abs(z)+q <= 3**s*(abs(x)+2**k*q)
                if s <= 3*h:
                    assert abs(z) < 2*q*27**h
                    light.add(z)
                else:
                    heavy += 1
                    assert 3**s*2**(k-s) >= 108**h
            assert len(words) == 2**k and set(words.values()) == {2*q}
            assert sum(v*3**w.bit_count()*2**(k-w.bit_count())
                       for w, v in words.items()) == 2*q*5**k
            assert len(light) <= 4*q*27**h and heavy <= 2*q*29**h
            boxes.append([q, h, len(light), heavy])
            starts += 2*X
    # Nonvacuous scales checked by exact binomial counts, without enumerating 2^k.
    for h in range(1, 101):
        heavy = 2*sum(comb(5*h, j) for j in range(3*h+1, 5*h+1))
        assert heavy*108**h <= 2*5**(5*h)
        assert heavy <= 2*29**h
        if h >= 10:
            assert 4*27**h+2*29**h+5*h < 2*32**h-1
    return dict(starts=starts, by_box_q_h_light_images_heavy_inputs=boxes, binomial_scales=100)


def segments():
    stats = Counter()
    for q in (1, 3, 5, 7, 9, 11, 13, 23, 31):
        for x in range(-128, 129):
            seen = set()
            z, s, cost, harmonic, corr = x, 0, Fraction(), Fraction(), Fraction(1)
            for i in range(192):
                if z in seen:
                    stats['repeats'] += 1
                    break
                seen.add(z)
                w = max(q, abs(z))
                if abs(z) >= q:
                    harmonic += Fraction(1, abs(z))
                cost += Fraction(q, w)
                corr *= Fraction(w+q, w)
                s += z % 2
                z = scalar(z, q)
                # Check the intermediate product, far smaller than the global constant.
                assert 2**(i+1)*max(q, abs(z)) <= 3**s*max(q, abs(x))*corr
                assert corr <= 2**(int(2*cost)+1)
                stats['distinct_prefixes'] += 1
            else:
                stats['capped'] += 1
            assert harmonic <= 1824 and cost <= 1826*q
            assert len(seen) == 0 or all(
                sum(abs(v) < q*32**h for v in seen) <= 4*q*27**h+2*q*29**h+5*h
                for h in range(5))
            stats['starts'] += 1
    # No extension to repeated positive inputs, even though the endpoint stays bounded.
    assert scalar(scalar(1, 1), 1) == 1
    assert 4**10000 > 2**3653*3**10000
    # Clamping is important for rational trajectories that pass through zero.
    assert scalar(-1, 3) == 0
    return stats


if __name__ == '__main__':
    print(json.dumps(dict(boxes=boxes(), segments=segments()), indent=2))
