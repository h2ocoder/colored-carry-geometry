"""Exact checks of noncontiguous positive carry partition certificates."""
import itertools
import random
from collections import Counter
from math import gcd

def carry_weights(w):
    s = sum(w)
    out = []
    for i, b in enumerate(w):
        s -= b
        out.append(2**i * 3**s)
    return out

def factors(x):
    p = 5
    while p*p <= x:
        if x % p == 0:
            d = 0
            while x % p == 0:
                x //= p
                d += 1
            yield p, d
        p += 2
    if x > 1:
        yield x, 1

def vp(x, p):
    v = 0
    while x % p == 0:
        x //= p
        v += 1
    return v

def words():
    for n in range(2, 15):
        for w in itertools.product((0,1), repeat=n):
            if w != min(w[i:]+w[:i] for i in range(n)):
                continue
            if any(w == w[i:]+w[:i] for i in range(1,n)):
                continue
            if 2**n > 3**sum(w):
                yield w
    rng = random.Random(20261215)
    for n in (20, 32, 48, 64, 100, 160):
        for _ in range(80):
            w = tuple(rng.randrange(2) for _ in range(n))
            if 2**n > 3**sum(w):
                yield w

def prime_components(D, n):
    if n <= 20:
        yield from factors(D)
    else:
        # Only small prime factors, as factoring arbitrary D is not needed.
        for p in range(5, 20001, 2):
            if D % p == 0 and all(p % j for j in range(3,int(p**.5)+1,2)):
                yield p, vp(D,p)

def reach(weights, M):
    mask = (1 << M)-1
    z = 1
    for x in weights:
        t = x % M
        z |= ((z << t) | (z >> (M-t))) & mask
    return z

def contiguous(c, M):
    V = sum(c) % M
    seen = set()
    z = 0
    for x in c:
        if z in seen or (z-V)%M in seen:
            return True
        seen.add(z)
        z = (z+x)%M
    return False

def capacity(w, c, p, M):
    n = len(w)
    best = 1
    # Exact best among fixed block sizes; omit unsafe blocks.
    for r in range(1, min(n-2, p.bit_length())+1):
        cap = 1
        selected = []
        for i in range(1,n-1,r):
            b = w[i:min(i+r,n-1)]
            local = carry_weights(b)
            if sum(local) < p:
                assert len(set(sum(x for x, take in zip(local, mask) if take)
                               for mask in itertools.product((0,1), repeat=len(b)))) == 2**len(b)
                cap += 2**len(b)-1
                selected.extend(c[i:i+len(b)])
        if cap > best:
            best = cap
        if cap >= M:
            assert reach(selected, M).bit_count() == M
            break
    return best

def main():
    counts = Counter()
    largest = None
    for w in words():
        n = len(w)
        D = 2**n - 3**sum(w)
        c = carry_weights(w)
        C = sum(c)
        # Independently compose x and Z carries.
        B = Z = 0
        for i,b in enumerate(w):
            B = 3**b*B + 2**i*b
            Z = 3**b*Z + 2**i
        assert C == Z == 2*B+D
        counts['words'] += 1
        for p,d in prime_components(D,n):
            g = min(vp(C,p),d)
            if g == d:
                continue
            M = p**(g+1)
            if M > 20000: 
                continue
            counts['components'] += 1
            counts['partial_cancellation'] += g>0
            arc = contiguous(c,M)
            noncontig = bool((reach(c[1:-1],M) >> (-c[0]%M)) & 1)
            counts['arc'] += arc
            counts['reserved_partition'] += noncontig
            if noncontig and not arc:
                counts['new_partition'] += 1
                if largest is None or p > largest[0]:
                    largest = (p,n,''.join(map(str,w)),M)
            cap = capacity(w,c,p,M)
            if cap >= M:
                counts['block_guarantee'] += 1
                counts['block_beyond_arc'] += not arc
                assert noncontig
            if p <= n+1 and g == 0:
                assert arc
    w = (0,0,0,1,1)
    c = carry_weights(w)
    assert c == [9,18,36,24,16]
    assert not contiguous(c,23)
    assert sum(c[i] for i in (0,2,3)) == 69
    assert sum(c[i] for i in (1,4)) == 34
    print(dict(counts))
    print('largest new witness (p, n, word, M):', largest)
    print('all checks passed')
if __name__ == '__main__':
    main()
