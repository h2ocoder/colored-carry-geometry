"""Integer and rational checks for research/Drop-return-cost.md. Python 3.10+."""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd

from cycle_excursion_cost import average, base_checks
from cycle_product_band import log_bounds

S, N = 72057431991, 114208327604


def affine(word):
    u, v, c = 1, 1, 0
    for bit in word:
        if bit == "1":
            v, c = 3*v, 3*c+u
        u *= 2
    return u, v, c


def lift(p, q, k, divisor):
    u, v, c = affine(p)
    uq, vq, f = affine(q)
    assert (u, v) == (uq, vq) and u**k < v**k < 2*u**k
    for word in (p, q):
        for end in range(1, len(word)):
            up, vp, _ = affine(word[:end])
            assert vp*u > v*up
    e, d = v-u, 2*u-v
    h, b, a = d*c+e*f, 2*u*e, v**(k-1)*d
    assert h % divisor == 0 and gcd(a, b) == 1
    j = ((h//divisor)*pow(a, -1, b)) % b or b
    z = divisor*j
    g, rem = divmod(a*z-h, b)
    assert rem == 0
    x, rem = divmod(u**(k-1)*z-c, e)
    assert rem == 0
    y = (v**(k-1)*z-c)//e-g
    return h, j, x, y


def examples():
    p, q, k, divisor = "11011101010", "11111100010", 3, 506
    h, j, x, y = lift(p, q, k, divisor)
    assert (h, j) == (6989884, 449230)
    assert (x, y) == (6859056374619, 4176292121285)
    value = x
    starts = []
    for i, bit in enumerate(p*(k-1)+q+"0"):
        if i % len(p) == 0 and i < k*len(p):
            starts.append(value)
        assert value >= starts[-1] and value % 2 == int(bit)
        value = (3*value+1)//2 if bit == "1" else value//2
    assert value == y < x and gcd(*(a-y for a in starts)) == divisor

    ur, vr, cr = affine("1111110100001011")
    a = ur*x-vr*y
    u, v, _ = affine(p)
    t = 2*u**k*ur-v**k*vr
    assert t == 2**50-3**31 and t > 0
    assert (cr, a) == (176105, 202909245097272819)
    assert (cr-a) % divisor == 0
    assert (t % 529, (cr-a) % 529) == (115, 23)
    print("Minimal lift", x, y, "return fails modulo 529")

    assert (pow(2, 5*N, 121)-pow(3, 5*S, 121)) % 121 == 99
    modulus = 11**2*23
    assert divisor*11 % modulus == 0 and modulus == 2783
    w, ones = 5*N-35, 5*S-22
    density = F(ones, w)
    assert F(60, 100) < density < F(64, 100)
    # e > 2 and the prefactor is below 2**40.
    assert w+1 < 2**40
    assert 4*F(60, 100)*F(36, 100)*(w//2)/modulus**2 > 30040
    print("Single-residue error modulo 2783 below 2^(-30000)")


def small_classes():
    # On 110 110 1100 the positive lifts repeat the gcd every H=40.
    p, k = "110", 3
    segment = p*k+"0"
    us, vs, cs = affine(segment)
    h, _, x, y = lift(p, p, k, 1)
    assert h == 40
    for divisor in range(1, h+1):
        if h % divisor:
            continue
        _, _, x0, y0 = lift(p, p, k, divisor)
        assert us*y0 == vs*x0+cs
        for i in range(1, h+1):
            value = x+us*i
            target = y+vs*i
            gaps = []
            for index, bit in enumerate(segment):
                assert value % 2 == int(bit)
                if index % len(p) == 0 and index < k*len(p):
                    gaps.append(value-target)
                value = (3*value+1)//2 if bit == "1" else value//2
            assert value == target
            assert (gcd(*gaps) % divisor == 0) == ((x+us*i-x0) % (us*divisor) == 0)
        for bits in product("01", repeat=6):
            ur, vr, cr = affine(bits)
            t = us*ur-vs*vr
            if t <= 0:
                continue
            initial, rem = divmod(vr*cs+us*cr, t)
            expected = rem == 0 and (initial-x0) % (us*divisor) == 0
            assert expected == ((cr-ur*x0+vr*y0) % (divisor*t) == 0)


            # Both acceptance and rejection for formal affine offsets.
            # These offsets need not be offsets of actual return words.
            assert t > 1
            for i in (0, 1, 2):
                for delta in (-1, 0, 1):
                    test_cr = ur*x0-vr*y0+divisor*t*i+delta
                    initial, rem = divmod(vr*cs+us*test_cr, t)
                    ok = rem == 0 and (initial-x0) % (us*divisor) == 0
                    assert ok == (delta == 0)


def two_landings():
    us, vs, cs = affine("1111111000010")
    x, y = 2431, 1948
    assert us*y == vs*x+cs
    t, a = us*2**11-vs*3**4, x*2**11-y*3**4
    assert (t, a, t % 49, a % 49) == (16245775, 4820900, 21, 35)
    counts = [0]*7
    for indices in combinations(range(11), 4):
        word = "".join("1" if i in indices else "0" for i in range(11))
        cr = affine(word)[2]
        assert cr < a
        residues = [j for j in range(7) if (cr-a-j*t) % 49 == 0]
        assert len(residues) == int((cr-a) % 7 == 0)
        for j in residues:
            counts[j] += 1
    assert counts == [10, 7, 7, 4, 10, 11, 6]
    for word, offset, j in (("10101010000", 175, 2), ("10110000100", 343, 3)):
        assert affine(word)[2] == offset and (offset-a-j*t) % 49 == 0
    print("Candidate return counts after the second digit at 7", counts)


def occupancy():
    base_checks()
    assert average(7, 14) < F(19224, 100000)
    bits = 192
    # log_bounds(x,bits) bounds 2**(bits-1) * ln((x+1)/(x-1)).
    lo2, hi2 = log_bounds(3, bits)
    lo3, hi3 = log_bounds(2, bits)
    low, high = F(lo3, hi2), F(hi3, lo2)
    omega = F(3*(1 << 71)*(N*lo2-S*hi3), (1 << (bits-1))*S)
    threshold = F(54174, 100000)
    assert omega > threshold > F(1, 2)
    assert 80*3**40 < 2**71 < 2**72 < 80*3**42
    assert F(15849, 10000) < low < high < F(1585, 1000)
    assert F(62, 64)*low*S/20-2 > 112
    assert S < 2**40 and F(S, 2) > 2**35
    assert F(62, 64)*low/(high-1) > F(2624, 1000)
    assert 74/(low-1)+1 < 128
    arc = (1-F(3624, 20000))*S+128
    assert arc == F(8188, 10000)*S+128
    assert threshold*S-4 > F(S, 2)
    a = F(53, 84)
    assert F(4, 5)-F(1000, 41*693) > a
    assert F(723, 1000)-(a-F(19224, 100000))/7 < F(661, 1000)
    assert 184+(F(4, 5)*42+128)/7 < 208
    assert F(661, 1000)*arc+212 < threshold*S
    k, d, n = 64, 56294918, 89225334
    assert 0 < d*low-n < d*high-n < F(1, k) < low-1
    assert S < 20*k*d and k*n+1 < N
    print("Excluded family K >= 64 and 20 Kd >= S at", S, N)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    small_classes()
    two_landings()
    examples()
    occupancy()
