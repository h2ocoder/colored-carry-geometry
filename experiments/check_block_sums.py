"""Check the boundary sum bound and the cost change on two rational families.

Run python3 experiments/check_block_sums.py without -O. Standard library,
Python 3.9+. See research/Block-sums.md and research/Squared-denominators.md.
"""
from fractions import Fraction
from itertools import combinations, product
import json
from math import comb, gcd, lcm

if __package__:
    from .adelic_windows import layers, pivots
    from .block_clock import carry, primitive
    from .opposite_points import blocks
    from .primitive_frequency import sign_block
    from .trace_period_lattice import cycle, factors
else:
    from adelic_windows import layers, pivots
    from block_clock import carry, primitive
    from opposite_points import blocks
    from primitive_frequency import sign_block
    from trace_period_lattice import cycle, factors


def shifts(x):
    return [x[i:] + x[:i] for i in range(len(x))]


def compositions(m, k):
    return comb(m-1, k-1) if m*k else int(m == k)


def count(d, k):
    """Signed coefficient lists of length d, l1 <= k and mass k mod 2."""
    return sum(
        comb(d, i)*comb(d-i, j)*compositions(a+k % 2, i)*compositions(a, j)
        for a in range(k//2 + 1) for i in range(min(d, a+k % 2)+1)
        for j in range(min(a, d-i)+1))


def small_dimensions():
    for k in range(1, 80):
        l = k//2
        t = l+1
        a, b = count(3, k), count(4, k)
        if k % 2:
            assert a == 3*t*t and 3*b == 10*t**3+2*t
        else:
            assert a == 1+3*l*(l+1) and 3*b == 10*l**3+15*l*l+11*l+3
        assert 4*(a-1) >= 3*k*(k+1)
        assert 12*(b-1) >= 5*k*(k+1)**2


def equal_blocks():
    labels = {}
    for k, r in ((2, 6), (3, 5), (4, 4), (5, 3)):
        total = 0
        for s in range(1, k):
            a, b = 3**s, 2**k
            if a >= b:
                continue
            alphabet = [t for t in product((0, 1), repeat=k) if sum(t) == s]
            for words in product(alphabet, repeat=r):
                word = sum(words, ())
                if not primitive(word):
                    continue
                x, q, _ = cycle(word)
                c = list(map(carry, words))
                space = gcd(*(v-c[0] for v in c))
                g = gcd(q*space, (b**r-a**r)//(b-a))
                gamma = q*space//g
                w = [(v-min(c))//space for v in c]
                z = [v-x[0] for v in x[::k]]
                assert all(v % gamma == 0 for v in z)
                v = [y//gamma for y in z]
                width = max(v)-min(v)
                span = max(w)
                assert len({b*y - a*t - g*u for y, t, u in
                            zip(v[1:]+v[:1], v, w)}) == 1
                assert g*span >= (b-a)*width + 2*a
                d = len(pivots([[1]*r] + shifts(w))[1])
                assert d == len(pivots(shifts(x[::k]))[1])
                assert d >= 3
                for h in range((b-1)//span + 1):
                    assert comb(h+d-1, h) <= h*width+1
                    assert count(d, h) <= h*width+1
                total += 1
        labels[f"{r} blocks of length {k}"] = total
    return labels


def coordinate(bits, eta):
    """16 eta F(i+1) - 9 F(i) = (-1)^bits[i]. Return normalized labels."""
    p = len(bits)
    a = 16*eta
    den = a**p-9**p
    f = [1-2*b for b in bits]
    u = [Fraction(sum(a**i * 9**(p-1-i) * z for i, z in enumerate(row)), den)
         for row in shifts(f)]
    assert all(a*y-9*x == s for x, y, s in zip(u, u[1:]+u[:1], f))
    d = lcm(*((t-u[0]).denominator for t in u))
    assert (den//(a-9)) % d == 0
    v = [d*(t-u[0])/2 for t in u]
    assert all(t.denominator == 1 for t in v)
    v = list(map(int, v))
    assert 15*(max(v)-min(v))+1 >= count(p, 15)
    assert 15*d >= 7*(count(p, 15)-1)
    return d, v


def short_sums(v):
    """Independent enumeration of signed sums up to norm 15 and mass one."""
    def generate(index, mass, budget, x):
        if index+1 == len(v):
            yield x+mass*v[index]
        else:
            for a in range(-budget, budget+1):
                if abs(mass-a)+abs(a) <= budget:
                    yield from generate(index+1, mass-a, budget-abs(a), x+a*v[index])

    values = list(generate(0, 1, 15, 0))
    assert len(set(values)) == len(values) == count(len(v), 15)
    return len(values)


def list_bounds():
    out = []
    for p in (3, 5, 7, 11):
        for eta in (-1, 1):
            ds, tested = set(), 0
            # Representatives of rotations and sign reversals.
            for x in product((0, 1), repeat=p):
                if 0 < sum(x) <= p//2 and x == min(shifts(x)):
                    d, v = coordinate(x, eta)
                    ds.add(d)
                    if p <= 5:
                        tested += short_sums(v)
            out.append(dict(length=p, eta=eta, distinct_denominators=sorted(ds),
                            sums=count(p, 15), lower=(7*(count(p, 15)-1)+14)//15,
                            enumerated_sums=tested))
    d, v = coordinate((1, 0, 0), -1)
    assert d == 193 and v == [0, 7, -9] and 9*v[1]+7*v[2] == 16*v[0]
    return out


def shift(x, a):
    a %= len(x)
    return x[a:] + x[:a]


def act(x, a, m=1, b=-1):
    return [m*v + b*u for u, v in zip(x, shift(x, a))]


def homogeneous(x, q, first, second, eta, pstep, rstep):
    n = len(x)
    a = 9*pow(16, -1, q) % q
    scaled = [t * pow(x[0], -1, q) * pow(a, -(i//4), q) % q for i, t in enumerate(x)]
    # Four block slots with origin 0. Crossing a block in a column
    # changes the scale by the unit a and rotates the input lists.
    for v, bits, e, slot, unit in (
            (pstep, first, eta, 1, 1), (rstep, second, -1, 3, 3*pow(4, -1, q))):
        y = act(scaled, v)
        ref = [0]*n
        for j in range(n//4):
            ref[4*j+slot] = e**j*(bits[(j+1) % len(bits)]-bits[j % len(bits)])
        assert all((u-unit*t) % q == 0 for u, t in zip(y, ref))


def bound(q, order, maximum):
    """Integer form of sqrt(Hadamard) with the logarithm rounded down."""
    m = (maximum**2*order)**order
    a = 0
    while m >= q*q:
        m //= q*q
        a += 1
    return max(0, order-a)


def at_square(first, second, eta):
    p, r = len(first), len(second)
    x, q, _ = cycle((blocks if eta == 1 else sign_block)(first, second))
    n = len(x)
    a, b = coordinate(first, eta)[0], coordinate(second, -1)[0]
    assert gcd(a, b) == 1 and q % (a*b) == 0
    pstep = 8*r*pow(2*r, -1, p)
    rstep = 8*p*pow(2*p, -1, r)
    homogeneous(x, q, first, second, eta, pstep, rstep)
    y0 = act(act(x, pstep), rstep)
    raw = act(act(y0, pstep, 16*eta, -9), rstep, -16, -9)
    assert all(z % (4*q) == 0 for z in raw)
    y = [t//(4*q) for t in raw]
    assert max(map(abs, y)) <= 25 and not any(y[::2])
    f, g = act(first, 1), act(second, 1)
    f1, g1 = act(f, 1, 16*eta, -9), act(g, 1, -16, -9)
    for i in range(2*p*r):
        sign = (-eta)**i
        assert y[4*i+1] == -sign*f1[i % p]*g[i % r]
        assert y[4*i+3] == -eta*sign*f[(i+1) % p]*g1[i % r]
    one, both = 4*(p+r-2), 4*(p-1)*(r-1)
    full = 4*(p*r+p+r-1)
    assert len(pivots(shifts(y))[1]) == both
    fa = factors(16**p-eta*9**p)
    fb = factors(16**r+9**r)
    levels = {}
    rem = q
    for t in sorted(fa.keys() | fb.keys()):
        h = 0
        while rem % t == 0:
            rem //= t
            h += 1
        if h:
            vals = layers(shifts(x), t, 2*h)
            lower = layers(shifts(y), t, h)[-1]
            assert lower <= vals[-1]
            levels[t] = (vals[h-1], vals[-1], lower)
    assert rem == 1
    first_order, next_order, projected = map(max, zip(*levels.values()))
    assert bound(q, one, 1) <= first_order <= 4*(p+r) - (2 if eta == -1 else 0)
    assert bound(q, both, 25) <= projected <= next_order <= full
    return dict(first="".join(map(str, first)), second="".join(map(str, second)),
                eta=eta, period=n, q=q, primitive_factors=[a, b],
                at_q=[bound(q, one, 1), first_order],
                at_square=[bound(q, both, 25), projected, next_order, full])


def small_ranks():
    # phi(d)^2 >= d/2 limits a single active order to d <= 288.
    cost = {1: 0}
    for d in range(2, 289):
        phi = sum(gcd(j, d) == 1 for j in range(d))
        if phi <= 12:
            for v, w in list(cost.items()):
                c = w+phi
                if c <= 12:
                    u = lcm(v, d)
                    cost[u] = min(c, cost.get(u, 13))
    result = [max(v for v, w in cost.items() if w <= i) for i in range(2, 13)]
    assert result == [6, 6, 12, 12, 30, 30, 60, 60, 120, 120, 210]
    return result


def check_cut(word, x, q, starts):
    r = len(starts)
    n = len(word)
    assert n % r == sum(word) % r == 0
    k, s = n//r, sum(word)//r
    a, b = 3**s, 2**k
    assert a < b
    e = [sum(word[:t])-i*s for i, t in enumerate(starts)]
    u = [t-i*k for i, t in enumerate(starts)]
    left = [2**(v-min(u)) for v in u]
    right = [3**(max(e)-v) for v in e]
    f = q*max(left)*max(right)
    y = [x[t]*m*w for t, m, w in zip(starts, left, right)]
    c = [left[i]*right[(i+1) % r]*carry(word[t:j])
         for i, (t, j) in enumerate(zip(starts, starts[1:]+(n,)))]
    assert len(set(y)) == r
    assert all(b*v == a*t + q*z for t, v, z in zip(y, shift(y, 1), c))
    assert q*max(c)*2**s < f*b*a
    space = gcd(*(v-c[0] for v in c))
    g = gcd(q*space, (b**r-a**r)//(b-a))
    gamma = q*space//g
    assert all((t-y[0]) % gamma == 0 for t in y)
    span = (max(c)-min(c))//space
    width = (max(y)-min(y))//gamma
    assert g*span >= (b-a)*width + 2*a
    assert b**(r-1)*min(y) >= a**(r-1)*max(y)
    assert width*2**s < (r-1)*f*a
    rank = len(pivots(shifts(y))[1])
    assert rank == len(pivots([[1]*r] + shifts(c))[1])
    h = (b-1)//span
    assert comb(h+rank-1, h) <= h*width+1
    assert count(rank, h) <= h*width+1
    if r >= 3:
        # a/2^s < b^(1-log_3 2). Check the stronger rational version
        # when rank is small and use the separate rank bounds otherwise.
        assert 4*span*width >= 3*b
        if r >= 7:
            assert rank >= 5 and 24*span**3*width >= b**3
    return min(c) == 0


def all_cuts():
    cases = {}
    for n in range(4, 11):
        for word in product((0, 1), repeat=n):
            m = sum(word)
            if not m or 3**m >= 2**n or gcd(n, m) == 1 or not primitive(word):
                continue
            x, q, _ = cycle(word)
            for r in range(2, gcd(n, m)+1):
                if gcd(n, m) % r:
                    continue
                for cuts in combinations(range(1, n), r-1):
                    cases.setdefault(r, [0, 0])
                    cases[r][0] += 1
                    cases[r][1] += check_cut(word, x, q, (0,)+cuts)
    word = (1,)*7+(0,)*7
    x, q, _ = cycle(word)
    cases[7] = [0, 0]
    for cuts in combinations(range(1, 14), 6):
        cases[7][0] += 1
        cases[7][1] += check_cut(word, x, q, (0,)+cuts)
    return cases


def examples():
    out = []
    for f, g in (("100", "10000"), ("100", "1101000"), ("101", "10000000000"),
                 ("11000", "1101000")):
        f, g = tuple(map(int, f)), tuple(map(int, g))
        out.extend([at_square(f, g, -1), at_square(f, g, 1), at_square(g, f, 1)])
    return out


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertion checking enabled.")
    small_dimensions()
    print(json.dumps(dict(primitive_words=equal_blocks(), axes=list_bounds(),
                          max_blocks=small_ranks(), partitions=all_cuts(),
                          examples=examples()), indent=2))
