"""Finite certificates for Decode-excursions.md. Run from the repo root."""
from fractions import Fraction as F
from itertools import combinations

from drop_elementary_period import small_lcm, large_lcm, continued_fractions
from drop_reset_height import check_height
from gaps_many import data


def margins():
    small_lcm()
    large_lcm()
    continued_fractions()
    check_height()
    C = 6*10**85
    assert F(121,40)*F(13,5) < 8
    assert 16*C*C*14**11 < 2**625
    # With n>=640, Q>=2^n, B<=Q^(1/14), hR<=Q^(1/16).
    assert F(1,14)+F(1,16) < 1
    assert (8*8230)**112 < 2**(640*(112-16-7))
    assert 1-F(12,14)-F(1,16) == F(9,112)
    assert 8192*9 > (625+3)*112
    # n <= 2^(n/16) <= B/16 (the former by induction).
    assert 640**16 <= 2**640 and 641**16 < 2*640**16
    assert 640*(F(1,14)-F(1,16)) >= 5
    # 3^n > 4RQ, using Q < 2^(n+1) and R<=Q^(1/16).
    assert 3**(640*16) > 2**(32+641*17) and 3**16 > 2**17
    assert 2*3*7*27*640**3 < 2**39
    assert F(8*642,7) <= 768
    assert F(1409,8192)+F(1,4) < F(3,7)
    print('all interval, separation and counting margins certified')


def test(word):
    s = len(word)
    A, y, h = data(word)
    N = A[-1]
    A += [v+N for v in A[1:]]
    match = packet = negative = 0
    for ell in range(1,s):
        for P in {A[j+ell]-A[j] for j in range(s)}:
            d = [A[j+ell]-A[j]-P for j in range(s)]
            z = [(y[(j+ell)%s] << max(v,0))-(y[j] << max(-v,0))
                 for j,v in enumerate(d)]
            T = [word[j]+max(-v,0)-max(-d[(j+1)%s],0) for j,v in enumerate(d)]
            assert min(T) > 0 and sum(T) == N and all(z) and any(d)
            for i in range(s):
                if d[i]:
                    continue
                match += 1
                negative += z[i] < 0
                r = next(a for a in range(s) if d[(i+a)%s])
                assert 1 <= r <= abs(z[i]).bit_length()-1
                assert z[i] % (1 << sum((T+T)[i:i+r])) == 0
                # Reassemble exactly from the mismatch list, without
                # propagating through the zero positions at decode time.
                for n in (s, 2*s+1, 2*s+3):
                    j = i+n
                    if d[j%s]:
                        continue
                    M = 3**n
                    suffix = 0
                    history = []
                    for a in range(j-1, i-1, -1):
                        suffix += T[a%s]
                        if d[a%s]:
                            history.append((j-1-a,suffix,d[a%s]))
                    assert suffix == sum(word[v%s] for v in range(i,j))
                    assert suffix == sum(word[(v+ell)%s] for v in range(i,j))
                    assert suffix <= 3*n
                    last = variation = value = 0
                    for t, b, v in history:
                        eps = (1 << max(v,0))-(1 << max(-v,0))
                        value += 3**t * eps * pow(2,-b,M)
                        variation += abs(v-last)
                        last = v
                    assert variation <= 6*n
                    got = h*value % M
                    assert got == z[j%s] % M
                    if 2*abs(z[j%s]) < M:
                        assert got-M*(2*got>M) == z[j%s]
                    packet += 1
    return match, packet, negative


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    margins()
    words = matches = packets = negatives = 0
    for s in range(3,10):
        N = (3**s).bit_length()
        for cuts in combinations(range(1,N), s-1):
            w = tuple(b-a for a,b in zip((0,)+cuts, cuts+(N,)))
            if any(w[i:]+w[:i] <= w for i in range(1,s)):
                continue
            a,b,c = test(w)
            words += 1
            matches += a
            packets += b
            negatives += c
    assert 0 < negatives < matches
    print('primitive words, matches, signed packets, negative matches',
          words, matches, packets, negatives)
