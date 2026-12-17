"""Integer tests for Decode-density.md. No real logs or estimated entropies."""
from fractions import Fraction as Q
from itertools import combinations
from math import prod
from gaps_many import data


def distortion(q):
    return max(q, 1/q)


def test(w, ell):
    s, n = len(w), sum(w)
    A, y, h = data(w)
    A += [n + v for v in A[1:]]
    P = (3**ell).bit_length() - 1
    d = [A[i+ell]-A[i]-P for i in range(s)]
    for r in (2,3,7):
        turns, shift = divmod(r*ell,s)
        new_p = r*P-turns*n
        new_d = [A[i+shift]-A[i]-new_p for i in range(s)]
        assert shift*n-new_p*s == r*(ell*n-P*s)
        assert all(v == sum(d[(i+k*ell)%s] for k in range(r))
                   for i,v in enumerate(new_d))
        assert sum(map(bool,new_d)) <= r*sum(map(bool,d))
    z = [(y[(i+ell)%s] << max(0, a))-(y[i] << max(0, -a))
         for i, a in enumerate(d)]
    T = [w[i]+max(0, -a)-max(0, -d[(i+1)%s]) for i, a in enumerate(d)]
    assert min(z) > 0 and min(T) > 0 and sum(T) == n
    assert sum(d) == ell*n-P*s
    # Exponentiate (2) base two.
    U = [distortion(Q(z[(i+1)%s] << t, 3*z[i])) for i, t in enumerate(T)]
    K, D = Q(3**ell, 2**P), Q(2**n, 3**s)
    assert prod(U) <= D*((K*D-1)/(K-1))**(2*((s+ell-1)//ell))
    B = min(6, s)
    sep = min(distortion(Q(3**u, 1 << t))
              for u in range(1, B)
              for t in ((3**u).bit_length()-1, (3**u).bit_length()))
    for i in range(s):
        if prod((U+U)[i:i+B-1]) < sep:
            assert len(set((z+z)[i:i+B])) == B

    # One symbol per mismatch, including the gap crossing the boundary.
    sym = [None]*s
    nz = [j for j in range(s) if d[j]]
    for j, k in zip(nz, nz[1:]+[s+nz[0]]):
        sym[j] = (sum((T+T)[j:k]), d[k%s]-d[j])
    assert sum(sym[j][0] for j in nz) == n
    assert sum(abs(sym[j][1]) for j in nz) <= 2*(n-s)
    L = 1
    while 3**L <= max(z):
        L += 1
    checks = blanks = 0
    for i in range(s):
        for length in (1, 4, L):
            M = 3**length
            packet = [(r, sym[(i-r)%s]) for r in range(1, length+1)
                      if sym[(i-r)%s] is not None]
            value = 0
            if not packet:
                blanks += 1
            for u, (r, (gap, change)) in enumerate(packet):
                if u == 0:
                    v = d[(i-r)%s]
                    t = sum(T[j%s] for j in range(i-r, i))
                else:
                    v -= change
                    t += gap
                eps = (1 << max(0,v))-(1 << max(0,-v))
                value += 3**(r-1)*eps*pow(2, -t, M)
            assert value*h % M == z[i] % M
            if length == L:
                assert value*h % M == z[i]
            checks += 1
    return checks, blanks


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    assert 3**12 > 2**19 and 3**5 < 2**8
    assert 750*1200*2*903 < 2**31 and Q(31,250) < Q(19,12)/Q(239,20)
    comparisons = checks = blanks = 0
    for s in range(3, 10):
        n = (3**s).bit_length()
        for cuts in combinations(range(1,n), s-1):
            w = tuple(b-a for a,b in zip((0,)+cuts, cuts+(n,)))
            if any(w[i:]+w[:i] <= w for i in range(1,s)):
                continue
            for ell in range(1,s):
                c, b = test(w, ell)
                comparisons += 1
                checks += c
                blanks += b
    print('phase comparisons, windows, blank windows', comparisons, checks, blanks)
    for s, n in [(41, 65), (306, 485)]:
        w = [n*(j+1)//s-n*j//s for j in range(s)]
        for r in (0, 15):
            w[:r] = sorted(w[:r])
            print('inverse', s, n, r, test(w, pow(n,-1,s)))
