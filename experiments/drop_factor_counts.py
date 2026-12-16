"""Checks for Drop-factor-counts.md. Python 3, standard library only.

All constructed words are abstract finite parity itineraries. A final
coefficient record is necessary for a first drop. It is not sufficient.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb, gcd


def logs(x, terms=180):
    # Positive odd-power expansion with geometric tail.
    v = F(x-1,x+1)
    lo = sum(2*v**i/i for i in range(1,2*terms,2))
    return lo, lo + 2*v**(2*terms+1)/(1-v*v)


L2,U2 = logs(2)
L3,U3 = logs(3)
LOW,HIGH = L3/U2, U3/L2


@lru_cache(None)
def size(t):
    """The first integer k with 2^k > 3^t. Certify each large floor."""
    if t < 4096:
        return (3**t).bit_length()
    lo,hi = (t*LOW)//1, (t*HIGH)//1
    assert lo == hi, "increase log precision"
    return lo+1


def shape(n,s):
    """Return min, max and the two lower generator multiplicities and weights."""
    assert s >= 0 and n >= size(s)
    l,a,d,c = 1,0,1,1
    while True:
        assert l*c-a*d == 1
        j,t = l+d, a+c
        if j < size(t):
            d,c = j,t
        elif n*t < j*s:
            l,a = j,t
        else:
            break
    u,v = n*t-s*j, l*s-a*n
    assert u >= 0 and v >= 0
    assert (u*l+v*j,u*a+v*t) == (n,s)
    assert u+v == c*n-d*s
    assert l == size(a) and j == size(t)
    return n-size(s)+1,u+v,(u,a),(v,t)


def allowed_unbordered(n,s,r):
    return r == 1 or (s != 0 and (n,s) != (2*r,r))


def atom(t):
    return '1'*t+'0'*(size(t)-t)


def make_word(n,s,r):
    """Materialize a small example. For large n use shape only."""
    lo,hi,(u,a),(v,t) = shape(n,s)
    assert lo <= r <= hi
    parts = [a]*u+[t]*v
    while len(parts)>r:
        z = parts.pop()
        parts[0] += z
    steps = sum(map(size,parts))
    assert steps <= n
    for j in range(1,r):
        while parts[j] and steps < n:
            steps -= size(parts[0])+size(parts[j])
            parts[j] -= 1
            parts[0] += 1
            steps += size(parts[0])+size(parts[j])
    assert steps == n and sum(parts) == s
    if r >= 2 and set(parts) == {2}:
        parts[:2] = [0,4]
    words = list(map(atom,parts))
    if r >= 2 and len(set(parts)) == 1 and parts[0] >= 3:
        t = parts[0]
        words[0] = '110'+'1'*(t-2)+'0'*(size(t)-t-1)
    words.sort(key=lambda w: (len(w),w), reverse=True)
    return ''.join(words)


def records(w):
    """Strict record minima, tracked without floating-point logarithms."""
    prod,top,bottom = 1,1,1
    indices = []
    for t,b in enumerate(w,1):
        if b == '1':
            prod *= 3
        if prod*bottom < top*2**t:
            indices.append(t)
            top,bottom = prod,2**t
    return indices


def unbordered(w):
    return all(w[:i] != w[-i:] for i in range(1,len(w)))


def contracted_count(n,s):
    if n <= 0 or not 0 <= s <= n or 3**s >= 2**n:
        return 0
    return comb(n,s)


@lru_cache(None)
def atoms(n,s):
    total = contracted_count(n,s)
    if not total:
        return 0
    for k in range(1,n):
        for j in range(min(k,s)+1):
            total -= atoms(k,j)*contracted_count(n-k,s-j)
    assert total >= 0 and total % n == 0
    return total//n


@lru_cache(None)
def ordered(n,s,r):
    if r == 0:
        return int((n,s) == (0,0))
    if not contracted_count(n,s) or r > n-s:
        return 0
    if r == 1:
        return atoms(n,s)
    return sum(atoms(k,j)*ordered(n-k,s-j,r-1)
               for k in range(1,n-r+2) for j in range(min(k,s)+1))


def mobius(d):
    if d == 1:
        return 1
    return -sum(mobius(j) for j in range(1,d) if d % j == 0)


def necklaces(n,s,r):
    g = gcd(gcd(n,s),r)
    total = sum(mobius(d)*ordered(n//d,s//d,r//d)
                for d in range(1,g+1) if g%d == 0)
    assert total >= 0 and total % r == 0
    return total//r


def check_small(bound=16):
    seen,primitive,no_border = (defaultdict(set) for _ in range(3))
    total = records_seen = witnesses = 0
    by_cut, prim_at_cut = Counter(), Counter()
    for n in range(1,bound+1):
        for code in range(2**n):
            w = format(code,'0%db'%n)
            s = w.count('1')
            cuts = records(w)
            total += 1
            if not cuts or cuts[-1] != n:
                continue
            records_seen += 1
            key,r = (n,s),len(cuts)
            seen[key].add(r)
            by_cut[n,s,r] += 1
            if w not in (w+w)[1:-1]:
                primitive[key].add(r)
                prim_at_cut[n,s,r] += 1
            if unbordered(w):
                no_border[key].add(r)
            # Independent cyclic characterization of all marked cuts.
            for j in range(1,n+1):
                seq = w[j:]+w[:j]
                hit = all(3**seq[-k:].count('1') < 2**k for k in range(1,n+1))
                assert hit == (j in cuts)
        for s in range(n+1):
            if 3**s >= 2**n:
                continue
            lo,hi,_,_ = shape(n,s)
            opts = set(range(lo,hi+1))
            simple = {r for r in opts if allowed_unbordered(n,s,r)}
            assert seen[n,s] == opts
            assert no_border[n,s] == primitive[n,s] == simple
            rotation_total = 0
            for r in range(1,n+1):
                f = ordered(n,s,r)
                assert f == by_cut[n,s,r]
                assert r*necklaces(n,s,r) == prim_at_cut[n,s,r]
                assert n*f % r == 0
                rotation_total += n*f//r
            assert rotation_total == comb(n,s)
            for r in opts:
                w = make_word(n,s,r)
                assert len(w) == n and w.count('1') == s
                cuts = records(w)
                assert len(cuts) == r and cuts[-1] == n
                assert unbordered(w) == (r in simple)
                witnesses += 1
    print("Small binary words, final records, constructed witnesses",
          total,records_seen,witnesses)
    for r in range(1,4):
        w = make_word(15,9,r)
        f = ordered(15,9,r)
        print("Cuts, ordered lists, all rotations, primitive classes",
              r,f,15*f//r,necklaces(15,9,r))
        carry = 0
        for j,b in enumerate(w):
            if b == '1':
                carry = 3*carry + 2**j
        x = (-carry*pow(3**9,-1,2**15)) % 2**15
        trajectory = [x]
        for bit in w:
            y = trajectory[-1]
            assert y % 2 == int(bit)
            trajectory.append((3*y+1)//2 if y % 2 else y//2)
        drop = next(t for t,y in enumerate(trajectory) if y < x)
        cuts = records(w)
        assert drop == cuts[0]
        print("Example (15,9), atoms",r,w,"cuts",cuts,"least start",x,
              "values at cuts",[trajectory[t] for t in cuts])


def audit_floor():
    # Check the finite part and starting inequality of the least-lift bound.
    for k in range(1,128):
        for s in range(k):
            if 3**s < 2**k:
                diff = 3*(2**k-3**s)*2**k - 4*s*3**s
                assert diff >= 0 and (diff == 0) == ((k,s) == (2,1))
    assert 400**10*128**143 < 2**(1260)
    assert L3 > 1 and L2 > F(1,2)
    print("Least-lift bound checked up to 127 and at the analytic cutoff.")


def periods(limit):
    # Same labels and scaled-gap cutoff as Shared-lifts.md.
    B,A,D,C = 10439860591,6586818670,103768467013,65470613321
    assert B*C-A*D == 1 and A*U3 < B*L2 and C*L3 > D*U2
    cap = F(1243,10000)
    assert 2**71*(L2-F(A,B)*U3) > cap
    dist = Counter()
    one = []
    for i in range(1,limit//B+1):
        for j in range(1,(limit-i*B)//D+1):
            n,s = B*i+D*j,A*i+C*j
            lo = 2**71*(L2-F(s,n)*U3)
            hi = 2**71*(U2-F(s,n)*L3)
            if lo >= cap or hi <= 0:
                continue
            assert 0 < lo < hi < cap
            small,big,_,_ = shape(n,s)
            assert small == 1 and big <= i
            dist[big] += 1
            if big == 1:
                one.append((n,s))
    print("Through",limit,"surviving count pairs",sum(dist.values()),
          "histogram of maximum atom counts",sorted(dist.items()))
    print("Forced single atoms",sorted(one))
    return sum(dist.values())


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    check_small()
    audit_floor()
    assert periods(2**40) == 30 and periods(2**41) == 115
    n,s = 58747876685935641174643852319853461199,37065783360303743706198517700062797662
    assert shape(n,s)[:2] == (1,1)
    assert 0 < n*(n*L2-s*U3) < n*(n*U2-s*L3) < L3 and gcd(n,s) == 1
    print("38-digit count pair forces a single atom.")
