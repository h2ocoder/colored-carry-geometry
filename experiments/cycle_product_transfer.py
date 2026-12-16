"""Exact checks for research/Cycle-product-transfer.md. Run from the project root."""
from itertools import product
from cycle_product_band import Q, P, WIDTH, continued_fraction, log_bounds, number

PATTERNS = (
    ((1, 2, 1, 1),),
    tuple((2, 1, 2, 1, e) for e in (2, 3)),
    tuple((p, 1, 2, 1, e) for e in (2, 3) for p in (1, 3)),
)


def automaton(patterns):
    """Avoid the listed words. States are proper prefixes, empty first."""
    states = sorted({w[:j] for w in patterns for j in range(len(w))})
    edges = {}
    for h, word in enumerate(states):
        for e in (1, 2, 3):
            w = word+(e,)
            if any(w[-len(v):] == v for v in patterns):
                continue
            z = max((v for v in states if not v or w[-len(v):] == v), key=len)
            i = states.index(z)
            d = P-Q*(e-1)
            edges.setdefault((1, h), []).append((i, d))
            edges.setdefault((-1, i), []).append((h, -d))
    return range(len(states)), edges


def anchored(patterns, k, width):
    """Count avoiding paths split at the unique minimum of the ideal log path."""
    states, edges = automaton(patterns)
    paths = {(sign, 0, h, h): 1 for sign in (-1, 1) for h in states}
    left, right = [[int(h == 0) for h in states]], [[1 for _ in states]]
    for _ in range(k):
        new = {}
        ll, rr = [0]*len(states), [0]*len(states)
        for (sign, y, h, old), count in paths.items():
            for dest, d in edges.get((sign, old), []):
                z = y+d
                if not 0 <= z < width:
                    continue
                key = (sign, z, h, dest)
                new[key] = new.get(key, 0)+count
                if sign == 1:
                    rr[h] += count
                elif dest == 0:
                    ll[h] += count
        paths = new
        left.append(ll)
        right.append(rr)
    return left, right


# First word realizes low binary lift, all others the high lift.
WORDS = {27: ((1, 2, 1, 1), (1, 2, 1, 2), (1, 2, 1, 3)),
         11: ((1, 2, 3), (1, 2, 2)),
         19: ((1, 3, 1), (1, 3, 2), (1, 3, 3))}


def forbidden(A, B, C):
    limits = {27: A, 11: B, 19: C}
    return tuple((p,)+w for z, ws in WORDS.items() for j, w in enumerate(ws)
                 for p in (1, 2, 3) if 2*(p % 2)+int(j > 0) not in limits[z])


def cases():
    for i, j in product((0, 2), repeat=2):
        yield {i, i+1}, {j, j+1}, {2-j, 3-j}
    for h, i, b in product((2, 3), (0, 1), range(4)):
        yield {i, i ^ h}, {b}, {b ^ h ^ 1}


def verify_classes():
    # Inverse lifts of the codes 0,1,2,3 for each residue mod 32.
    lift = {z: {(x // 32) % 2 + 2*int(x % 3 == 2): x
                for x in range(z, 192, 32) if x % 3} for z in WORDS}
    for a, b, c, d in product(range(4), repeat=4):
        for r, offset in ((27, 0), (11, 1)):
            u, v, w, z = lift[r][a], lift[r][b], lift[11][c], lift[19][d]
            assert ((u*v*w-z) % 192 == 0) == (a ^ b ^ c ^ d == offset)
    # Independent finite-set check of the list of obstructions.
    sets = [{i for i in range(4) if mask & (1 << i)} for mask in range(1, 16)]
    bad = list(cases())
    for A, B, C in product(sets, repeat=3):
        if not any(A <= X and B <= Y and C <= Z for X, Y, Z in bad[:4]):
            assert any((a ^ b ^ c ^ d) < 2 for a, b, c, d in product(A, A, B, C))
        if not any(A <= X and B <= Y and C <= Z for X, Y, Z in bad):
            assert any((a ^ b ^ c ^ d) == i for S, i in ((A, 0), (B, 1))
                       for a, b, c, d in product(S, S, B, C))


def small_cf():
    a, b = log_bounds(5, 256)
    c, d = log_bounds(3, 256)
    x, y, z, w = a, d, b, c
    q, qq = 0, 1
    while q <= 1 << 64:
        u = x//y
        assert u == z//w and u <= 55
        x, y, z, w = w, z-u*w, y, x-u*y
        assert y > 0 and w > 0
        q, qq = u*q+qq, q


def check(patterns, width, block, bounds):
    data = anchored(patterns, block, width)
    A = [number(data, k) for k in range(block+1)]
    assert A[-1]**2 < 3**block
    for k in range(1, 2*block+1):
        n = A[-1]**(k//block)*A[k % block]
        for bits, K in bounds:
            assert (k <= block and 2*n < 1 << bits) or 4*K*n*n < 3**(k-1)
    return A[-1].bit_length()


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    continued_fraction()
    small_cf()
    verify_classes()
    pats = [forbidden(*case) for case in cases()]
    for width, bounds in ((WIDTH, [(36, 57), (64, 8230)]),
                          (Q+2*(P+1)+(1 << 20), [(350, 8230)])):
        sizes = [check(p, width, 128, bounds) for p in pats]
        print("width numerator", width, "obstructions", len(sizes),
              "largest 128-step count bit length", max(sizes))
    print("arbitrary-target 768-step count bit lengths",
          [check(p, WIDTH, 768, [(458, 8230)]) for p in PATTERNS])
