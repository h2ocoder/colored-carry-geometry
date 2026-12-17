"""Integer checks for the square-root mismatch construction, Python 3.10+.
Finite constants differ from the asymptotic proof. The finite example
tests geometry, word lengths, the CRT and digit fit, not all-pair spacing.
"""
from fractions import Fraction as Q
from math import gcd, isqrt
from random import Random


def compose(w):
    A = C = 0
    for t in w:
        C = 3*C + (1 << A)
        A += t
    return A, C


def longest_repeat(w):
    v = bytes(w)*2
    lo, hi = 0, 1
    while len({v[i:i+hi] for i in range(len(w))}) < len(w):
        lo, hi = hi, 2*hi
        assert hi < len(w)
    while hi > lo+1:
        m = (lo+hi)//2
        if len({v[i:i+m] for i in range(len(w))}) < len(w):
            lo = m
        else:
            hi = m
    return lo


def verify(s, N, p, f, seed):
    rnd = Random(seed)
    n = isqrt(s)
    b = 7*p
    H = b*N//s - 11*p
    r = (H*s + 5*s-3*N-1)//(5*s-3*N)
    e = s-3*r
    F = [i*N//s for i in range(s+1)]
    assert F[e]-H == N-5*r and b+20 < e
    w = [v-u for u, v in zip(F, F[1:])]
    j = b+3
    markers = []
    while j+12 <= e:
        piece = [2,1,1,1,2,2,1,2,2,2,2,2]
        if F[j+12]-F[j] == 19:
            piece[8] = 1
        assert sum(piece) == F[j+12]-F[j]
        w[j:j+12] = piece
        markers.append(j+1)
        j += n + len(markers)-1
    assert markers == [j for j in range(b,e-2) if w[j:j+3]==[1,1,1]]
    left = ([1,1,2,1,2,2,2], [1,1,2,2,1,2,2])
    right = ([1,2,2], [2,1,2])
    for i in range(r):
        w[e+3*i:e+3*i+3] = right[0 if i == r-1 else rnd.randrange(2)]
    for i in range(p):
        w[7*i:7*i+7] = left[rnd.randrange(2) if i < f else 0]
    A, C = compose(w)
    D = 2**N - 3**s
    assert A == N and D > 0 and gcd(s,N) == 1
    a,c = compose(w[:7*f])
    d,u = compose(w[-3*f:])
    M = 2**(a+1)
    T = 3**(3*f)
    m = ((2**a-c)*pow(3**(7*f),-1,M)) % M
    m += M*((u-(m << d))*pow(M << d,-1,T) % T)
    step = M*T
    # Each switched block j adds 2^(11j+5) * 3^(s-7j-5) to the offset.
    v = (1 << (11*f+5)) * 3**(s-7*f-5)
    def centered(t, V, radius):
        return abs(2*t*139 - 2187*V)*100 <= 2*radius*2187*V
    lo = (C + 46*2187*v//13900)//D
    m += ((lo-m)//step)*step
    while (m*D-C)*13900 < 46*2187*v:
        m += step
    if ((m << d)-u) % (3*T) == 0:
        m += step
    if not centered(m*D-C, v, 4):
        return False
    x = y = m
    for a in w[:7*f]:
        x, rem = divmod(3*x+1, 2**a)
        assert rem == 0 and gcd(x,6) == 1 and x > m
    for a in reversed(w[-3*f:]):
        y, rem = divmod((y << a)-1,3)
        assert rem == 0 and gcd(y,6) == 1 and y > m
    stop = f+4*((p//2-f)//4)
    for j in range(f,p):
        if j < stop and (j-f)%4:
            choice = int(2*(m*D-C)*139 > 2187*v)
        else:
            choice = rnd.randrange(2)
        w[7*j:7*j+7] = left[choice]
        C += choice*v
        assert v%2187 == 0
        v = (v//2187) << 11
        if j < stop and (j-f)%4 == 3:
            assert centered(m*D-C,v,4)
    assert compose(w) == (N,C)
    A = [0]
    t = 1
    for i,a in enumerate(w):
        A.append(A[-1]+a)
        t *= 3
        if i+1 < s:
            assert A[-1] < t.bit_length()
    bad = sum(A[i]!=F[i]-H for i in range(s))
    ell = pow(N,-1,s)
    B = A[:-1] + [z+N for z in A]
    k = sum(B[i+ell]-B[i]!=ell*N//s for i in range(s))
    L = longest_repeat(w)
    assert s <= k*(L+2) and k <= 2*bad+1
    assert 0 < abs(C-m*D) and (abs(C-m*D) << 63) < D
    assert (m, D.bit_length(), k, L, r, len(markers)) == (7869511, 125725, 29730, 782, 657, 178)
    assert gcd(C,D) == 1
    print('seed, left blocks, right blocks, height, markers',seed,p,r,H,len(markers))
    print('integer, error below 2^-j, reduced bits',m,(D//abs(C-m*D)).bit_length()-1,
          (D//gcd(C,D)).bit_length())
    print('bad positions, inverse shift, mismatches, longest repeat', bad,ell,k,L)
    row = [C]
    for a in w[:100]:
        row.append((3*row[-1]+D) >> a)
    for j, u in enumerate(row):
        for i, v in enumerate(row[:j]):
            diff = abs(u-v)
            if (diff&-diff)*D > diff:
                assert (i,j) == (0,21)
                print('finite binary separation failure', i, j)
                return True
    raise AssertionError


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    rho = Q(2048,2187)
    assert Q(54,100)/rho < Q(58,100)
    assert Q(42,100)/rho**3 > Q(46,100)
    assert Q(1,2)/rho < Q(54,100)
    assert verify(79335,125743,1700,1,1)
