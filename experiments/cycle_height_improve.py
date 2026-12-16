"""Exact certificate for research/Cycle-height-improve.md. Python 3.10+."""
from bisect import bisect_right
from fractions import Fraction as F
from functools import cache
from itertools import product

from cycle_product_band import P, Q, log_bounds
from cycle_phase_pair import preliminary, words

BITS = 120
DEN = 1000
FUTURE = 120
TRIM = 10**6


def ranges():
    """Endpoints (lower bound for s, strict upper bound for m)."""
    x, y = log_bounds(5, 600)
    z, w = log_bounds(3, 600)
    lo, hi = F(x, w), F(y, z)
    p, q, a, b = 0, 1, 1, 1
    while True:
        assert a*q-b*p == 1 and F(p,q) < lo < hi < F(a,b)
        final = q+b > 1 << BITS
        middle = F(a+p, b+q)
        if final or middle > hi:
            cap = 1 + int(F(348*b, 1000*(a-hi*b)))
            if cap > 1 << 71:
                yield b, cap
            if final:
                return
            a, b = a+p, b+q
        else:
            assert middle < lo
            p, q = a+p, b+q


@cache
def cells(n):
    """Trimmed arcs with fixed n-block past and counts of possible losses."""
    # For each j the shortest circular span of j+1 consecutive shifts.
    m = n + FUTURE + 2
    shifts = sorted(i*Q % P for i in range(m))
    doubled = shifts + [t+P for t in shifts]
    spans = [min(doubled[i+j]-doubled[i] for i in range(m)) for j in range(m)]
    assert spans == sorted(spans)
    cuts = sorted([i*Q % P for i in range(-n,1)] + [P])
    result = []
    for start, end in zip(cuts, cuts[1:]):
        lo, hi = start+TRIM, end-TRIM
        width = hi-lo
        if 50000*width <= P:
            continue
        losses = bisect_right(spans, width+2*TRIM)
        count = (lo+n*Q)//P
        distinct = words(n, count)
        volume = DEN*(50000*width-P)-50000*Q*losses
        if volume > 0:
            result.append((lo, hi, count, distinct, volume))
    return result


def choose(lower, cap):
    """One arc per denominator range. No floating point search."""
    best = None
    for n in range(1, min(128, lower.bit_length())+1):
        for lo, hi, count, distinct, volume in cells(n):
            if distinct*Q*50000*DEN >= lower*volume:
                continue
            diameter = (hi-lo)*812*cap*(2*P+hi)//(2000*P*P)
            item = (diameter//3**count, n, lo, hi, count)
            if best is None or item < best:
                best = item
    assert best is not None
    return best


def templates(lo, hi):
    """All possible block-length patterns over the forward arc."""
    # The right endpoint P is not a phase. A threshold is assigned to
    # its right-hand arc because S_j is a ceiling of j Q/P - theta.
    left, right = lo-TRIM, hi+TRIM
    cuts = {left}
    for i in range(1,FUTURE+2):
        value = i*Q % P
        if left < value <= right:
            cuts.add(value)
    for point in sorted(cuts):
        counts = [-((point-i*Q)//P) for i in range(FUTURE+2)]
        lengths = [1+b-a for a,b in zip(counts,counts[1:])]
        assert set(lengths) <= {2,3}
        yield lengths, counts


def offsets(i,j):
    # Equal lengths consume one block. Different lengths consume a
    # length-two block and a length-three block in their respective order.
    C = {2:(1,2), 3:(5,7,10)}
    if i == j:
        return C[i]
    return [3**(j-1)*c + (1 << i)*d for c in C[i] for d in C[j]]


@cache
def transitions(i,j):
    length = i if i == j else 5
    factor = 3**(length-(1 if i == j else 2))
    diff = {a-b for a in offsets(i,j) for b in offsets(j,i)}
    modulus = 1 << length
    allowed = [tuple(c for c in diff if (u+c)%modulus == 0)
               for u in range(modulus)]
    return factor, length, modulus-1, allowed


def schedule(lo,hi):
    """Each bit of a mask represents one ordered pair of templates."""
    patterns = list(templates(lo,hi))
    orders = list(product(patterns, repeat=2))
    masks = []
    for i in range(FUTURE):
        flags = {}
        for k,((a,A),(b,B)) in enumerate(orders):
            if A[i] != B[i]:
                # This cut is skipped by the previous two-block update.
                assert i and (a[i-1],b[i-1]) == (b[i],a[i])
                continue
            if a[i] != b[i]:
                assert (a[i+1],b[i+1]) == (b[i],a[i])
                assert A[i+2] == B[i+2]
            key = a[i],b[i]
            flags[key] = flags.get(key,0) | (1 << k)
        masks.append([(mask, transitions(*key)) for key,mask in flags.items()])
    return (1 << len(orders))-1, masks


def exclude(top,n,lo,hi,count):
    """Rule out every positive candidate for the difference at the cut."""
    assert 1 <= n <= 128 and count == (lo+n*Q)//P
    start, layers = schedule(lo,hi)
    stride = 3**count
    longest = 0
    for k in range(1, top+1):
        current, pending = {k*stride:start}, {}
        for i, rows in enumerate(layers):
            if not current and not pending:
                break
            longest = max(longest, i+1)
            active, later = pending, {}
            for d,mask in current.items():
                for group,(factor,length,bits,allowed) in rows:
                    keep = mask & group
                    if keep:
                        r = factor*d
                        dest = later if length == 5 else active
                        for c in allowed[r & bits]:
                            delta = (r+c) >> length
                            if delta:
                                dest[delta] = dest.get(delta,0) | keep
            current, pending = active, later
        assert not current and not pending, (k,top,n,lo,hi,count)
    return longest


def grid():
    # Odd visits track translation by beta modulo one.
    u,v = log_bounds(5,600)
    x,y = log_bounds(3,600)
    a,b = 31421748,53715833
    assert F(a,b).denominator == b
    assert F(a,b) < F(u,y) < F(v,x) < F(a,b)+F(1,10**16)
    error = b*(F(1,10**16)+F(1,1 << 72))
    assert F(277,400000)*F(1000,693)+2*error+F(1,b) < F(1,DEN)


def check():
    preliminary()
    grid()
    assert FUTURE+1 <= 128
    # Combined signed range is contained in [-128,128].
    assert all(2*TRIM < i*Q % P < P-2*TRIM for i in range(1,257))
    assert 128*(F(Q,P*(P+1)) + F(2,1 << 71)) < F(TRIM,P)
    assert 4*TRIM < P
    total = maximum = peak = 0
    for number,(lower,cap) in enumerate(ranges(),1):
        params = choose(lower,cap)
        total += params[0]
        maximum = max(maximum, params[0])
        peak = max(peak, exclude(*params))
    print('Intervals', number, 'differences', total,
          'largest count', maximum, 'maximum layer', peak)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
