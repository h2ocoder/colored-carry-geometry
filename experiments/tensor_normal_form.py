"""Finite structural checks for Tensor-normal-form.md. Python 3, no packages.

All assertions use integers. The spectral and limiting theorems are paper
inputs beyond this script. Run with assertions enabled.
"""
from collections import Counter, defaultdict
from itertools import product
from math import factorial
from random import Random


def partitions(n, floor=1):
    if not n:
        yield ()
        return
    for k in range(floor, n+1):
        for tail in partitions(n-k, k):
            yield (k,) + tail


def chunks(profile):
    """Construct the local maps from shared chunk index and an AB wire."""
    v, m = sum(profile), len(profile)
    t = (v+m-1)//m
    owner, row = {}, {}
    for w,r in enumerate(profile):
        for lo in range(0,r,t):
            c = len(owner)
            owner[c] = w
            for j in range(min(t,r-lo)):
                row[c,j] = w, lo+j
    assert len(owner) <= 2*m and t*m <= 2*v
    # Send each unused A/B coordinate to zero.
    output = Counter((row[c,j],row[c,j],owner[c])
                     for c in owner for j in range(t) if (c,j) in row)
    assert output == Counter(((w,j),(w,j),w)
                             for w,r in enumerate(profile) for j in range(r))


def trim(profile, rng):
    """Energy assigned to entire A-row slabs, threshold tau=1/2, scale 16."""
    energy = [[rng.randrange(8) for _ in range(r)] for r in profile]
    error = sum(map(sum,energy))
    v = sum(profile)
    if error >= 4*v:
        return False
    buckets = defaultdict(list)
    for r, rows in zip(profile,energy):
        if sum(rows) <= 4*r:
            t = 1 << (r.bit_length()-1)
            buckets[t].append(rows)
    kept = sum(len(rows) for blocks in buckets.values() for rows in blocks)
    assert 4*(v-kept) <= error
    # Maximize k*t^(2/3) by cubing the objective.
    t = max(buckets,key=lambda a:len(buckets[a])**3*a*a)
    k = len(buckets[t])
    assert sum(sum(sorted(rows)[:t]) for rows in buckets[t]) <= 4*t*k
    assert all(len(blocks)**3*max(map(len,blocks))**2 < 4*k**3*t**2
               for blocks in buckets.values())
    return True


def triangle(b,d):
    """Check all possible surviving triples, including off-diagonal terms."""
    layer = defaultdict(list)
    for digits in product(range(b),repeat=d):
        u = sum(x*(2*b)**i for i,x in enumerate(digits))
        layer[sum(x*x for x in digits)].append(u)
    S = set(max(layer.values(),key=len))
    N = (2*b)**d
    assert len(S)*(1+d*(b-1)**2) >= b**d
    output = Counter()
    for x in range(N):
        for s in S:
            y = x+s
            for t in S:
                z = y+t
                if (z-x)%2 or (z-x)//2 not in S:
                    continue
                assert max(x,y,z)<3*N
                output[(x,y-x),(2*y-z,z-y),(x,(z-x)//2)] += 1
    assert output == Counter(((x,s),(x,s),(x,s)) for x in range(N) for s in S)
    return len(output)


def check_types(profile,n):
    """Check multiplicities by direct tensor-product enumeration."""
    m = len(profile)
    labels = [w for w,r in enumerate(profile) for _ in range(r)]
    fibers = Counter(product(labels,repeat=n))
    sizes = defaultdict(list)
    for word,r in fibers.items():
        sizes[tuple(word.count(i) for i in range(m))].append(r)
    total = 0
    for u,family in sizes.items():
        k,t = factorial(n),1
        for mult,r in zip(u,profile):
            k //= factorial(mult)
            t *= r**mult
        assert len(family)==k and set(family)=={t}
        total += k*t
    assert total==sum(profile)**n
    return len(sizes)


def eligibility(seed):
    xs, seen = [],set()
    while seed not in seen:
        seen.add(seed)
        xs.append(seed)
        seed = (3*seed+1)//2 if seed%2 else seed//2
    n = len(xs)
    a = [x%2 for x in xs]
    total = positive = selected = 0
    for h in (8,32,128,512,2048):
        ell = (h-1).bit_length()
        s = 0
        while 3**s < h:
            s += 1
        q = ell+2*s
        for d in (q,2*q,3*q,4*q):
            if d+ell > n:
                continue
            v0 = sum(x<=h for x in xs)
            bound = v0-d-ell-min(q*((n+d)//(d+1)),n-v0,q*((n-v0)//(d-q+1)))
            eligible = [i for i in range(d,n-ell+1)
                        if xs[i]<=h and sum(a[i-d:i])>=s]
            assert len(eligible) >= bound
            assert len({tuple(a[i-d:i]) for i in eligible}) == len(eligible)
            assert len({tuple(a[i:i+ell]) for i in eligible}) == len(eligible)
            total += 1
            positive += (bound>0)
            selected += len(eligible)
    return total,positive,selected


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    rng = Random(20261215)
    counted = trimmed = 0
    for v in range(1,25):
        for profile in partitions(v):
            chunks(profile)
            counted += 1
            trimmed += trim(profile,rng)
    print("Profiles, nonvacuous trims:",counted,trimmed)
    print("Triangle diagonal entries:",sum(triangle(*pair) for pair in
                                         [(2,2),(2,3),(2,4),(3,2),(3,3),(4,2)]))
    print("Tensor types:",sum(check_types(profile,n) for n in range(1,7)
                              for profile in [(1,1,2),(1,2,3),(1,1,1,5),(2,2,2,2)]))
    checks = [eligibility(x) for x in range(1,5001)]
    print("Eligibility bounds, positive bounds, eligible rows:",*map(sum,zip(*checks)))

