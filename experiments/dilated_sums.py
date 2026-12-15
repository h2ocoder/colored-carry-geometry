"""Exact constants for Dilated-sums.md. Run alongside signed_pade.py."""
from fractions import Fraction as Q
from math import comb, factorial
from signed_pade import log_bounds

if not __debug__:
    raise SystemExit("Enable assertions")

l2, h2 = log_bounds(2)
l3, h3 = log_bounds(3)
lo, hi = 1-h2/l3, 1-l2/h3
eps = Q(1, 2**23)
gamma = Q(".36908")
assert log_bounds(Q("4.499999"))[1]/l3 + eps < 1+lo
assert Q(1, 3) < lo < hi < gamma < Q(2, 5)
assert 6025+3600+1 < Q("2.39")*4096
assert 6025+1 < Q("1.68")*3600
assert Q(".90")*36 > 14 and 2**14 > 10000
assert 4*30 < 2**9
print("Height cases, verification cutoff and strict variable arc checked")


def one_margin(L):
    return Q(".9")*L-40-gamma*(Q("2.39")*L+10)-1


assert one_margin(3601) > one_margin(3600) > 19
# 2^(.9L-2)/(5.13L+10) is increasing for L >= 3600.
assert 2**3200 > 2**60*(Q("5.13")*3600+10)
assert Q(".9")*3600-2 > 3200 and Q(".9")*l2 > Q(1, 3600)
assert Q("2.39")-Q(".9") > 1
tiny = Q(1, 2**100)
assert Q(1, 2**25) > 37*tiny
assert Q(1, 2**25)+Q(37, 2**30)+tiny < eps
assert 2*h3*(Q(1, 2**30)+tiny) < Q(1, 2**28)
assert 8*(1+Q(1, 2**28))**37 < 100
assert (2**9)**2 > 800
assert Q(37, 128)+Q(1, 8) < Q(1, 2)
assert Q(1, 128)+Q(1, 2) < 1
assert Q(1, 2)*l3 < 1 and l3*(1-Q(1, 2**28)) > Q(1, 2)
print("One-row margin exceeds 19 bits. Drift, spacing and time bounds checked")


# Polynomials indexed by powers of elementary symmetric functions.
def shifted(poly, i, sign):
    return {tuple(v+(d == i) for d, v in enumerate(k)): sign*w
            for k, w in poly.items()}


def total(parts):
    out = {}
    for c, p in parts:
        for k, v in p.items():
            out[k] = out.get(k, 0)+c*v
    return {k: v for k, v in out.items() if v}


def inverse(matrix):
    n = len(matrix)
    aug = [list(map(Q, row))+[Q(i == j) for j in range(n)]
           for i, row in enumerate(matrix)]
    for i in range(n):
        aug[i] = [x/aug[i][i] for x in aug[i]]
        for j in range(n):
            if i != j:
                aug[j] = [x-aug[j][i]*y for x, y in zip(aug[j], aug[i])]
    for i in range(n):
        for j in range(n):
            assert aug[i][j] == (i == j)
    return [row[n:] for row in aug]


def check_moments(ds):
    h = len(ds)
    assert ds[0] == 1
    for d in ds[1:]:
        assert d > (28 if h == 4 else h)
        assert all(d % j for j in range(2, d))
    const = {(0,)*h: 1}
    P = [{(0,)*h: h}]
    for k in range(1, 1+max(ds)):
        terms = [(1, shifted(P[k-i-1], i, (-1)**i))
                 for i in range(min(h, k-1))]
        if k <= h:
            terms.append((k, shifted(const, k-1, (-1)**(k-1))))
        P.append(total(terms))
    moments = [total([(comb(d, k), P[k]) for k in range(d+1)])
               for d in ds]
    A = [[M.get(tuple(j == i for j in range(h)), 0) for i in range(h)]
         for M in moments]
    D = inverse(A)
    assert max(sum(map(abs, r)) for r in D) == 1
    for j, row in enumerate(D):
        adj = total(list(zip(row, moments)))
        for i in range(h):
            key = tuple(r == i for r in range(h))
            assert adj.get(key, 0) == (i == j)
        lip = sum(abs(c)*sum(idx)*Q(1, 2**26)**(sum(idx)-1)
                  for idx, c in adj.items() if sum(idx) > 1)
        assert lip < Q(1, 40)
    print("Moments", ds, "inverse norm 1, nonlinear Lipschitz bound < 1/40")


for degrees in ((1, 5), (1, 5, 7), (1, 29, 31, 37)):
    check_moments(degrees)


def margin(h, r, B, L):
    left = min(Q(".9")*h, B-Q(".9")-Q(".1")*h)*L-52*h-5
    right = r*(gamma*(B*L+10)+1)
    return left-right


for h, r, b0, b1, L, target in (
        (2, "1.41504", "2.39", "3.2", 3600, 34),
        (3, "1.67808", "3.2", "4.3", 10**6, 17924),
        (4, "1.87072", "4.3", "5.13", 10**6, 30863)):
    assert factorial(h) < 2**5
    assert log_bounds(Q(4**h, comb(2*h, h)))[1]/l2 < Q(r)
    for B in map(Q, (b0, b1)):
        assert margin(h, Q(r), B, L+1) > margin(h, Q(r), B, L) > target
    print("h =", h, "margin exceeds", target, "bits for L >=", L)
