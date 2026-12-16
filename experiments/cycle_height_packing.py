"""Exact window packing for research/Cycle-height-packing.md (Python 3.10+)."""
from fractions import Fraction as F
from functools import cache, lru_cache
from math import isqrt
from bisect import bisect_left, bisect_right
from cycle_product_band import P, Q, continued_fraction, log_bounds
from cycle_product_transfer import anchored, number

W = 1868*Q//1000
ERR = Q >> 20
G = 1 << 64
STEP = (P, P-Q, P-2*Q)
BLOCK = 1024
BITS = 320
DEN = 4000
PAST, FUTURE = 7, 12


def roots():
    # Outward bounds on G times 2^(1/2^j) for j=0,...,40.
    lo = hi = 2*G
    data = []
    for j in range(41):
        data.append((Q >> j, lo, hi))
        lo = isqrt(G*lo)
        hi = isqrt(G*hi)+1
    assert Q == 1 << 40
    return tuple(data)


ROOTS = roots()


@cache
def exp2(y):
    """Bounds on G times 2^(y/Q)."""
    assert 0 <= y < 2*Q
    a = b = G
    for bit, lo, hi in ROOTS:
        if y & bit:
            a = a*lo//G
            b = (b*hi+G-1)//G
    return a, b


def upper_intervals():
    """Stern-Brocot upper approximations up to denominator 2^BITS."""
    x, y = log_bounds(5, 4*BITS)
    z, w = log_bounds(3, 4*BITS)
    lo, hi = F(x,w), F(y,z)
    p, q, a, b = 0, 1, 1, 1
    while True:
        assert a*q-b*p == 1 and F(p,q) < lo < hi < F(a,b)
        final = q+b > 1 << BITS
        middle = F(a+p,b+q)
        if final or middle > hi:
            cap = 1+int(F(3*b, 8*(a-hi*b)))
            if cap >= 1 << 71:
                assert b >= 1 << 36
                j = 1
                while 2*3**j <= 3*cap:
                    j += 1
                assert j < BLOCK
                yield b, cap, j
            if final:
                return
            a, b = a+p, b+q
        else:
            assert middle < lo
            p, q = a+p, b+q


def volumes(n):
    """Upper integrals in units of G for all incoming path lengths <= n."""
    endpoints = sorted({u for i in range(n+1) for t in (0,W)
                        for f in (0,Q) if (u := (i*P+t) % Q + f) <= W})
    assert endpoints[0] == 0 and endpoints[-1] == W
    result = [0]*(n+1)
    for lo, hi in zip(endpoints, endpoints[1:]):
        area = exp2(hi)[1]-exp2(lo)[0]
        positions = {lo+hi: 1}  # twice the midpoint
        for i in range(n+1):
            result[i] += area*sum(positions.values())
            previous = {}
            for x, value in positions.items():
                for delta in STEP:
                    h = x - 2*delta
                    if 0 <= h <= 2*W:
                        previous[h] = previous.get(h,0)+value
            positions = previous
    return result


def forward():
    """End state encoded by (x-1)/2 modulo 2^(FUTURE-1)."""
    for h in range(1 << (FUTURE-1)):
        x = 1+2*h
        z = low = high = 0
        for _ in range(FUTURE):
            if x % 2:
                low = min(low,z)
                high = max(high,z)
                x = (3*x+1)//2
                z += P
            else:
                x //= 2
                z -= Q
        if high-low <= W:
            yield -low, W-high, h


def backward(i=0, z=0, low=0, high=0, E=0, residue=0):
    """Start state encoded modulo 3^PAST by the preceding odd steps."""
    if i == PAST:
        yield -low, W-high, residue
        return
    M = 3**PAST
    for e, delta in enumerate(STEP,1):
        new = z-delta
        a, b = min(low,new), max(high,new)
        if b-a <= W:
            r = (residue + 3**i * pow(2,-(E+e),M)) % M
            yield from backward(i+1,new,a,b,E+e,r)


def slot_masks(rows, modulus):
    """Possible slot indices relative to an occupied first slot."""
    data = list(rows)
    lower = sorted({a for a,b,r in data})
    upper = sorted({b for a,b,r in data})

    @cache
    def labels(i, j):
        return frozenset(r for a,b,r in data if a <= lower[i] and b >= upper[j])

    @lru_cache(maxsize=50000)
    def masks(allowed, n, step):
        if not allowed:
            return frozenset({0})
        flags = set()
        for r in allowed:
            mask = 1
            for pos in range(1,n):
                if (r+pos*step) % modulus in allowed:
                    mask |= 1 << pos
            flags.add(mask)
        return frozenset(flags)

    def run(lo, hi, n, step):
        i, j = bisect_right(lower,hi)-1, bisect_left(upper,lo)
        if i < 0 or j >= len(upper):
            return frozenset({0})
        return masks(labels(i,j),n,step % modulus)
    return run


FWD = slot_masks(forward(), 1 << (FUTURE-1))
BWD = slot_masks(backward(), 3**PAST)


@lru_cache(maxsize=50000)
def overlap(a,b):
    return max((x & y).bit_count() for x in a for y in b)


def packing(cap, length, max_slots):
    power = [3**i for i in range(length+1)]

    @cache
    def solve(i, delta, lo, hi):
        # Interval is at the last state. At the first use [lo-delta,hi-delta].
        span = exp2(hi)[1]-exp2(max(0,lo-2*ERR))[0]
        slots = 1+(span*cap)//(2*G*power[i])
        n = slots-slots//3
        if n <= 1 or i == length:
            return n
        total = 0
        for step in STEP:  # prepend
            d = delta+step
            l, h = max(lo,d), min(hi,d+W)
            if l <= h:
                total += solve(i+1,d,l,h)
                if total >= n:
                    break
        n = min(n,total)
        if n > 1:
            total = 0
            for step in STEP:  # append
                l, h = max(0,lo+step), min(W,hi+step)
                if l <= h:
                    total += solve(i+1,delta+step,l,h)
                    if total >= n:
                        break
            n = min(n,total)
        if n > 1 and slots <= max_slots:
            assert (i*P-delta) % Q == 0
            E = i + (i*P-delta)//Q
            a = FWD(lo,hi,slots,power[i])
            b = BWD(lo-delta,hi-delta,slots,pow(2,E+1,3**PAST))
            n = min(n,overlap(a,b))
        return n

    result = solve(0,0,0,W)
    solve.cache_clear()
    return result


def small(A):
    ranges = list(upper_intervals())
    V = volumes(max(j for b,cap,j in ranges))
    worst = F(0)
    packed = []
    fallback = []
    for b, cap, j in ranges:
        if (j+1)*b < DEN*(b-A[j]):
            continue
        if any((k+1)*b < DEN*(b-A[k]-F(V[k]*cap,2*G*3**k))
               for k in range(j,max(0,j-15),-1)):
            continue
        window = 2*j+PAST+FUTURE+1
        for slots in (8, 36):
            v = packing(cap,j,slots)
            if window*b < DEN*(b-v):
                break
            fallback.append(j)
        print('k', j, 'period floor', b, 'fraction x10000', 1+10000*v//b,
              'mask limit', slots, flush=True)
        assert window*b < DEN*(b-v)
        worst = max(worst,F(v,b))
        packed.append(j)
    print('Intervals, mask checks, retries:', len(ranges),len(packed),len(fallback))
    print('Worst packing fraction:', worst)


def large(A):
    # 2^5 overhead and growth 0.765 per step.
    for i, value in enumerate(A):
        overhead = 5 if i < BLOCK else 0
        assert value**200 <= 1 << (200*overhead+153*i)
        if i and 2*value >= 1 << BITS:
            assert 4*8230*value**2 < 3**(i-1)
    # Sum over sparse exceptions with t <= k/2048.
    assert F(2049,2048)**2048 < 4
    rate = F(153,200)+F(23,2048)
    assert rate < F(777,1000)
    assert 2**1554 < 3**1000
    assert (16*8230)**1000 * (1 << (10000+1554*1025)) < 3**(1024*1000)
    assert F(1,DEN) < min(F(1,2050), F(3,4*2050))


def certify():
    continued_fraction()
    assert 21000*(F(1,Q)+F(1,1 << 72)) < F(ERR,Q)
    assert 20*exp2(W-2*ERR)[0] > 73*G
    assert F(153,200) < 1
    data = anchored(((4,),),BLOCK,W)
    A = [number(data,i) for i in range(BLOCK+1)]
    large(A)
    small(A)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    certify()
