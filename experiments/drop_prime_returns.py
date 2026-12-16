"""Prime 23 and 83 reset gaps and complete offset coverage. Python 3.10+."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from drop_phase_lock import A, G, O, R, Z, affine, intervals

M = 23 * 83
MU = 3**10 * pow(2, -13, M) % M
V = 9 * pow(8, -1, M) % M


@lru_cache(None)
def sign(a, b):
    # Sign of a+b/rho. Multiply by rho*g to obtain (12a+b)g-2a.
    c = 12*a + b
    if c < 0:
        return -sign(-a, -b)
    if not c:
        return (a < 0) - (a > 0)
    # 9**c cannot be a power of two.
    return 1 if (9**c).bit_length()-1 >= 3*c+2*a else -1


def less(x, y):
    return sign(x[0]-y[0], x[1]-y[1]) < 0


def first_returns(order, last, expected):
    # Endpoints are pairs (a,b) meaning a+b/rho.
    zero, one = (0, 0), (1, 0)
    pending = [(zero, one)]
    found = []
    for k in range(1, last+1):
        # Successive low starts are 4 or 5 pairs apart.
        for j in range(4*k, 5*k+1):
            if (22*j - 3*k) % order:
                continue
            left, right = (j, -k), (j+1, -k)
            rest = []
            for a, b in pending:
                lo = left if less(a, left) else a
                hi = right if less(right, b) else b
                if not less(lo, hi):
                    rest.append((a, b))
                    continue
                found.append((lo, hi, k, j))
                if less(a, lo):
                    rest.append((a, lo))
                if less(hi, b):
                    rest.append((hi, b))
            pending = rest
        if not pending:
            break
    assert not pending and len(found) == len(expected)
    endpoint = zero
    for k, j, upper in expected:
        assert (endpoint, upper, k, j) in found and less(endpoint, upper)
        endpoint = upper
    assert endpoint == one
    print('order', order, 'first returns (resets,pairs)', [(k,j) for k,j,_ in expected])


def gaps():
    assert M == 2**12-3**7 == 1909
    assert [x for x in range(2,84) if all(x % i for i in range(2,x))][22] == 83
    for p, order in ((23, 11), (83, 82), (M, 902)):
        assert next(t for t in range(1, order+1) if pow(2,t,p)==1) == order
    assert G[4]**8 < R < G[4]**10
    first_returns(11, 11, [(11,47,(48,-11)), (11,48,(1,0))])
    first_returns(82, 192, [(70,304,(305,-70)), (192,835,(531,-122)),
                            (122,531,(1,0))])
    first_returns(902, 1276, [(682,2963,(2964,-682)), (1276,5545,(2582,-594)),
                              (594,2582,(1,0))])


def flank_check():
    for b in (3,4):
        for c in (3,4):
            maps = []
            for u,v in ((1,2),(2,1)):
                l = affine(O+A*u+O+A*v)
                r = affine(A*(c-v)+Z+A*(b-u)+Z)
                maps.append((l,r))
            (l,r),(ll,rr) = maps
            assert l[:2] == ll[:2] == (2**13,3**10)
            assert r[:2] == rr[:2] == (2**(3*(b+c)+1),9**(b+c-1))
            assert (ll[2]-l[2])*64 == 45*l[0]
            assert (r[2]-rr[2])*64*3**(2*c+1) == 45*2**(3*c+3)*r[1]


def reachable(word, T, modulus=M, gap=0, projector=1):
    # Bit i means the normalized change i is reachable. When two
    # hits differ, only the outer prime sees the first gap switches.
    slope = pow(2, -pow(7, -1, 902)*T, M)
    bits = P = 1
    mask = (1 << modulus)-1
    for j, (b, c) in enumerate(zip(word[::2], word[1::2]), 1):
        P = P * pow(V, b+c+4, M) * pow(4, -1, M) % M
        kap = pow(2, 3*c+3, M) * pow(3, -2*c-1, M) % M
        d = (slope - kap*P) * pow(MU, -j, M)
        d = d * (projector if j <= gap else 1) % modulus
        bits |= ((bits << d) | (bits >> (modulus-d))) & mask
        if bits == mask:
            break
    return j, bits.bit_count()


def coverage(n, upper, step, expected):
    times = Counter()
    words = list(intervals(2*n, 1, upper))
    for word, lo, hi in words:
        assert lo < hi
        for T in range(0, 902, step):
            j, size = reachable(word, T)
            assert size == M
            times[j] += 1
    assert times == expected
    print(len(words),'words,',sum(times.values()),'cases; first full coverage',dict(sorted(times.items())))


def clusters():
    low = G[4]**2
    for p, order in ((23, 11), (83, 82)):
        # Singleton: T=0 has the required slope 1 modulo p.
        for word, lo, hi in intervals(28, 1, low):
            assert reachable(word, 0, modulus=p)[1] == p
        other = M//p
        projector = other * pow(other, -1, p)
        assert projector % p == 1 and projector % other == 0
        cases = Counter()
        for gap in range(14):
            for word, lo, hi in intervals(2*(gap+14), 1, low):
                P = 1
                for b in word[:2*gap]:
                    P *= G[b]
                # Both marks must be low in the same open interval.
                if max(lo, P) >= min(hi, P*low):
                    continue
                wraps = sum(b == 3 for b in word[:2*gap])
                # T at the outer mark must hit p. Updated T hits other.
                T, = (t for t in range(0, 902, order)
                      if (t+22*gap-3*wraps) % (902//order) == 0)
                assert reachable(word, T, gap=gap, projector=projector)[1] == M
                cases[gap] += 1
        assert cases == {0:8, 4:7, 5:3, 8:4, 9:8, 13:13}
        print('outer prime', p, 'full two-mark coverage at 14 pairs', dict(cases))

    # A joint low hit where 13 pairs with the tail fixed do not suffice.
    i, q = 2201, 12953
    slope = Fraction(9**q, 2**(3*q+i))
    assert 1 < slope < low < R and (7*i-3*q) % 902 == 0
    word, = (w for w, lo, hi in intervals(26, 1, low) if lo < slope < hi)
    assert reachable(word, 0) == (13, 1887)
    print('joint low hit at', i, ': 1887 of 1909 residues after 13 pairs')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    gaps()
    flank_check()
    coverage(15,G[4]**2,11,{13:29,14:495,15:132})
    coverage(16,G[4]**2,82,{13:3,14:72,15:11,16:2})
    coverage(17,R,1,{13:1140,14:24507,15:5709,16:211,17:3})
    clusters()
