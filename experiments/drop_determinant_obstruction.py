"""Exact checks for Drop-determinant-obstruction.md. Python 3.10+."""
from collections import Counter, defaultdict
from itertools import combinations
from math import gcd, lcm


def offset(w):
    c = 0
    for i, bit in enumerate(w):
        if bit == "1":
            c = 3*c + 2**i
    return c


def balanced(n, s):
    return "".join(str((i+1)*s//n - i*s//n) for i in range(n))


def states(w):
    """Full-period offsets at all rotations, scaled by the common T."""
    T = 2**len(w) - 3**w.count("1")
    assert T > 0
    a = [offset(w)]
    for b in w:
        assert a[-1] % 2 == int(b)
        a.append((3*a[-1]+T)//2 if b == "1" else a[-1]//2)
    assert a[0] == a.pop()
    return T, a


def cyclic_starts(w, a, j):
    """All odd children of landing j, including starts before the printed cut."""
    return [i % len(w) for i in range(j-len(w)+1, j)
            if w[i] == "1" and a[j] < a[i] == min(a[r] for r in range(i, j))]


def check(w):
    T, a = states(w)
    n, s = len(w), w.count("1")
    if min(a) < 32*T or len(set(a)) < n:
        return None
    m = a.index(min(a))
    w = w[m:]+w[:m]
    a = a[m:]+a[:m]+[a[m]]
    h = T//gcd(T, a[0])
    assert all(T//gcd(T, v) == h for v in a)

    def defect(i, j):
        return 2**(j-i) - 3**w[i:j].count("1")

    def denominator(i, j):
        A, B = w[i:j], w[j:]+w[:i]
        D_B = 2**len(B) - 3**B.count("1")
        assert a[i]-a[j] == defect(i, j)*offset(B) - D_B*offset(A)
        den = T//gcd(T, a[j]-a[i])
        assert den == h//gcd(h, defect(i, j))
        return den

    landings = defaultdict(list)
    for i in range(1, n):
        if w[i] == "1":
            j = next(j for j in range(i+1, n+1) if a[j] < a[i])
            landings[j].append(i)
    assert len(landings) == n-s
    arcs = {}
    gaps = {}
    for j, xs in landings.items():
        if len(xs) >= 2:
            for i in xs:
                gaps[i] = denominator(i, j)
        for i, r in zip(xs, xs[1:]):
            assert a[i] < a[r] and min(a[i+1:r+1]) == a[r]
            arcs[i] = (r, j, w[i:r].count("1"), denominator(i, r))
    J = len(arcs)
    assert J == 2*s-n-1 and J > 0
    children = defaultdict(list)
    for i, (r, _, d, _) in arcs.items():
        inside = [u for u, (v, *_) in arcs.items() if i < u < v < r]
        assert 1+len(inside) == 2*d-(r-i)
        containers = [u for u, (v, *_) in arcs.items() if u < i < r < v]
        if containers:
            children[max(containers)].append(i)
        for u, (v, *_) in arcs.items():
            assert not i < u < r < v
    roots = J-sum(map(len, children.values()))
    assert roots > 0

    # Check the local identities and exact recovery for each relevant link.
    parent = {}
    leaves = []
    branches = []
    for i, (r, j, d, den) in arcs.items():
        if not children[i]:
            leaves.append(i)
            assert w[i:r] in ("1", "110")
            assert defect(i, r) == -1 and den == h
        elif len(children[i]) == 1:
            u, = children[i]
            parent[u] = i
            v, q, e, inner = arcs[u]
            assert d-e in (2, 3) and r-i-v+u == 2*(d-e)-1
            g = gcd(defect(i, r), defect(u, v))
            assert (1 if d-e == 2 else 5) % g == 0
            assert lcm(den, inner) == h//gcd(g, h)
            assert v < q <= r and defect(v, q) in (1, 7)
            assert lcm(gaps[i], gaps[r], gaps[u], gaps[v]) == h
        else:
            branches.append(i)
    chains = []
    for i in leaves+branches:
        chain = [] if i in leaves else [i]
        while i in parent:
            i = parent[i]
            chain.append(i)
        chains.append(chain)
    assert len(leaves)+sum(map(len, chains)) == J

    for size in (2, 4):
        certificates = len(leaves)
        for chain in chains:
            for i in range(0, len(chain)-size+1, size):
                block = chain[i:i+size]
                if size == 4:
                    assert any(arcs[v][2]-arcs[u][2] == 2
                               for u, v in zip(block, block[1:]))
                    assert lcm(*(arcs[u][3] for u in block)) == h
                certificates += 1
        assert (2*size-1)*certificates >= J+(size-1)*roots

    # All factors of the small test h, plus the exceptional 5 in the large examples.
    parents = {i: v for v in arcs for i in children[v]}
    groups = [children[v] for v in arcs if children[v]]
    groups.append([i for i in arcs if i not in parents])
    assert len(groups[-1]) == roots
    for p in prime_factors(h) if h < 10**9 else [5]:
        assert h % p == 0
        marks = {i for i, den in gaps.items() if (h//den) % p != 0}
        bad = {i for i in arcs if i not in marks and arcs[i][0] not in marks}
        seen = set()
        for group in groups:
            endpoints = set(group) | {arcs[i][0] for i in group}
            support = endpoints & marks
            assert not seen & support
            seen.update(support)
            size, z = len(group), len(support)
            missing = parents.get(group[0]) in bad
            assert sum(i not in bad for i in group) + (missing and size == 1) <= 2*z
            assert sum(i in leaves for i in group) <= z+size-1-(missing and size >= 2)
        assert seen == marks and 3*len(marks) >= 2*s-n
        assert 15*len(marks) > 2*s
    return h, J, roots


def prime_factors(h):
    p = 2
    while p*p <= h:
        if h % p == 0:
            yield p
            while h % p == 0:
                h //= p
        p += 1
    if h > 1:
        yield h


def examples():
    w = "1"*12 + "0"*6 + "110010" + balanced(30, 19)
    T, a = states(w)
    assert (len(w), w.count("1"), T, a[0]) == (
        54, 34, 1337216809815415, 277961902768956041)
    assert 65*T < min(a) < 66*T and check(w)[0] == T
    assert cyclic_starts(w, a, 24) == [0, 22]
    assert cyclic_starts(w, a, 22) == [1, 18]
    assert [(i, r) for j in range(1, 23)
            for i, r in zip(cyclic_starts(w, a, j), cyclic_starts(w, a, j)[1:])
            if 0 < i < r < 22 and not 1 < i < r < 18] == [(1, 18)]
    assert [gcd(T, a[j]-a[i]) for i, j in ((0, 22), (1, 18))] == [5, 5]
    assert gcd(T, a[18]-a[22]) == 1
    assert a[24] < a[0] < a[22] == min(a[1:24])
    assert a[22] < a[1] < a[18] == min(a[2:22])
    assert min(a[19:22]) > a[18]
    assert T % 25 == 15

    w = "1"*14 + "0"*8 + "1"*6 + "0"*4 + balanced(49, 31)
    T, a = states(w)
    assert (len(w), w.count("1"), T, a[0]) == (
        81, 51, 264157676153700583101605, 59835596667500880237226843)
    assert 67*T < min(a) < 68*T and check(w)[0] == T
    starts = cyclic_starts(w, a, 32)
    assert starts == [0, 22]
    assert T % 25 == 5 and all(gcd(T, a[i]-a[32]) == 5 for i in starts)
    print("Both examples of cancellation at 5 passed.")


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    assert 97**5 < 2**8 * 32**5  # log2(3+1/32) < 8/5
    assert 3**7 > 2**11
    assert gcd(217*139, 5*11*17) == 1
    examples()
    counts = Counter()
    # Exponent words of 17 odd steps, ten 2s and seven 1s, up to rotation.
    for twos in combinations(range(17), 10):
        exponents = "".join("2" if i in twos else "1" for i in range(17))
        if any(exponents > exponents[i:]+exponents[:i] for i in range(1, 17)):
            continue
        counts["necklaces"] += 1
        w = "".join("10" if e == "2" else "1" for e in exponents)
        record = check(w)
        if record is not None:
            h, J, roots = record
            counts["checked"] += 1
            counts["arcs"] += J
            counts["root arcs"] += roots
    assert counts == {"necklaces": 1144, "checked": 1144, "arcs": 6864,
                      "root arcs": 2579}
    print(dict(counts))


if __name__ == "__main__":
    main()
