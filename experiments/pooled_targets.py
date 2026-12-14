"""Reproducible finite checks and rigorous enclosures for the all-time profile."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import isqrt, ceil
import json

from residue_operator import T

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

RATIOS = (Q(3, 2), Q(2), Q(10), None)  # None denotes infinity


def words(t):
    """All exact affine maps x -> (q*x+c)/2^t and their endpoint residues."""
    for word in product([0, 1], repeat=t):
        q, c = 1, 0
        for i, bit in enumerate(word):
            if bit:
                q, c = 3*q, 3*c + 2**i
        assert 0 <= c < 2**t*q
        yield q, c, c*pow(2**t, -1, q) % q


def finite_test():
    tests = 0
    for X in (1, 2, 3, 5, 7, 11, 31, 60, 127, 500, 1537):
        xs = set(range(1, X+1))
        for t in range(11):
            den = 2**t
            exact, approx = set(), set()
            for q, c, a in words(t):
                lo, hi = c//den+1, (q*X+c)//den
                start = lo+(a-lo) % q
                exact.update(range(start, hi+1, q))
                approx.update(range(a or q, q*X//den+1, q))
            assert exact == xs and len(approx ^ exact) <= 2*den
            tests += 1
            xs = {T(n) for n in xs}
    return tests


def dense(l):
    """No pruning. Evaluate every residue against every compatible word."""
    heights = [0]*3**l
    for t in range(l+1):
        for q, _, a in words(t):
            for j in range(a, len(heights), q):
                heights[j] = max(heights[j], q << (l-t))
    assert min(heights) == 2**l
    return {str(r): Q(sum(min(h, int(r*2**l)) if r else h for h in heights), 6**l)
            for r in RATIOS}


def envelope(nodes, l):
    """Integrate height above ancestors on nested ternary cylinders."""
    totals = {str(r):0 for r in RATIOS}
    lo, hi = 0, 0
    # Enclose h^(3/2) from below to 60 binary places. h is scaled by 2^l.
    scale = 1 << 60
    def power(h):
        return isqrt((h**3*scale**2) >> (3*l))
    for (q, a), t in nodes.items():
        parent, p = 0, q//3
        while p:
            u = nodes.get((p, a % p))
            if u is not None:
                parent = max(parent, p << (l-u))
            p //= 3
        h = q << (l-t)
        if h <= parent:
            continue
        weight = 3**l//q
        delta = power(h)-power(parent)
        lo += (delta-1)*weight
        hi += (delta+1)*weight
        for r in RATIOS:
            cap = min(h, int(r*2**l)) if r else h
            totals[str(r)] += max(0, cap-parent)*weight
    return ({k:Q(v, 6**l) for k,v in totals.items()},
            Q(lo, scale*3**l), Q(hi, scale*3**l))


def tail(frontier, l, stop=1024):
    # Only strictly expanding prefixes can add height. After l, deliberately
    # ignore duplicate cylinders. Every extension can add <= 2^(-t)/3.
    counts = Counter(q for q,_ in frontier)
    sums = {str(r): Q() for r in RATIOS}
    for t in range(l+1, stop+1):
        den = 1 << t
        nxt = Counter()
        for q, n in counts.items():
            if q > den:
                nxt[q] += n
            if 3*q > den:
                nxt[3*q] += n
        counts = nxt
        # For finite r the increment is also at most (r-1)/q. Compute
        # the sum of the smaller bounds with one common denominator.
        top = max(counts)
        for r in RATIOS:
            extra = sum(n*min(2*top, int(6*(r-1))*den*(top//q))
                        for q,n in counts.items()) if r else 2*top*sum(counts.values())
            sums[str(r)] += Q(extra, 6*top*den)
    gamma = Q(63, 64)
    assert (Q(5, 4)**5*Q(2, 3)**3 < gamma**5 and Q(3**3, 2**5)<gamma**5)
    return {k:v+64*gamma**(stop+1) for k,v in sums.items()}


def profiles(l):
    frontier = {(1, 0)}
    nodes = {(1, 0):0}
    samples = {}
    prev = None
    for t in range(1, l+1):
        nxt = set()
        for q, a in frontier:
            for p, b in ((q,a),(3*q,3*a+1)):
                if p <= 2**t:
                    continue
                key = (p, (b+(b % 2)*p)//2)
                if key not in nodes:
                    nodes[key] = t
                    nxt.add(key)
        frontier = nxt
        if t<=8 or t in (12,16,20,l-1,l):
            values, low, high = envelope(nodes,t)
            if t==l-1:
                prev = low
            if t<=8:
                assert values == dense(t)
            samples[t] = dict(nodes=len(nodes), frontier=len(frontier),
                              exact={k:str(v) for k,v in values.items()})
    error = tail(frontier,l)
    # gamma^2 = (2 + sqrt(3))/4, gamma < 965926/1000000.
    scale = 10**6
    g = Q(965926,scale)
    assert 4*g*g-2>0 and (4*g*g-2)**2 > 3 and Q(14,15)**32<Q(1,8)
    assert high >= prev
    residual = Q(2,3)*(high-prev)*g/(1-g)
    interval = {k:[int(v*scale), ceil((v+min(error[k],residual))*scale)]
                for k,v in values.items()}
    return dict(truncation=l, finite_profiles=samples, tail_dp_through=1024,
                enclosure_units='millionths, rounded outwards. None means uncapped',
                operator_tail_upper=ceil(residual*scale),
                word_tail_upper={k:ceil(v*scale) for k,v in error.items()},
                limit_enclosures=interval)


def refine(f, q, c, floor):
    """One application of the height operator. Input heights use a shared
    denominator given by the stage, supplied below as the baseline."""
    m = len(f)
    out = []
    for y in range(3*m):
        z = 2*y
        out.append(max(floor if y%q==c else 0, f[z % m],
                       3*f[((z-1)//3) % m] if z%3==1 else 0))
    return out


def restricted():
    checks = 0
    for q in (1,3,9,27):
        for c in range(q):
            f = [int(y==c) for y in range(q)]
            exact = set()
            for t in range(7):
                m, den = q*3**t, 2**t
                heights = [0]*m
                for u in range(t+1):
                    for p, carry, _ in words(u):
                        a = (p*c+carry)*pow(2**u,-1,p*q) % (p*q)
                        for j in range(a,m,p*q):
                            heights[j] = max(heights[j],p << (t-u))
                assert f==heights
                X, H = 421, 777
                for n in range(c or q, X+1, q):
                    x = n
                    for _ in range(t):
                        x = T(x)
                    if x<=H:
                        exact.add(x)
                approx = {y for y in range(1,H+1) if den*y<=X*f[y % m]}
                mass = sum(min(h*X,H*den) for h in f)
                # Layer counting, then the affine correction.
                assert abs(len(approx)*den*m-mass) <= (2*den-1)*den*m
                assert len(exact ^ approx) <= 2*(2*den-1)
                checks += 1
                if t < 6:
                    f = refine(f,q,c,2*den)
    # An odd predecessor can be taken only if 2y = 1 (mod 3).
    # A perturbation supported at 0 mod 3 activates disjoint branches.
    def step(f):
        return [max(2, f[(2*y)%3], 3*f[((2*y-1)//3)%3] if y%3==2 else 0)
                for y in range(9)]
    f, g = [6,1,1], [4,1,1]
    for p in (1,2):
        assert sum(abs(a**p-b**p) for a,b in zip(step(f),step(g))) == (
            3*2**p*sum(abs(a**p-b**p) for a,b in zip(f,g)))
    # Count exceptions to pairwise disjointness at small h.
    collisions = {}
    for h in (4,6,8,10):
        q = 3**h
        params = [(p*pow(2**t,-1,q)%q, b*pow(2**t,-1,q)%q)
                  for t in range(h//4+1) for p,b,_ in words(t)]
        bad = sum(len({(u*c+v)%q for u,v in params})<len(params) for c in range(q))
        assert bad <= 2*24**(h//4)
        collisions[h] = dict(modulus=q, words=len(params), exceptional=bad)
    return dict(operator_checks=checks, equality_examples=[1,2], collisions=collisions)


def pooled(H):
    """Raw forward iterates including all excursions, with shared tails cached."""
    seen = set()
    total = 0
    results = {}
    for seed in range(1,H+1):
        x, t = seed, 0
        while x not in seen:
            assert t < 2000, 'unresolved path'
            seen.add(x)
            total += x<=H
            x = T(x)
            t += 1
        if seed in (1, 27, 1000, 10000, 100000, 500000, H):
            results[seed] = total
    assert total==H
    return dict(H=H,targets_by_seed_limit=results,distinct_states=len(seen))


if __name__=='__main__':
    print(json.dumps(dict(exact_image_tests=finite_test(), restricted=restricted(), pooled=pooled(10**6),
                          profile=profiles(24)),indent=2))
