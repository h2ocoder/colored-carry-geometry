"""Exact separation of three prefix observations in a positive height band.

Run with Python 3 from the repository root. Basis reduction only searches
for a certificate. check_basis verifies the answer from scratch by integer
congruences, determinant and squared orthogonal lengths.
"""
import json
from itertools import product

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def dot(x, y):
    return x[0]*y[0] + x[1]*y[1] + x[2]*y[2]


def cross(x, y):
    a, b, c = x
    d, e, f = y
    return b*f-c*e, c*d-a*f, a*e-b*d


def reduce_basis(rows):
    # Three-dimensional LLL with delta=3/4 and exact nearest integers.
    k = 1
    while k < 3:
        for j in reversed(range(k)):
            x, y = rows[k], rows[j]
            if j == 0:
                num, den = dot(x,y), dot(y,y)
            else:
                z = rows[0]
                num = dot(z,z)*dot(x,y) - dot(x,z)*dot(y,z)
                den = dot(z,z)*dot(y,y) - dot(y,z)**2
            q = (2*num+den)//(2*den)
            if q:
                rows[k] = tuple(a-q*b for a,b in zip(x,y))
        x, y = rows[k-1], rows[k]
        if k == 2:
            x, y = cross(rows[0],x), cross(rows[0],y)
        if 4*dot(y,y) < 3*dot(x,x):
            rows[k-1], rows[k] = rows[k], rows[k-1]
            k = max(k-1,1)
        else:
            k += 1
    return rows


def check_basis(J, n, m, rows):
    H, scale = 2**J, 22*J
    for x,y,z in rows:
        d,r = divmod(x,scale)
        assert not r
        e,r = divmod(3**n*d-y,H)
        assert not r and (3**m*e-z) % H == 0
    x,y,z = rows
    normal = cross(x,y)
    volume = abs(dot(normal,z))
    assert volume == scale*H**2
    # Any nonzero lattice vector has a last nonzero integral coefficient
    # in this basis. Project away the earlier vectors to bound its norm.
    gram = [1,dot(x,x),dot(normal,normal),volume**2]
    # Return the least common prefix length certified by these inequalities.
    B = (J+2)//3
    while any(2**(2*B)*v <= 3*(scale*H)**2*u for u,v in zip(gram,gram[1:])):
        B += 1
    return B


def exponents(J):
    # Row endpoints in [H/4,H], other states >= H/64. Each carry is
    # <=64J/3 < 22J, hence H/4-22J <= 3^n <= 4H.
    H = 2**J
    return [n for n in range(J+1) if H//4-22*J <= 3**n <= 4*H]


def scan(lo, hi):
    tests, worst, ratio, tight = 0, None, None, 0
    for J in range(lo,hi+1):
        H = 2**J
        counts = exponents(J)
        assert counts
        for n,m in product(counts,repeat=2):
            rows = reduce_basis([(22*J,3**n,0),(0,-H,3**m),(0,0,-H)])
            B = check_basis(J,n,m,rows)
            extra = B - (J+2)//3
            tests += 1
            if worst is None or extra > worst[0]:
                worst = extra,J,n,m,B
            if ratio is None or B*ratio[1] > J*ratio[0]:
                ratio = B,J,n,m
            tight += 2*B >= J
    return dict(first_J=lo,last_J=hi,certificates=tests,
                max_extra_J_n_m_B=worst,largest_ratio_B_J_n_m=ratio,
                half_or_more=tight)


if __name__ == '__main__':
    print(json.dumps([scan(*ab) for ab in ((32,63),(64,127),(128,255),
                                           (256,511),(512,1024))],indent=2))
