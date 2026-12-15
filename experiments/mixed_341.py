"""Exact certificates for research/Mixed-341.md. Python 3, standard library."""
from collections import Counter
from fractions import Fraction
from heapq import heappop, heappush
from itertools import combinations
import json
from math import gcd

m = 11*31
M = m*m


def short_proof():
    # Independent finite proof of 163(u+v) <= 11N+23s.
    # Enumerate every gap word with charge at most 163, allowing even
    # those with earlier hits. Keeping the extra words is harmless.
    arcs = []
    counts = Counter()
    for k in range(1, 326//34 + 1):
        for E in range(k, (326-23*k)//11 + 1):
            charge = 11*E + 23*k - 163
            for cuts in combinations(range(1, E), k-1):
                c = sum(3**(k-1-j)*2**a for j, a in enumerate((0,)+cuts))
                if c % m:
                    continue
                inv = pow(2, -E, m)
                arcs.append((charge, 3**k*inv % m, (c//m)*inv % m))
                counts[k] += 1
    assert min(q for q, _, _ in arcs) == 18
    # Distances from 0, truncated at 163. Check the potential directly.
    d = [163]*m
    d[0] = 0
    for _ in range(9):
        for x in range(m):
            for charge, A, B in arcs:
                y = (A*x+B) % m
                d[y] = min(d[y], d[x]+charge)
    for x in range(m):
        for charge, A, B in arcs:
            y = (A*x+B) % m
            assert d[x]+charge >= (163 if y == 0 else d[y])
    return dict(gap_words_by_length=dict(counts), total=len(arcs),
                checked_edges=m*len(arcs), potential=d)


def through_hit(n, even_cost, odd_cost, toll, f, a=3):
    """Distances to and including the next odd edge leaving residue zero.

    The old potential f makes all edges nonnegative. Dijkstra runs
    backwards, initialized by the cost of the terminal odd edge.
    """
    inverse = pow(a, -1, n)
    terminal = odd_cost-toll+f[(n+1)//2]-f[0]
    assert terminal >= 0
    distance = [10**18]*n
    distance[0] = terminal
    queue = [(terminal, 0)]
    while queue:
        value, r = heappop(queue)
        if value != distance[r]:
            continue
        for x, cost, is_odd in (((2*r) % n, even_cost, False),
                                (((2*r-1)*inverse) % n, odd_cost, True)):
            if is_odd and x % m == 0:
                cost -= toll
            cost += f[r]-f[x]
            assert cost >= 0
            candidate = value+cost
            if candidate < distance[x]:
                distance[x] = candidate
                heappush(queue, (candidate, x))
    assert max(distance) < 10**18
    return distance


def certify(A, B, L, H, a=3):
    """Verify L*u + H*v <= A*N + B*s on every closed modular walk."""
    assert A > 0 and A+B > 0
    d = through_hit(m, A, A+B, 0, [0]*m, a)
    assert d[(m+1)//2] >= L
    for r in range(m):
        assert A+d[(r*(m+1)//2) % m]-d[r] >= 0
        assert A+B-L*(r == 0)+d[((a*r+1)*(m+1)//2) % m]-d[r] >= 0
    f = d*m
    g = through_hit(M, A, A+B, L, f, a)
    assert g[(M+1)//2] >= H
    p = [u+v for u, v in zip(f, g)]
    # Final verification does not depend on shortest-path correctness.
    half = (M+1)//2
    for r in range(M):
        assert A+p[(r*half) % M]-p[r] >= 0
        assert A+B-L*(r % m == 0)-H*(r == 0)+p[((a*r+1)*half) % M]-p[r] >= 0
    return dict(A=A, B=B, L=L, H=H, minimum_base_cost=d[(m+1)//2],
                minimum_residual_cost=g[(M+1)//2], checked_edges=2*M)


def words():
    # Each word starts at residue 0 modulo M. Missing positions have e=1.
    for length, twos in [(10230, []), (1955, [30]), (340, [90, 185]),
                         (255, [30, 155, 220]), (175, [0, 5, 100, 105, 170]),
                         (125, [0, 5, 40, 45, 50, 115, 120]),
                         (125, list(range(0, 50, 5))+[80, 85, 90]),
                         (150, list(range(0, 150, 5)))]:
        yield [1+(i in twos) for i in range(length)]
    for length, extras in [(90, {44: 2}), (55, {14: 2, 34: 3}),
                           (40, {4: 2, 24: 3, 34: 2}),
                           (30, {4: 2, 9: 2, 14: 3, 19: 2})]:
        yield [extras.get(i, 1+(i % 5 == 0)) for i in range(length)]
    yield [5, 3, 2, 1, 2, 1, 1]
    yield [8, 5, 2, 10, 8, 5, 12, 1]
    yield [4, 3, 16, 21, 1]
    yield [58, 56, 29, 1]


def walk(word, root=0, a=3):
    r = root
    u = v = 0
    for e in word:
        u += r % m == 0
        v += r == 0
        r = (a*r+1)*pow(2, -e, M) % M
    assert r == root
    return dict(s=len(word), N=sum(word), u=u, v=v, root=root,
                nonunit_exponents=[[i, e] for i, e in enumerate(word) if e != 1])


def line(P, Q):
    # Solve for A*x+B=L*y on both points with x=N/s and y=(u+v)/s.
    t, w = P['u']+P['v'], Q['u']+Q['v']
    A = w*P['s']-t*Q['s']
    B = t*Q['N']-w*P['N']
    L = Q['N']*P['s']-P['N']*Q['s']
    d = gcd(gcd(A, B), L)
    return A//d, B//d, L//d


def alternate():
    a = [8, 5, 2, 1]
    b = [2, 1, 1, 1, 1]
    pts = [walk(b, 40*m), walk(a+a+b+b+a+b+a),
           walk(b+[8, 5, 2, 3]+b), walk([5, 3, 2, 1, 2, 1, 1])]
    certificates = [certify(1, 10, 56, 0), certify(2, 20, 111, 7), certify(2, 20, 85, 85)]
    for j, c in enumerate(certificates):
        for p in pts[j:j+2]:
            assert c['A']*(p['N']+10*p['s']) == c['L']*p['u']+c['H']*p['v']
    return dict(vertices=pts, certificates=certificates)


def rational_example(word, b):
    c = E = 0
    for e in word:
        c = 3*c+(1 << E)
        E += e
    D = 2**E-3**len(word)
    assert b*D > 0 and gcd(D, m) == 1
    g = gcd(c, D)
    x, q = c//g, abs(D)//g
    numerators = []
    for e in word:
        assert x > 0 and x % 2 and gcd(x, q) == 1
        numerators.append(x)
        x, r = divmod(3*x+b*q, 2**e)
        assert r == 0
    assert x == numerators[0]
    u = sum(t % m == 0 for t in numerators)
    v = sum(t % M == 0 for t in numerators)
    assert 163*(u+v) == 11*E+23*len(word)
    return dict(sign=b, denominator=q, numerators=numerators, exponents=word,
                u=u, v=v)


def other_multipliers():
    words_by_map = {
        5: [[3, 1, 1, 3, 3, 1, 1, 1, 4, 2, 1, 1, 1, 1],
            [3, 4, 4, 1, 2, 1, 3, 2, 2, 5, 1]],
        7: [[3, 2, 1, 3, 3, 2, 1, 7, 3, 2, 1, 1, 3, 2, 1, 1],
            [5, 5, 7, 10, 3, 2, 1, 1]]}
    result = {}
    for a, pair in words_by_map.items():
        left, right = (walk(w, a=a) for w in pair)
        A, B, L = line(left, right)
        assert (A, B, L) == {5: (9, 12, 128), 7: (4, 31, 128)}[a]
        assert 2**left['N'] < a**left['s'] and 2**right['N'] > a**right['s']
        for p in (left, right):
            assert gcd(2**p['N']-a**p['s'], m) == 1
        result[a] = dict(vertices=[left, right], certificate=certify(A, B, L, L, a))
        assert result[a]['certificate']['minimum_base_cost'] == {5: 162, 7: 152}[a]
        assert (a*{5: M, 7: 3*M}[a]+1) % 4 == 2
        assert 2*L-A-B == {5: 235, 7: 221}[a]
    # A shortest period of 77 or more has at least 77 distinct odd states.
    upper = Fraction(1)
    for x in range(1, 154, 2):
        upper *= Fraction(5*x+1, x)
    assert upper**3 < 2**(7*77)
    assert (5*27+1)**3 < 2**7*27**3
    for x in range(1, 27, 2):
        y = x
        hits = 0
        for _ in range(76):
            hits += y % m == 0
            y = 5*y+1
            y //= y & -y
            if y == x:
                assert hits == 0
                break
    assert 22**12 < 2**35*3**12
    return result


def direct_balances(a, A, B, L, expected):
    # Independent proof that includes the optimal endpoint correction.
    # Search by relaxation. The proof itself uses just the final checks.
    half = (M+1)//2
    h = [0]*M
    edges = [(half*r % M, half*(a*r+1) % M,
              A+B-L*((r % m == 0)+(r == 0))) for r in range(M)]
    for sweep in range(1, 101):
        old = h.copy()
        for r,(x,y,c) in enumerate(edges):
            h[r] = max(h[r],h[x]-A,h[y]-c)
        if h == old:
            break
    assert min(h) == 0 and max(h) == expected
    tight = 0
    for r,(x,y,c) in enumerate(edges):
        assert h[x] <= h[r]+A and h[y] <= h[r]+c
        tight += (h[x] == h[r]+A)+(h[y] == h[r]+c)
    for b in ([1,-1] if a == 3 else [1]):
        n = {(3,1):7*M,(3,-1):M,(5,1):M,(7,1):3*M}[a,b]
        assert n % M == 0 and (a*n+b) % 4 == 2 and 2*L == A+B+expected
    return dict(a=a,A=A,B=B,L=L,sweeps=sweep,minimum=min(h),maximum=max(h),
                tight_edges=tight,checked_edges=len(edges)*2)


def main():
    # For the horizontal ray, no gap of length 1, 2 or 3 can occur
    # at any price. The final exponent has no effect on divisibility.
    assert pow(2, 10, m) == 1
    z = {1}
    sizes = []
    for k in range(1, 4):
        assert 0 not in z
        sizes.append(len(z))
        z = {(1+3*pow(2, -e, m)*r) % m for r in z for e in range(1, 11)}
    assert sizes == [1, 10, 85]
    points = [walk(w) for w in words()]
    assert all(p['v'] == 1 for p in points)
    assert points[0]['N'] == points[0]['s']
    assert (points[-1]['s'], points[-1]['N'], points[-1]['u']) == (4, 144, 1)
    checks = []
    for P, Q in zip(points, points[1:]):
        A, B, L = line(P, Q)
        assert A > 0 and L > 0
        assert not checks or Fraction(A, L) < Fraction(checks[-1]['A'], checks[-1]['L'])
        checks.append(certify(A, B, L, L))
    assert any((c['A'], c['B'], c['L']) == (11, 23, 163) for c in checks)
    assert 100**5 < 256*33**5
    assert (3*7*M+1) % 4 == (3*M-1) % 4 == 2
    for x in range(3, 33, 2):
        y = x
        while y >= x:
            y = (3*y+1)//2
            while y % 2 == 0:
                y //= 2
    examples = [rational_example(w, 1 if len(w) == 7 else -1)
                for w in words() if len(w) in (7, 30)]
    assert len(examples) == 2
    return dict(short=short_proof(), examples=examples, vertices=points, certificates=checks,
                horizontal_ray_reachability=sizes, fixed_price=alternate(),
                other_multipliers=other_multipliers(),
                balances=[direct_balances(*row) for row in
                          [(3,11,23,163,292),(5,9,12,128,235),(7,4,31,128,221)]])


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(main(), indent=2))
