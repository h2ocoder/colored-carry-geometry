"""Construct and check shared landings. Python 3.10+, standard library only."""
from itertools import combinations, count
from math import gcd, isqrt, prod


def primes(n):
    return [p for p in range(2, n+1) if all(p % i for i in range(2, isqrt(p)+1))]


def factors(n):
    out = set()
    i = 2
    while i*i <= n:
        if n % i == 0:
            out.add(i)
            while n % i == 0:
                n //= i
        i += 1
    if n > 1:
        out.add(n)
    return out


def valuation(n, p):
    assert n > 0
    e = 0
    while n % p == 0:
        e += 1
        n //= p
    return e


def offset(w, a, sign):
    c = 0
    for j, b in enumerate(w):
        if b == '1':
            c = a*c + sign*(1 << j)
    return c


def parity_start(w, a, sign):
    u = 1 << len(w)
    return -offset(w, a, sign) * pow(a**w.count('1'), -1, u) % u


def iterate(x, w, a, sign):
    path = [x]
    for b in w:
        assert x % 2 == int(b)
        x = (a*x + sign)//2 if x % 2 else x//2
        assert x > 0
        path.append(x)
    return path


def gaps(x, blocks, a=3, sign=1):
    """Find all qualifying starts by scanning backwards over actual states."""
    n = len(blocks[0])
    path = iterate(x, ''.join(blocks)+'0', a, sign)
    y = path[-1]
    good = []
    later = None
    for i in range(len(path)-2, -1, -1):
        z = path[i]
        if z % 2 and z > y and (later is None or later >= z):
            good.append(i)
        later = min(z, later) if later is not None else z
    assert good[::-1] == list(range(0, len(path)-2, n))
    g = [path[j]-y for j in good[::-1]]
    assert g == sorted(set(g))
    return y, g


def check_examples():
    seq = primes(277)
    assert seq[17-1] == 59 and seq[59-1] == 277
    P, Q = '11011101010', '11111100010'
    blocks = (P, P, Q)
    x = 6859056374619
    y, g = gaps(x, blocks)
    assert y == 4176292121285
    assert [y+h for h in g] == [x, 7324588032859, 7821715833919]
    assert [h//506 for h in g] == [5301905639, 6221928679, 7204394689]
    assert all(gcd(i, j) == 506 for i, j in combinations(g, 2))
    x += 1307152*506*2**34
    y, g = gaps(x, blocks)
    assert y == 6918679610956096421
    assert [y+h for h in g] == [11363097243039982427, 12134323081312715611,
                                 12957892860757279807]
    assert [h//506 for h in g] == [8783434055501751, 10307595791218615,
                                   11935204050990481]
    assert all(gcd(i, j) == 506 for i, j in combinations(g, 2))
    for i, (p, e) in enumerate(((17, 2), (59, 1), (277, 1))):
        for j, h in enumerate(g):
            assert valuation(h//506, p) == (e if i == j else 0)
    print('34-bit examples passed, including the prime-index chain 17, 59, 277.')


def size(a, K, ones, zeros):
    # Compare 2^(K h_d) to 2 exactly.
    for d in count(ones):
        V = a**d
        n = V.bit_length()-1
        if n-d >= zeros and V**K < 1 << (K*n+1):
            return d, n, V, 1 << n


def choose(a, sign, d, n, u, B, tail, target):
    """Choose four-bit switches to give the desired offset modulo B."""
    b = B-1
    l = d-u-3*b-tail.count('1')
    z = n-d-b-tail.count('0')
    assert min(l, z) >= 0
    left, right = '1'*u, '1'*l+'0'*z+tail
    raw = left + '1101'*b + right
    want = (target - offset(raw, a, sign)) % B
    possible = {0: 0}
    for j in range(b):
        if want in possible:
            break
        change = -4*sign*pow(2, u+4*j, B)*pow(a, d-u-3*(j+1), B) % B
        for r, mask in list(possible.items()):
            possible.setdefault((r+change) % B, mask | (1 << j))
    switches = ''.join('1110' if (possible[want] >> j) & 1 else '1101'
                       for j in range(b))
    w = left + switches + right
    assert len(w) == n and w.count('1') == d
    assert (offset(w, a, sign) - target) % B == 0
    # Every nonempty proper prefix is higher than the endpoint.
    v, full = 1, a**d
    for j, bit in enumerate(w[:-1], 1):
        if bit == '1':
            v *= a
        assert v << (n-j) > full
    return w


def joint_example(a, sign, K, M):
    u = max(1, valuation(M, 2))
    B, v = M >> valuation(M, 2), 1
    while gcd(B, a) > 1:
        B //= gcd(B, a)
        v += 1
    e = (a**v).bit_length()-v
    d, n, V, U = size(a, K, u+3*(B-1)+v, B-1+e+1)
    P = choose(a, sign, d, n, u, B, '1'*v+'0'*(e+1), 0)
    Q = choose(a, sign, d, n, u, B, '1'*v+'0'*e, 0)
    C, F = offset(P, a, sign), offset(Q, a, sign)
    D, E = 2*U-V, V-U
    H = abs(D*C+E*F)
    assert H > 0 and H % M == 0
    blocks = [P]*(K-1)+[Q]
    w = ''.join(blocks)+'0'
    stride = 2*U**K
    X = parity_start(w, a, sign)+stride*stride
    _, g = gaps(X, blocks, a, sign)
    z, r = divmod(g[1]-g[0], U**(K-2))
    assert r == 0
    b, c = 2*U*E, V**(K-1)*D
    assert c*z-b*g[-1] == D*C+E*F and gcd(b, c) == 1
    r = pow(b, -1, c)
    l = (1-r*b)//c
    t0 = -r*z-l*g[-1]
    for t in [0, 1, (t0+M) % H, t0 % H]:
        _, gt = gaps(X+stride*t, blocks, a, sign)
        assert gcd(*gt) == gcd(H, t-t0)
    assert gcd(*gaps(X+stride*((t0+M) % H), blocks, a, sign)[1]) == M


def pair_example(a, sign, K, M, labels):
    """Part I exactly, then test successive legal lifts for a small example."""
    S = set(primes(K)) | factors(2*a*M) | set(labels)
    for r in range(1, K):
        S |= factors(2**r-1)
    extra = {p: labels.get(p, [0]*K) for p in S}
    assert all(len(v) == K and sum(e > 0 for e in v) <= 1 for v in extra.values())
    T = prod(p**(1+max(extra[p])) for p in S)
    u, v = valuation(M*T, 2), valuation(M*T, a)
    B = M*T//(2**u*a**v)
    e = (a**v).bit_length()-v
    d, n, V, U = size(a, K, u+3*(B-1)+v, B-1+v+e+1)
    residues = [M*prod(p**extra[p][i] for p in S if p not in (2, a))
                for i in range(K)]+[0]
    blocks = []
    for i in range(K):
        last = i == K-1
        pairs = ['01']*v
        if not last:
            pairs[-1-valuation(M, a)-extra[a][i+1]] = '10'
        tail = ''.join(pairs) + '0'*(e+int(not last))
        target = (2 if last else 1)*U*residues[i+1] - V*residues[i]
        blocks.append(choose(a, sign, d, n, u, B, tail, target))
    w = ''.join(blocks)+'0'
    stride = 2*U**K
    X = parity_start(w, a, sign)
    Y = (V**K*X+offset(w, a, sign))//stride
    rho = -sign*pow(a-2, -1, 2**u)
    conditions = [(2**u, (rho-M-Y)*pow(V**K, -1, 2**u)),
                  (a**v, (Y+a**(valuation(M, a)+extra[a][0])-X)*pow(stride, -1, a**v)),
                  (B, (residues[0]-X)*pow(stride, -1, B))]
    lift = sum(r*(M*T//m)*pow(M*T//m, -1, m) for m, r in conditions) % (M*T)
    X += stride*(lift+M*T*stride)
    _, gs = gaps(X, blocks, a, sign)
    for i, g in enumerate(gs):
        assert g % M == 0
        assert all(valuation(g//M, p) == extra[p][i] for p in S)
    for t in range(1000):
        _, gs = gaps(X+stride*M*T*t, blocks, a, sign)
        if all(gcd(x, y) == M for x, y in combinations(gs, 2)):
            assert all(valuation(g//M, p) == extra[p][i]
                       for i, g in enumerate(gs) for p in S)
            return
    raise AssertionError('No small lift in this example')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check_examples()
    for a in (3, 5, 7, 9, 15):
        for sign in (1, -1):
            for K, M in ((2, 1), (3, 5), (4, 18), (5, 35), (6, 72)):
                joint_example(a, sign, K, M)
    print('50 joint-gcd constructions passed, including both signs and a=15.')
    for a in (3, 5, 7):
        for sign in (1, -1):
            for j in (0, 1, 2):
                pair_example(a, sign, 3, 2*a, {a: [int(i == j)*2 for i in range(3)],
                                              11: [1, 0, 0]})
    print('18 pairwise-gcd constructions with prescribed valuations passed.')
