"""Exact switch, local lifting and closed signed loops. Standard library."""
from collections import Counter
from math import gcd


def valuation(v):
    assert v
    return (v & -v).bit_length()-1


def pm(d):
    return max(d, 0), max(-d, 0)


def trace(w, v, start=1):
    assert len(w) == len(v)
    ds = [start]
    ts = []
    C = P = 0
    for a, b in zip(w, v):
        d = ds[-1]
        e = d+b-a
        p, q = pm(d)
        t = a+q-pm(e)[1]
        assert t > 0 and b+p-pm(e)[0] == t
        C = 3*C + (((1 << p)-(1 << q)) << P)
        P += t
        ds.append(e)
        ts.append(t)
    return ds, ts, C


def signed(ds, ts, z):
    result = [z]
    for d, e, t in zip(ds, ds[1:], ts):
        p, q = pm(d)
        z, r = divmod(3*z+(1 << p)-(1 << q), 1 << t)
        assert r == 0 and (z % 2 == 1) == bool(e)
        result.append(z)
    return result


def offset(w):
    c = p = 0
    for a in w:
        c = 3*c + (1 << p)
        p += a
    return c


def path(w, x, h=1):
    ans = [x]
    for a in w:
        x, r = divmod(3*x+h, 1 << a)
        assert r == 0 and x > 0 and gcd(x, 6) == 1
        ans.append(x)
    return ans


def lift(w, v, z, H):
    # Initial d=1, fix x=2y-z with y a unit at three.
    B = 1 << (sum(v)+1)
    y = ((B//2-offset(v))*pow(3, -len(v), B)) % B
    mod = 3**(H+1)
    if H:
        assert z % mod == mod-1
        r = mod-1
    else:
        r = next(j for j in (1, 2) if (2*j-z) % 3)
    y += B*((r-y)*pow(B, -1, mod) % mod)
    y += (abs(z)//(B*mod)+1)*B*mod
    x = 2*y-z
    assert gcd(x*y, 6) == 1
    X, Y = path(w, x), path(v, y)
    ds, ts, _ = trace(w, v)
    zz = signed(ds, ts, z)
    for j, d in enumerate(ds):
        p, q = pm(d)
        assert (Y[j] << p)-(X[j] << q) == zz[j]
    for _ in range(H):
        x, r = divmod(2*x-1, 3)
        y, u = divmod(2*y-1, 3)
        assert not r and not u and gcd(x*y, 6) == 1 and min(x, y) > 0
    return zz


def switches():
    for w, v in [('13113311', '31111133'), ('11331131', '11133113')]:
        w, v = list(map(int, w)), list(map(int, v))
        ds, ts, C = trace(w, v)
        assert sum(w) == sum(v) == sum(ts) == 14
        assert ds[-1] == 1 and sum(ds[:-1]) == 2 and C == 3449
        assert max(map(abs, ds)) <= 3
        print('eight-step switch', ts, 'offset', C)
        H = 30
        B = 2**15
        z = ((2**14-C)*pow(3, -8, B)) % B
        z += B*((-1-z)*pow(B, -1, 3**(H+1)) % 3**(H+1))
        assert min(lift(w, v, z, H)) > 0
    for w, v in [
        ('11313111111113131311311131133131311311111',
         '11131111111313111331131311311313111113311'),
        ('13133111111111313131131111133131311311111',
         '31131111131111113313111131311313111113311')
    ]:
        w, v = list(map(int, w)), list(map(int, v))
        ds, ts, _ = trace(w, v)
        assert len(w) == 41 and sum(w) == sum(v) == sum(ts) == 65
        assert sum(ds[:-1]) == 1 and Counter(map(abs, ds[:-1])) == {1:37, 3:4}
        z = lift(w, v, 2023, 0)
        assert min(z) > 0 and ds[25] == ds[-1] == 1
        assert z[25] == 3119 and z[-1] == 1997
        print('first pair, common signed states', (w[0], v[0]), z[0], z[25], z[-1])


# Each digit j is the discrepancy 2j-5, before the corresponding step.
LOOPS = [
    (
        '222332100000111122220011344222122233122333344544444344455333322233224443'
        '333333'
    ),
    (
        '222332100000111122220011344222122233210000011112222001134422212223322322'
        '222001134422221111122224445444222335444333333442344455444442111111333332'
        '333323432222200113442221222332232222200113442222111112222444544422233544'
        '433333344243455554444433221122235444442112322213333222332232222200113442'
        '222111112222444544422233544433333344243455554444433221122235444442112322'
        '213333'
    ),
    (
        '222332232222200113442222111112222444544422233544433333344243311111101111'
        '111110002220022222223210111135554555542455444443444553333'
    ),
]


def row_pair(code):
    ds = [2*int(j)-5 for j in code]+[-1]
    assert ds[0] == -1
    z = 121
    w, v, Z = [], [], [z]
    for d, e in zip(ds, ds[1:]):
        p, q = pm(d)
        x = 3*z+(1 << p)-(1 << q)
        t = valuation(x)
        z = x >> t
        a, b = t-q+pm(e)[1], t-p+pm(e)[0]
        assert a in (1, 3, 5) and b in (1, 3, 5) and z > 0
        w.append(a)
        v.append(b)
        Z.append(z)
    assert z == Z[0] == 121 and Counter(w) == Counter(v)
    assert w[0] == v[0] == 1
    return w, v, ds, Z


def count51(w):
    return sum(a == 5 and b == 1 for a, b in zip(w, w[1:]+w[:1]))


def check_loops():
    for code, expected in zip(LOOPS, [(78, 124, 0, 3085, 1),
                                       (366, 580, 0, 6563, 3),
                                       (129, 205, 1, 8725, 2)]):
        w, v, ds, Z = row_pair(code)
        result = len(w), sum(w), sum(ds[:-1]), max(Z), count51(w)-count51(v)
        assert result == expected
        print('closed loop', result)
    A, B, C = LOOPS
    assert A+B != B+A and 2**124 > 3**78 and 2**580 < 3**366
    assert 78*580-366*124 == -144
    # One finite illustration. Both row fixed points are genuinely rational.
    w, v, ds, Z = row_pair(C+A+B*9)
    s, N = len(w), sum(w)
    assert (s, N) == (3501, 5549) and gcd(s, N) == sum(ds[:-1]) == 1
    D = (1 << N)-3**s
    assert D > 0
    X, Y = path(w, offset(w), D), path(v, offset(v), D)
    assert X[0] == X[-1] and Y[0] == Y[-1]
    h = D//gcd(X[0], D)
    assert h == D//gcd(Y[0], D) > 1
    assert count51(w)-count51(v) == 30
    for x, y, d, z in zip(X, Y, ds, Z):
        p, q = pm(d)
        assert (y << p)-(x << q) == z*D
    print('two rational rows, common denominator bits', h.bit_length())


def mantissa(x):
    p = x.bit_length()-1
    return ((16*x) >> p) << p


def decode(z, nxt, h, B):
    # mantissa(x) is a lower bound for 16*x. Upper/lower ratio <= 17/16.
    u, v = mantissa(z), mantissa(nxt)
    t = 1
    while 4*17*(v << t) <= 9*16*u:
        t += 1
    assert 4*16*(v << t) < 15*17*u
    assert 4*16*(v << (t+1)) >= 15*17*u
    P = 3
    while 2*(P//3) <= B:
        P *= 3
    E = ((nxt << t)-3*z)*pow(h, -1, P) % P
    choices = []
    for d in range(-B, B+1):
        p, q = pm(d)
        if ((1 << p)-(1 << q)-E) % P == 0:
            choices.append(d)
    assert 1 <= len(choices) <= 2
    if not E:
        assert choices == [0]
    elif E % 3:
        assert len(choices) == 1 and choices[0] % 2
        assert (choices[0] > 0) == (E % 3 == 1)
    else:
        assert all(d and d % 2 == 0 for d in choices)
        if len(choices) == 2:
            assert choices[0] < 0 < choices[1]
    return t, choices


def test_actual(w):
    s, N = len(w), sum(w)
    D = 2**N-3**s
    ell = pow(N, -1, s)
    P = ell*N//s
    assert D > 0 and 3**ell > 2**P
    # Test delta <= 1/(ell+2s) without logs.
    small = (3**s)**(ell+2*s)*2 >= 1 << (N*(ell+2*s))
    c = offset(w)
    g = gcd(c, D)
    h = D//g
    y = path(w, c//g, h)
    assert y.pop() == y[0]
    A = [0]
    for a in w*2:
        A.append(A[-1]+a)
    d = [A[j+ell]-A[j]-P for j in range(s)]
    B = max(map(abs, d))
    z = [(y[(j+ell) % s] << pm(t)[0])-(y[j] << pm(t)[1])
         for j, t in enumerate(d)]
    assert min(z) > 0 and B <= N
    good = both = 0
    seen, candidates = [], []
    for i, v in enumerate(z):
        j = (i+1) % s
        t = w[i]+pm(d[i])[1]-pm(d[j])[1]
        if 3*v <= 4*h << abs(d[i]):
            assert not small
            seen.append(t)
            candidates.append([d[i]])
            continue
        good += 1
        T, options = decode(v, z[j], h, B)
        assert T == t and d[i] in options
        both += len(options) == 2
        seen.append(T)
        candidates.append(options)

    # A single odd discrepancy is an anchor. Shift propagation resolves
    # all simultaneous sign ambiguities using only the candidate lists.
    prefix = [0]
    for t in seen*2:
        prefix.append(prefix[-1]+t)
    i = next(i for i, ds in enumerate(candidates) if len(ds) == 1 and ds[0] % 2)
    recovered = [None]*s
    recovered[i] = candidates[i][0]
    for _ in range(s):
        j = (i+ell) % s
        g = prefix[i+ell]-prefix[i]-P
        neg = pm(recovered[i])[0]-g
        choices = [v for v in candidates[j] if pm(v)[1] == neg]
        assert len(choices) == 1 and recovered[j] in (None, choices[0])
        recovered[j] = choices[0]
        i = j
    assert recovered == d
    assert [t-pm(recovered[i])[1]+pm(recovered[(i+1) % s])[1]
            for i, t in enumerate(seen)] == w
    return good, s-good, both, int(small)


def actual_returns():
    from itertools import combinations
    count = good = bad = amb = small = 0
    for N in range(4, 20):
        for s in range(N//2+1, N):
            if 2**N <= 3**s or gcd(N, s) != 1:
                continue
            ell = pow(N, -1, s)
            if 3**ell <= 2**(ell*N//s):
                continue
            for r in combinations(range(1, N), s-1):
                w = [b-a for a, b in zip((0,)+r, r+(N,))]
                if any(w[i:]+w[:i] < w for i in range(1, s)):
                    continue
                x, y, z, b = test_actual(w)
                count += 1
                good += x
                bad += y
                amb += z
                small += b
    print('all primitive words through 19 bits with K>1',
          count, 'good, failures, sign ambiguities, small drift', good, bad, amb, small)
    # A smaller drift at longer counts. Verify all positions independently.
    for s, N in [(41, 65), (306, 485)]:
        w = [(j+1)*N//s-j*N//s for j in range(s)]
        for length in (2, 8, 15, 25):
            alt = w.copy()
            alt[:length] = sorted(w[:length])
            result = test_actual(alt)
            if (s, length) == (306, 15):
                assert result == (306, 0, 12, 1)
            print('perturbed', s, N, length, result)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    switches()
    check_loops()
    actual_returns()
