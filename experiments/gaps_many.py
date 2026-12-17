"""Exact tests of the finite identities in Gaps-many.md.
The Subspace Theorem and the limiting assertion have no numerical cutoff.
"""
from itertools import combinations
from math import gcd


def data(w):
    s = len(w)
    A = [0]
    C = 0
    for a in w:
        C = 3*C + (1 << A[-1])
        A.append(A[-1]+a)
    N = A[-1]
    D = (1 << N)-3**s
    assert 3**s < 2**N and N < 2*s
    G = gcd(C, D)
    h = D//G
    y = [C//G]
    assert gcd(y[0], h) == gcd(h, 6) == 1
    for a in w:
        z, rem = divmod(3*y[-1]+h, 1 << a)
        assert not rem and gcd(z, 6) == 1  # coprimality with h propagates
        y.append(z)
    assert y.pop() == y[0] and len(set(y)) == s
    return A, y, h


def compare(w):
    s = len(w)
    A, y, h = data(w)
    N = A[-1]
    D = (1 << N) - 3**s
    f = [A[i]-i*N//s for i in range(s)]
    f = [z-min(f) for z in f]
    R = max(f)
    # Enough space for cuts crossing the period and all shifted starts.
    A = [A[i % s]+i//s*N for i in range(5*s+1)]
    arcs = cuts = 0
    pow3 = [3**j for j in range(2*s+2)]
    L = s+1
    for ell in range(1, s):
        for P in {ell*N//s, (ell*N+s-1)//s}:
            d = [A[i+ell]-A[i]-P for i in range(s)]
            k = sum(v != 0 for v in d)
            M = abs(ell*N-P*s)
            assert k and (M == 0 or R+1 <= k+M)
            u = [min(f[i], f[(i+ell) % s]) for i in range(s)]
            for i, v in enumerate(d):
                p, q = max(0, v), max(0, -v)
                X, Y = y[(i+ell) % s] << p, y[i] << q
                U = X-Y
                BX = [p+A[i+ell+j]-A[i+ell] for j in range(L+1)]
                BY = [q+A[i+j]-A[i] for j in range(L+1)]
                B = min(BX[-1], BY[-1])
                assert (B+u[i]+2-u[(i+L) % s])*s >= L*N
                assert abs(U)*D <= (s*h << (N+R-u[i]+1))
                # Clear ternary denominators by 3^L and cancel equal terms.
                delta = [0]*B
                terms = 0
                for j, (a,b) in enumerate(zip(BX[:-1], BY[:-1])):
                    assert a-b == d[(i+j) % s]
                    if a == b:
                        continue
                    if a < B:
                        delta[a] += h*pow3[L-j-1] << a
                        terms += 1
                    if b < B:
                        delta[b] -= h*pow3[L-j-1] << b
                        terms += 1
                assert terms <= 2*(k+(v != 0))
                W = U*pow3[L]
                cx = cy = 0
                for t in range(B):
                    if X % 2:
                        X = 3*X+h
                        cx += 1
                    if Y % 2:
                        Y = 3*Y+h
                        cy += 1
                    X //= 2
                    Y //= 2
                    W += delta[t]
                    assert W and W == ((X*pow3[L-cx]-Y*pow3[L-cy]) << (t+1))
                arcs += 1
                cuts += B
    return arcs, cuts


def dense_example(s, N):
    b = (N-s)//2
    assert N == s+2*b and s % 2 == 1 and gcd(N, s) == 1
    w = [1+2*((i+1)*b//s-i*b//s) for i in range(s)]
    A, _, h = data(w)
    ell = pow(N, -1, s)
    A.extend(N+z for z in A[1:])
    for t in (1, 2):
        j = t*ell % s
        d = [A[i+j]-A[i]-j*N//s for i in range(s)]
        assert sum(d) == t
        if t == 1:
            assert set(d) == {-1, 1}
        else:
            assert d.count(0) == s-1 and d.count(2) == 1
    assert h == 2**N-3**s
    print('first and second mismatch counts', s, 1, 'denominator bits', h.bit_length())


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    words = arcs = cuts = 0
    for n in range(4, 15):
        for s in range(n//2+1, n):
            if 2**n <= 3**s:
                continue
            for r in combinations(range(1, n), s-1):
                w = tuple(b-a for a, b in zip((0,)+r, r+(n,)))
                if any(w[i:]+w[:i] <= w for i in range(1, s)):
                    continue
                a, c = compare(w)
                words += 1
                arcs += a
                cuts += c
    print('primitive words, arcs, nonempty cuts', words, arcs, cuts)
    dense_example(41, 65)
    dense_example(15601, 24727)
