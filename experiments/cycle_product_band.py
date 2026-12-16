"""Exact arithmetic for research/Cycle-product-band.md.

Run with Python 3.9 or later and assertions enabled. Intermediate
large integers need no printing. The only specification of the
continued fractions and of the word counts is given below.
"""
from fractions import Fraction as F
from math import gcd

Q = 1 << 40
P = 643173071355
assert gcd(P, Q) == 1
WIDTH = 2*Q+(1 << 20)
TYPES = (11, 19, 27)


def log_bounds(x, bits):
    """Bounds for 2^(bits-1) log((x+1)/(x-1)), natural log."""
    numerator = 1 << bits
    lower = 0
    for i in range(bits):
        term = numerator//((2*i+1)*x)
        if not term:
            return lower, lower+i+2
        lower += term
        numerator //= x*x
    raise AssertionError("no termination")


def continued_fraction():
    bits = 2*16384+64
    a, b = log_bounds(5, bits)
    c, d = log_bounds(3, bits)
    assert P*d < Q*a < Q*b < (P+1)*c
    assert 12*a > 7*d and 576*b < 337*c
    assert 69*(1 << bits) < 200*c < 200*d < 70*(1 << bits)
    # rho=log_2(3/2) between x/y and z/w, with common CF prefix.
    x, y, z, w = a, d, b, c
    q, qq = 0, 1
    peak, i = 0, 0
    while q <= 1 << 16384:
        u = x//y
        assert u == z//w
        peak = max(peak, u)
        x, y, z, w = w, z-u*w, y, x-u*y
        assert y > 0 and w > 0
        q, qq = u*q+qq, q
        i += 1
    assert peak <= 8228
    assert 3**21000 > 8230*(1 << 32768)
    assert Q > 21000
    assert 2*21000*(F(1, 1 << 36)+F(1, Q)) < F(1, 1 << 20)
    print("CF prefix length", i, "largest partial quotient", peak)


def next_state(state, e, kind):
    """Reject 1,3 (19), or 1,2,1 (27), or 1,2,>=2 (11)."""
    if kind == 19:
        return None if state == 1 and e == 3 else int(e == 1)
    if state == 2 and (e == 1) == (kind == 27):
        return None
    if e == 1:
        return 1
    return 2 if state == 1 and e == 2 else 0


def anchored(width, kind, k):
    """Counts split at the unique minimum of the ideal log path.

    The left table goes backwards from the anchor in automaton
    state h, and only counts paths having initial state zero.
    The right table goes forwards and accepts all final states.
    """
    states = range(2 if kind == 19 else 3)
    edges = [(h, z, e) for h in states for e in (1, 2, 3)
             if (z := next_state(h, e, kind)) is not None]
    Fpaths = {(sign, 0, h, h): 1 for sign in (-1, 1) for h in states}
    left = [[int(h == 0) for h in states]]
    right = [[1 for _ in states]]
    for _ in range(k):
        new = {}
        ll, rr = [0]*len(states), [0]*len(states)
        for (sign, y, h, old), count in Fpaths.items():
            for u, v, e in edges:
                source, dest = (u, v) if sign == 1 else (v, u)
                if source != old:
                    continue
                z = y+sign*(P-Q*(e-1))
                if not 0 <= z < width:
                    continue
                key = (sign, z, h, dest)
                new[key] = new.get(key, 0)+count
                if sign == 1:
                    rr[h] += count
                elif dest == 0:
                    ll[h] += count
        Fpaths = new
        left.append(ll)
        right.append(rr)
        if not new:
            break
    return left, right


def number(data, k):
    left, right = data
    return sum(a*b for j in range(max(0, k+1-len(right)), min(k+1, len(left)))
               for a, b in zip(left[j], right[k-j]))


def large(width, min_bits, kind):
    block = 512
    data = anchored(width, kind, block)
    A = [number(data, i) for i in range(block+1)]
    assert A[block]**2 < 3**block
    for k in range(1, 2*block+1):
        n = A[block]**(k//block)*A[k % block]
        # For k above one block use only the 3^(k-1) condition.
        if k <= block and 2*n < 1 << min_bits:
            continue
        assert 4*8230*n*n < 3**(k-1)
    print("width numerator", width, "avoiding", kind,
          "512-step count bit length", A[-1].bit_length())


def one_sided():
    """Yield upper Stern-Brocot bounds a/b and the next threshold."""
    a1, a2 = log_bounds(5, 600)
    b1, b2 = log_bounds(3, 600)
    lo, hi = F(a1, b2), F(a2, b1)
    p, q, a, b = 0, 1, 1, 1
    while True:
        assert a*q-b*p == 1 and F(p, q) < lo < hi < F(a, b)
        if q+b > 1 << 130:
            yield a, b, q+b, hi
            break
        mid = F(a+p, b+q)
        if mid > hi:
            yield a, b, q+b, hi
            a, b = a+p, b+q
        else:
            assert mid < lo
            p, q = a+p, b+q


def multiplicity_bound(k, cap, kind):
    delta = 5*Q*3**k//(7*cap)
    assert delta > 0
    total = 0
    for width in range(WIDTH, 0, -delta):
        n = number(anchored(width, kind, k), k)
        if n == 0:
            break
        total += n
    return total


def small():
    assert 2*12*P > 14*Q
    assert 2*17**12 > 18**12
    assert 64**48 > 2*63**48
    assert F(64, 63)*sum(F(17, 18)**j for j in range(12))/12 < F(76, 100)
    assert F(76, 207) < F(3, 8)
    tested, peak = 0, F(0)
    for a, b, end, hi in one_sided():
        m0 = F(3*b, 8*(a-hi*b))
        cap = m0.numerator//m0.denominator+1
        if b < 1 << 36:
            assert cap < 1 << 71
        if end <= 1 << 36:
            continue
        lower = max(b, 1 << 36)
        k = 1
        while 3**(k+1) <= cap:
            k += 1
        assert 3 <= k <= 21000
        for kind in TYPES:
            n = multiplicity_bound(k, cap, kind)
            if 100*n > 97*lower:
                n = multiplicity_bound(k-1, cap, kind)
            assert 100*n <= 97*lower
            peak = max(peak, F(n, lower))
            tested += 1
    print("small interval/type checks", tested, "largest count fraction", peak)


def localized(kind, cutoff):
    # All fractional intercept cells for up to 256 consecutive positions.
    block = 256
    cells = {(b-j*P) % Q for b in (0, WIDTH, cutoff) for j in range(block)}
    A = [1]+[0]*block
    for t in cells:
        levels = (WIDTH-1-t)//Q+1
        paths = {(z, 0): 1 for z in range(levels)}
        for j in range(1, block+1):
            A[j] = max(A[j], sum(paths.values()))
            a = 1+(t+P)//Q
            v = (t+P) % Q
            new = {}
            for (z, state), n in paths.items():
                for y in range((WIDTH-1-v)//Q+1):
                    e = a+z-y
                    if not 1 <= e <= 3:
                        continue
                    dest = next_state(state, e, kind)
                    if dest is None:
                        continue
                    if e == 1 and z*Q+t >= cutoff:
                        dest = 0
                    key = (y, dest)
                    new[key] = new.get(key, 0)+n
            t = v
            paths = new
    assert 4*A[block]**2 < 3**block
    for length in range(2, 4*block):
        k = length-1
        n = 3*length*A[block]**(length//block)*A[length % block]
        if length < 3*block and 2*n < 1 << 512:
            continue
        assert 4*8230*n*n < 3**(k-1)
    print("low band avoiding", kind, "256-position count", A[block])


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    continued_fraction()
    for kind in TYPES:
        large(WIDTH, 130, kind)
        large(2*(P+1)+Q+(1 << 20), 350, kind)  # log2(9/2)=1+2*rho
    small()
    for kind, cut in ((27, Q//2), (11, 7*Q//8), (19, 5*Q//4)):
        localized(kind, cut)
