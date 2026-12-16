"""Arithmetic for research/Cycle-period-divisors.md. No large orbit search."""
from csv import reader
from fractions import Fraction as F
from math import gcd
from pathlib import Path


def decode(s, n, g):
    """Exact inverse from a proposed terminal gap. O(s) time and storage.

    For small inputs only. The certificate below never calls this on
    the large candidate pairs. A return value gives odd states in
    chronological order, beginning at the minimum.
    """
    if not (s > 1 and s < n < 2*s and gcd(s, n) == 1 and g > 0):
        return None
    h = n-s
    gaps = [0]*s
    gaps[-1] = g
    i = s-1
    for _ in range(s-1):
        j = (i-h) % s
        a = 1 + (j+h >= s)
        gaps[j] = ((gaps[i] << a)+1)//3
        if gaps[j] == 0:
            return None
        i = j
    assert i == (s-1+h) % s and min(gaps) > 0
    y = sum(gaps)
    if y % 4 != 2:
        return None
    m = y//2
    x = []
    for d in gaps:
        z = y if y % 2 else y//2
        if z % 2 == 0 or z % 3 == 0 or not m <= z < 4*m:
            return None
        x.append(z)
        y += d
    assert y == 4*m and min(x) == m and len(set(x)) == s
    orbit = [x[(i*h) % s] for i in range(s)]
    total = 0
    for i, z in enumerate(orbit):
        u = 3*z+1
        e = (u & -u).bit_length()-1
        if u >> e != orbit[(i+1) % s]:
            return None
        total += e
    return orbit if total == n else None


def gap_bound(s, n, m_upper):
    r = pow(n, -1, s)
    return (2776*m_upper+1000*r*(s-r))//(1000*s)


def seed_count(s, n, x):
    h = n-s
    assert 0 < 2*h-s < s
    best, k, pairs, next_a = x, 0, 0, None
    j = s-1
    while 3**k < x:
        k += 1
        assert k < s
        j = (j-h) % s
        a = 1+(j+h >= s)
        if a == 1 and next_a is not None:
            assert next_a == 2
            pairs += 1
        next_a = a
        modulus = 3**k
        residues = 7**pairs * 3**(k-2*pairs)
        # The largest normalized state is either 1 or 2 mod 4.
        # Thus g is 3 or 2 mod 4. Use this extra test when cheaper.
        cost = min((x+modulus-1)//modulus, 2*((x+4*modulus-1)//(4*modulus)))
        best = min(best, residues*cost)
    return best


def main():
    # ln 2 = 2 atanh(1/3), with a geometric tail after four terms.
    w = F(1, 3)
    assert 2*(sum(w**(2*i+1)/(2*i+1) for i in range(4))
              + w**9/(9*(1-w*w))) < F(694, 1000)
    # Allowed ordered differences for the (1,2) pair modulo nine.
    cs = {3*a+2*b for a, b in [(1,1), (1,2), (2,2)]}
    assert cs == {5,7,10}
    assert { (b-a) % 9 for a in cs for b in cs } == {0,2,3,4,5,6,7}
    for k in range(1, 20):
        for n in range(k+1, 2*k):
            for g in range(1, 50):
                assert decode(k, n, g) is None
    with Path(__file__).with_name("cycle_phase_pair.csv").open() as f:
        rows = reader(f)
        assert next(rows) == ["s", "N", "strict_upper_bound_on_m"]
        pairs = [tuple(map(int, row)) for row in rows]
    assert len(pairs) == len(set(pairs)) == 31
    removed = []
    kept = []
    for s, n, m_upper in pairs:
        a = gcd(s, n)
        if a != 1:
            removed.append((s, n, a))
            continue
        x = gap_bound(s, n, m_upper)
        count = seed_count(s, n, x)
        kept.append((s, n, x, count))
        assert 3*count < s
    assert len(removed) == 8 and len(kept) == 23
    assert sum(a == 2 for _, _, a in removed) == 6
    print("Excluded rows (s, N, gcd)")
    for row in removed:
        print(*row)
    print("Coprime rows (s, N, upper bound for g, upper bound for seed count)")
    for row in kept:
        print(*row)
    print("Largest seed-count bound",max(row[-1] for row in kept))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    main()
