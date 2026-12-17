"""Finite signed reductions, error decoding and local CRT bounds.
No numerical cutoff is asserted for the entropy theorem.
"""
from itertools import combinations
from math import comb, gcd
from gaps_obstruction import witness
from gaps_many import data


def v2(x):
    assert x
    return (x & -x).bit_length()-1


def recover(z, d, h, recorded):
    if recorded is None:
        assert abs(d) == 1
        t = v2(3*z+h*d)
        nxt = 1-2*((1+max(-d, 0)-t) % 2)
        a = t-max(-d, 0)+max(-nxt, 0)
        assert a % 2
    else:
        a, other = recorded
        nxt = d+other-a
        t = a+max(-d, 0)-max(-nxt, 0)
    assert min(t, a) >= 1
    eps = (1 << max(d, 0))-(1 << max(-d, 0))
    value, rem = divmod(3*z+h*eps, 1 << t)
    assert rem == 0
    return value, nxt, t, a


def check_word(w, A, y, h, exact=False):
    s, N = len(w), A[-1]
    ell = pow(N, -1, s)
    P = ell*N//s
    prefix = A[:-1]+[t+N for t in A]
    d = [prefix[i+ell]-A[i]-P for i in range(s)]
    z = [(y[(i+ell) % s] << max(0, a))-(y[i] << max(0, -a))
         for i, a in enumerate(d)]
    T = []
    exceptions = 0
    for i in range(s):
        j = (i+1) % s
        good = abs(d[i]) == abs(d[j]) == 1 and w[i] % 2
        record = None if good else (w[i], w[(i+ell) % s])
        out, nxt, t, a = recover(z[i], d[i], h, record)
        assert (out, nxt, a) == (z[j], d[j], w[i])
        exceptions += not good
        T.append(t)
        if not exact or i == 0:
            assert gcd(z[i], h) == 1
    assert sum(T) == N
    if exact:
        assert exceptions == 0 and min(z) > 0 and 3**ell > 2**P
        v = [di*zi for di, zi in zip(d, z)]
        signs = [1 if b > 0 else -1 for b in v]
        assert signs == d
        U = [0]
        for i in range(s):
            a = 3*v[i]+h
            t = v2(a)
            j = (i+1) % s
            assert t == T[i] and (a >> t)*(-1 if t % 2 == 0 else 1) == v[j]
            assert w[i] == t+(signs[i]-signs[j])//2
            U.append(U[-1]+t)
        U.extend(N+x for x in U[1:])
        for i in range(s):
            assert 2*(U[i+ell]-U[i]-P) == signs[i]+signs[(i+ell) % s]
    return d, T, exceptions


def small_words():
    count = errors = 0
    for N in range(4, 17):
        for s in range(N//2+1, N):
            if 2**N < 3**s or gcd(N, s) > 1:
                continue
            for r in combinations(range(1, N), s-1):
                w = tuple(b-a for a, b in zip((0,)+r, r+(N,)))
                if any(w[i:]+w[:i] < w for i in range(1, s)):
                    continue
                _, _, e = check_word(w, *data(w))
                count += 1
                errors += e
    print('decoder words and exception steps', count, errors)


def signed_search(upper):
    certified = {-1}
    starts = 0
    for v in range(-upper, upper+1):
        if v % 6 != 5:
            continue
        starts += 1
        path = set()
        while v not in certified:
            assert v % 6 == 5 and v not in path
            path.add(v)
            z = 3*v+1
            t = v2(z)
            v = (z >> t)*(-1 if t % 2 == 0 else 1)
        certified.update(path)
    assert starts == 11785 and len(certified) == 19729
    print('all signed starts reach -1', starts, 'states certified', len(certified))


def joined(s, N, ell, A, D, d, T):
    P = ell*N//s
    X, Y = 1 << N, 3**s
    assert D == X-Y and P == 1054 and 3**ell > 1 << P
    top = (3**ell)*X-(Y << P)
    assert 0 < top < Y << P
    bound = (2*s*X*top-1)//((3*D*Y) << P)
    assert bound == 35356
    signed_search(bound)
    f = [A[i]-i*N//s for i in range(s)]
    R = max(f)
    upper = {k: (((s*X*top) << k)-1)//((D*Y) << P) for k in range(4)}
    U = [upper[R-f[i]+max(0, -d[i])] for i in range(s)]
    assert set(d) == {-1, 1}
    for r in range(1, 7):
        impossible = 0
        for i in range(s):
            ternary = 3**r
            past = 0
            # Any incoming value is killed by the r ternary factors.
            for j in range(i-r, i):
                past = (3*past+d[j])*pow(1 << T[j], -1, ternary) % ternary
            b = sum(T[j % s] for j in range(i, i+r))
            binary = 2 << b
            future = 1
            for j in reversed(range(i, i+r)):
                k = j % s
                future = ((future << T[k])-d[k])*pow(3, -1, binary) % binary
            assert (past or ternary) <= U[i] and (future or binary) <= U[i]
            least = past + ternary*((future-past)*pow(ternary, -1, binary) % binary)
            assert least > 0 and least % 2
            if r == 5 and i == 3:
                assert (past, future, binary, least, U[i]) == (143, 203, 512, 113867, 106068)
                print('at position 3', past, future, 'joint', least, 'upper', U[i])
            impossible += least > U[i]
        print('radius', r, 'positions excluded', impossible)
        assert impossible == [0, 0, 0, 0, 0, 975, 14951][r]


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    assert (8**8)**25 < (5**5*3**3)**25 * 2**191  # H_2(5/8) < 191/200
    assert 21000+1020*955 < 10**6
    for B in range(2, 50):
        L = 5*B//8
        assert sum(comb(S-1, L-1) << (B-S) for S in range(L, B+1)) == sum(
            comb(B, j) for j in range(L, B+1))
    small_words()
    s, N, D, ell, w, y, A = witness()
    d, T, _ = check_word(w, A, y, D, True)
    joined(s, N, ell, A, D, d, T)
