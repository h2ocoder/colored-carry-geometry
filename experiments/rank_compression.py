"""Exact finite checks for §§1–4 of research/Multiplicative-rank.md.

Run python3 experiments/rank_compression.py to print the results as JSON.
The trajectory checks use prime exponents. The matrix tests use a separate
synthetic rational example of (3), so all comparisons are exact.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
import json


def factors(n):
    out = Counter()
    p = 3
    while p*p <= n:
        while n % p == 0:
            n //= p
            out[p] += 1
        p += 2
    if n > 1:
        out[n] = 1
    return out


def orbit_check():
    x = 6171
    rows = {}
    while True:
        if x % 2:
            assert x not in rows
            rows[x] = factors(x)
        if x == 1:
            break
        x = (3*x+1)//2 if x % 2 else x//2

    # Each label is one coset of the rank-two group <106913/5, 13/5>.
    labels = defaultdict(list)
    for x in rows:
        y, count = x, 0
        for q in (106913, 13, 5):
            while y % q == 0:
                y //= q
                count += 1
        labels[y, count].append(x)
    freq = Counter(p for row in rows.values() for p in row)
    rare = {p for p, n in freq.items() if 32*n < len(rows)}
    pairs = [(x, y) for bucket in labels.values() for x, y in combinations(bucket, 2)]
    columns = {p: tuple(rows[x][p]-rows[y][p] for x, y in pairs) for p in freq}
    active = sorted(p for p in rare if any(columns[p]))
    assert active == [19, 331] and columns[19] == columns[331]
    removed = {x for x in rows if rows[x][19]}
    assert 16*len(removed) <= len(rows)
    remaining = [(x, y) for x, y in pairs if x not in removed and y not in removed]
    varying = [p for p in freq if any(rows[x][p] != rows[y][p] for x, y in remaining)]
    assert sorted(varying) == [5, 13] and rare.isdisjoint(varying)
    for x, y in remaining:
        assert rows[x][5]-rows[y][5] == rows[y][13]-rows[x][13] != 0
    return dict(source=6171, odd_states=len(rows), rank=2, labels=len(labels),
                rare_columns_nonzero=active, selected_basis=[19],
                removed=sorted(removed), remaining_pairs=remaining,
                remaining_varying_primes=sorted(varying), remaining_rank=1)


# Each group of three rows is an orthonormal basis. Their weights add to 1.
I = tuple(tuple(F(i == j) for j in range(3)) for i in range(3))
U = I + tuple(tuple(F(2, 3)-x for x in row) for row in I) + tuple(
    tuple(F(x, 25) for x in row) for row in ((15, 20, 0), (-16, 12, 15), (12, -9, 20)))
W = (F(1, 2),)*3 + (F(1, 3),)*3 + (F(1, 6),)*3
ALL = tuple(range(len(U)))


def matrix(f):
    return tuple(tuple(f(i, j) for j in range(3)) for i in range(3))


def gram(indices):
    return matrix(lambda i, j: sum(W[p]*U[p][i]*U[p][j] for p in indices))


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def mv(A, v):
    return tuple(dot(row, v) for row in A)


def det(A):
    (a, b, c), (d, e, f), (g, h, i) = A
    return a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)


def bounded_by(A, cap, strict=False):
    # All principal minors of cap*I-A must be nonnegative.
    M = matrix(lambda i, j: cap*I[i][j]-A[i][j])
    a, b, c = (M[i][i] for i in range(3))
    least = min(a, b, c, a*b-M[0][1]**2, a*c-M[0][2]**2, b*c-M[1][2]**2, det(M))
    return least > 0 if strict else least >= 0


def potential(A, b):
    M = matrix(lambda i, j: b*I[i][j]-A[i][j])
    # The diagonal cofactors give tr((bI-A)^(-1)). Zero eigenvalues
    # from keeping ambient 3 by 3 matrices contribute nothing to Phi.
    cof = sum(M[i][i]*M[j][j]-M[i][j]**2 for i, j in combinations(range(3), 2))
    return b*b*cof/det(M)-3*b


def compress(A, z):
    h = dot(z, z)
    v = mv(A, z)
    t = dot(z, v)
    return matrix(lambda i, j: A[i][j]-(v[i]*z[j]+z[i]*v[j])/h + z[i]*z[j]*t/(h*h))


def select(E, counts):
    P, A, b = I, gram(E), F(2)
    chosen = []
    # B=1. Stop early when the target quadratic-form bound already holds.
    while not bounded_by(A, F(1, 4)):
        x = b-F(1, 128)
        assert bounded_by(A, x, strict=True)
        assert potential(A, b) <= 2
        candidates = []
        for p in E:
            z = mv(P, U[p])
            if not any(z):
                continue
            Ap = compress(A, z)
            # det(xI-Ap)/(x det(xI-A)) = z^T R_x z / ||z||^2.
            # Omit the common denominator when averaging over p.
            weight = W[p]*dot(z, z)*det(matrix(lambda i, j: x*I[i][j]-Ap[i][j]))
            assert weight > 0
            candidates.append((potential(Ap, x), p, weight, z, Ap))
        avg = sum(phi*w for phi, _, w, _, _ in candidates)/sum(t[2] for t in candidates)
        assert avg <= potential(A, b)
        counts['barrier_steps'] += 1
        counts['candidate_projections'] += len(candidates)
        phi, p, _, z, A = min(candidates)
        assert phi <= 2
        P = matrix(lambda i, j: P[i][j]-z[i]*z[j]/dot(z, z))
        chosen.append(p)
        b = x
    assert all(not any(mv(P, U[p])) for p in chosen)
    original = gram(E)
    assert A == matrix(lambda i, j: dot(P[i], mv(original, P[j])))
    assert bounded_by(A, F(1, 4)) and len(chosen) <= 224
    return tuple(chosen), P


def frame_check():
    assert gram(ALL) == I and all(dot(u, u) == 1 for u in U)
    buckets = defaultdict(list)
    counts = Counter()
    for size in range(10):
        for E in combinations(ALL, size):
            if sum(W[p] for p in E) > 1:
                continue
            S, P = select(E, counts)
            buckets[S].append((E, P))
            counts['sets'] += 1
            counts['shorter_lists'] += int(len(S) < len(E))
    for S, group in buckets.items():
        for (E, P), (H, other) in combinations_with_replacement(group, 2):
            assert P == other
            M = gram(set(E) | set(H))
            residual = matrix(lambda i, j: dot(P[i], mv(M, P[j])))
            assert bounded_by(residual, F(1, 2))
            counts['same_list_pairs'] += 1
            counts['different_sets_nonzero_residual'] += int(E != H and any(map(any, residual)))
    assert counts['different_sets_nonzero_residual'] > 0
    return dict(dimension=3, rows=9, B=1, counts=dict(counts))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Run without -O so that assertions are checked")
    print(json.dumps(dict(trajectory=orbit_check(), frame=frame_check()), indent=2))
