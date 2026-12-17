"""Exact identities and rational margins for Decode-entropy.md. Python 3.10+."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations
from math import prod
from gaps_many import data


def ln_unit(x):
    assert 1 <= x <= 2
    y = (x-1)/(x+1)
    low = 2*sum(y**j/j for j in range(1, 61, 2))
    return low, low+2*y**61/(61*(1-y*y))


L2, U2 = ln_unit(Q(2))


def log_bounds(x):
    x = Q(x)
    r = x.numerator.bit_length() - x.denominator.bit_length()
    r -= x < Q(2)**r
    a, b = ln_unit(x/Q(2)**r)
    return r+a/U2, r+b/L2


def margins():
    # Use rounded alpha endpoints to keep the rational logs compact.
    lo = Q('1.58496250072')
    hi = Q('1.58496250073')
    assert lo < log_bounds(3)[0] < log_bounds(3)[1] < hi
    log = lambda x: log_bounds(x)[1]
    # u H_2(1/u) = log u + (u-1) log(u/(u-1)) is increasing.
    hu = log(hi)+(hi-1)*log(hi/(hi-1))
    for lam, p, limit in [(Q('.02'), Q('.001'), Q('1.58492')),
                          (0, Q('.00174'), Q('1.58479'))]:
        # ln(e)=1.
        def C(q):
            return (p*log(1/p)+(1-p)*log(1/(1-p))
                    +p*(log(q*(2*(hi-1)+p)/p)+1/L2))
        assert (1+lam)*(hu+C(2))+C(3) < limit < lo
    for alpha in (lo, hi):
        def cross(ref, p):
            v = (alpha-1-p)/2
            return sum(z*log_bounds(Q(10**6, r))[z >= 0]
                       for z, r in zip((1-p-v,p,v), ref))
        for p in (0, Q('.1433')):
            assert cross((635869,143300,220831),p)+2*p < Q('1.5848') < lo
        for p in (0, 1):
            cost = cross((552604,309830,137566),p)
            f, w = Q('.01755'), Q(1755,30983)
            cost += 2*f*log(1/w)+2*(p-f)*log_bounds(1/(1-w))[p >= f]
            assert cost < Q('1.58487') < lo
    print('four entropy thresholds certified')


def mass(rows):
    return prod(k**k for k in Counter(rows).values())


def trits(bound):
    e = 0
    while 3**e < bound:
        e += 1
    return e


def check(word):
    s = len(word)
    A, y, h = data(word)
    n = A[-1]
    assert 3**s < (1 << n) < 2*3**s
    A.extend(n+z for z in A[1:])
    tested = pure = 0
    inv = pow(h, -1, 27)
    for ell in range(1,s):
        for P in range(ell*n//s-1,ell*n//s+2):
            t = ell*n-P*s
            if not 1 <= abs(t) <= s:
                continue
            d = [A[i+ell]-A[i]-P for i in range(s)]
            z = [(y[(i+ell) % s] << max(d[i],0))-(y[i] << max(-d[i],0))
                 for i in range(s)]
            V = [x*(-1 if a < 0 and a % 2 else 1) for x,a in zip(z,d)]
            idx = [(i+1) % s for i in range(s)]
            C = [(word[i], word[(i+ell) % s]) for i in range(s)]
            allodd = t % 2 and all(a % 2 for a in word)
            rises = falls = 0
            for i,j in enumerate(idx):
                a,b = C[i]
                di, dj = d[i],d[j]
                T = a+max(0,-di)-max(0,-dj)
                assert T >= 1 and dj-di == b-a
                eps = (1 << max(di,0))-(1 << max(-di,0))
                u = 3*z[i]+h*eps
                assert u == (z[j] << T)
                if dj:
                    assert T == (u & -u).bit_length()-1
                    if abs(dj)==1 and a%2:
                        predicted = 1-2*((1+max(-di,0)-T)%2)
                        assert dj == predicted
                    else:
                        assert 1+abs(b-a) <= max(a,b)
                else:
                    assert T == max(a,b)
                F = eps*(-1 if max(-di,0)%2 else 1)
                assert (-2)**T * V[j] == (-1)**a*(3*V[i]+h*F)
                v, vp = V[i]*inv % 27, V[j]*inv % 27
                assert vp % 3 == ((-1)**a * (di%2)) % 3
                if di%2:
                    assert F == (1 << abs(di))-1
                    r = 2*v + a+b + 1-abs(dj)
                    assert r%2 == 0
                    assert ((-1)**a*vp-1-3*(r//2))%9 == 0
                else:
                    assert (vp//3-(-1)**a*(v+di//2))%3 == 0
                if allodd:
                    assert di%2 and dj%2
                    W, U = (a+b)//2, (1 if dj>0 else -1)*(b-a)//2
                    assert (vp-2-6*(W-(abs(dj)-1)//2))%9 == 0
                    if max(word) == 3:
                        assert (W==2) == (U!=0)
                        assert (U < 0) == (abs(di) > abs(dj))
                        rises += abs(di) < abs(dj)
                        falls += abs(di) > abs(dj)
            assert rises == falls
            L = trits(2*max(map(abs,V))+1)
            J = max(L,trits(max(y)+1))
            D = [d[j] for j in idx]
            # Exponentiate s times (5) to avoid any floating-point test.
            md = mass(D)
            mdc = mass(zip(D,C))
            for q in (1,2,3):
                R = [V[j]*inv % (3**q) for j in idx]
                mr = mass(zip(D,R))
                mrc = mass(zip(D,R,C))
                assert md * mdc**L * mrc**(J-L) <= md**L * mr**(J-L)
            tested += 1
            pure += bool(allodd)
    return tested, pure


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    margins()
    count = tested = pure = 0
    for s in range(2, 11):
        n = (3**s).bit_length()
        if n >= 2*s:
            continue
        for r in combinations(range(1,n),s-1):
            w = tuple(b-a for a,b in zip((0,)+r,r+(n,)))
            if any(w[i:]+w[:i] <= w for i in range(1,s)):
                continue
            a, b = check(w)
            count += 1
            tested += a
            pure += b
    print('primitive words, shifts, odd trit shifts', count, tested, pure)


def band(R, K, alphabet=(1, 3), denominator=1):
    # Cumulative numerator powers in [1,R] from the unique minimum.
    fw = bw = {0: 1}
    f, b = [1], [1]
    y = 1
    for i in range(K):
        y *= 3
        for sign in (1, -1):
            nxt = {}
            for a, count in (fw if sign == 1 else bw).items():
                for u in alphabet:
                    j = a + u
                    if sign == 1:
                        ok = 1 << j <= y and denominator*y <= R << j
                    else:
                        ok = y <= 1 << j and denominator << j <= R*y
                    if ok:
                        nxt[j] = nxt.get(j, 0) + count
            if sign == 1:
                fw = nxt
                f.append(sum(nxt.values()))
            else:
                bw = nxt
                b.append(sum(nxt.values()))
    return sum(x*y for x, y in zip(f, b[::-1]))


if __name__ == '__main__':
    assert 47*80000 < 5*2**20
    for alphabet, R, den, K, saving in [
            ((1,2,3), 383, 100, 20000, 25),
            ((1,2), 635, 100, 20000, 17),
            ((1,3,5,7), 5625, 100, 20000, 9),
            ((1,3), 233, 1, 40000, 5)]:
        B = band(R, K, alphabet, den)
        assert (B*B << saving) <= 3**K < (B*B << (saving+1))
        print('height ratio', Q(R, den), 'k', K, 'integer log saving', saving)
