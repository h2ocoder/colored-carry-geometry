"""Exact signed phase tests. The Subspace Theorem estimates are asymptotic."""
from fractions import Fraction
from itertools import combinations
from math import gcd


def intervals(word, example=False):
    s = len(word)
    A = [0]
    C = 0
    for a in word:
        C = 3*C + (1 << A[-1])
        A.append(A[-1]+a)
    N = A[-1]
    X, Y = 1 << N, 3**s
    D = X-Y
    assert D > 0 and N < 2*s
    G = gcd(C, D)
    h = D//G
    y = [C//G]
    for a in word:
        u, rem = divmod(3*y[-1]+h, 1 << a)
        assert rem == 0 and u % 2
        y.append(u)
    assert y.pop() == y[0] and len(set(y)) == s
    g = gcd(N, s)
    f = [A[i]-i*N//s for i in range(s)]
    low = min(f)
    f = [z-low for z in f]
    R = max(f)
    A.extend(N+x for x in A[1:])
    shifts = total = 0
    for ell in range(1, s):
        if ell*N % s != g:
            continue
        shifts += 1
        q = ell*N//s
        dd = [A[j+ell]-A[j]-q for j in range(s)]
        assert sum(dd) == g
        eps = [(1 << max(0, d))-(1 << max(0, -d)) for d in dd]
        pos = [j for j, d in enumerate(dd) if d]
        k = len(pos)
        total += k
        m = [A[j]-max(0, -d) for j, d in enumerate(dd)]
        m.append(m[0]+N)
        z = [(y[(j+ell) % s] << max(0, d))-(y[j] << max(0, -d))
             for j, d in enumerate(dd)]
        for j in range(s):
            assert m[j] < m[j+1]
            assert 3*z[j]+h*eps[j] == z[(j+1) % s] << (m[j+1]-m[j])
        l = [j-pos[i-1]+(s if i == 0 else 0) for i, j in enumerate(pos)]
        t = [m[pos[(i+1) % k]]-m[j]+(N if i+1 == k else 0)
             for i, j in enumerate(pos)]
        assert sum(l) == s and sum(t) == N
        us = []
        for j, L in zip(pos, l):
            v, rem = divmod(z[j], 3**(L-1))
            assert rem == 0 and v % 2
            us.append(v)
        failed = []
        for i, j in enumerate(pos):
            L, T = l[i], t[i]
            c = f[j]-max(0, -dd[j])
            assert 0 <= c <= R and abs(dd[j]) <= R+1
            assert 3**L*us[i]+h*eps[j] == us[(i+1) % k] << T
            # Formula (3), with a common positive denominator, setting h=1
            # in the bounds. Multiply back by h for the true rational return.
            scale = s*X << (R-c)
            lo = -scale*max(0, (1 << q)-3**ell)*Y
            hi = scale*(3**ell*X-(Y << q))
            den = (D*Y) << q
            assert h*lo < z[j]*den < h*hi
            assert abs(z[j])*D < 2*h*scale
            a, b = 3**(L-1), 2**(T+1)
            assert z[j] % a == 0 and (3*z[j]+h*eps[j]) % b == b//2
            if not example:
                continue
            # Test the integer hypothesis at each mismatch independently.
            assert lo == 0 and 91*den*(1 << (R-c)) < hi < 92*den*(1 << (R-c))
            r = ((b//2-eps[j])*pow(3, -1, b)) % b
            joint = a*((r*pow(a, -1, b)) % b)
            assert r % 2 and joint % a == 0 and joint % b == r
            assert max(a, r)*den < hi
            if joint*den >= hi:
                failed.append(j)
                assert (dd[j], L, T, R, f[j], a, r, joint) == (1, 6, 3, 3, 1, 243, 13, 3645)
                assert joint-a*b == -243
                assert 36446*den < 100*hi < 36447*den
                print('position', j, 'separate', a, r, 'joint', joint, 'upper', Fraction(hi, den))
        if example:
            assert (N, s, g, ell, q, k, failed) == (65, 41, 1, 12, 19, 27, [38])
            bvals = [s*A[i]-i*N for i in range(s)]
            B = max(bvals)-min(bvals)
            assert D**s <= k**s << ((s-max(l))*N+B+g)
            assert 92*2**5 < 3645
    assert shifts == g
    return shifts, total


def main():
    w = tuple(map(int, '21121221211221221121221121222222112211222'))
    intervals(w, True)
    words = shifts = gaps = 0
    for N in range(4, 19):
        for s in range(N//2+1, N):
            if 3**s > 2**N:
                continue
            for rest in combinations(range(1, N), s-1):
                w = tuple(b-a for a, b in zip((0,)+rest, rest+(N,)))
                if any(w[i:]+w[:i] <= w for i in range(1, s)):
                    continue
                g, k = intervals(w)
                words += 1
                shifts += g
                gaps += k
    print('primitive words through 18 halvings', words, 'shifts', shifts, 'paired gaps', gaps)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
