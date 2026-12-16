"""Exact all-pair spacing witness and affine switch checks. Python 3.10+."""
from fractions import Fraction as Q
from math import comb, gcd, isqrt

BITS = int(
    "1dbafadddb6f9edebaededeb6fcebb7d7af9ebd7cdbb7e75f5e7e7cf9db6eef3"
    "db775dbb7cfc26696cec368b29d2f0bb0d32d8b33d056be09a9b83d174", 16)


def offset(word):
    C = 0
    for j, bit in enumerate(word):
        if bit == '1':
            C = 3*C+(1 << j)
    return C


def split(g):
    """Return the orders at 2 and 3 and the remaining positive part."""
    assert g > 0
    u = (g & -g).bit_length()-1
    g >>= u
    v = 0
    while g % 3 == 0:
        g //= 3
        v += 1
    return u, v, g


def check_witness():
    w = bin(BITS)[2:]
    N, s = len(w), w.count('1')
    assert (s, N) == (306, 485)
    D = 2**N-3**s
    C = offset(w)
    assert all(929 % j for j in range(2, isqrt(929)+1))
    assert D > 0 and D % (929**2) and gcd(C, D) == 929
    d = D//929
    assert gcd(d, 6) == 1 and d**25 > 2**s
    X = []
    x = C//929
    for bit in w:
        assert x > 0 and x % 2 == int(bit) and gcd(x, d) == 1
        X.append(x)
        x = (3*x+d)//2 if bit == '1' else x//2
    assert x == X[0] == min(X) and len(set(X)) == N
    assert 3171*d < x < 3172*d
    assert (1 << 41)*x < max(X) < (1 << 42)*x
    assert sum(y > (1 << 20)*x for y in X) == 249
    assert sum(y % 2 and y > (1 << 20)*x for y in X) == 155

    best, max2, max3, count = max(X), 0, 0, 0
    for j, y in enumerate(X):
        for i in range(j):
            u, v, remainder = split(abs(y-X[i]))
            # Compare with the entire common future and common past.
            k = 0
            while w[(i+k) % N] == w[(j+k) % N]:
                k += 1
            assert k == u
            k, ones = 1, 0
            while w[(i-k) % N] == w[(j-k) % N]:
                ones += int(w[(i-k) % N])
                k += 1
            assert v >= ones
            best = min(best, remainder)
            max2, max3 = max(u, max2), max(v, max3)
            count += 1
    assert count == comb(N, 2) == 117370
    assert (max2, max3) == (23, 20)
    assert 377*d < 100*best < 378*d
    assert best**20 > s*d**20
    print(f'{count} pairs verified. Exact spacing ratio lies between 3.77 and 3.78.')
    print('Prime 929 cancels. Maximum/minimum exceeds 2^41.')


def check_switches():
    count = 0
    for suffix in ('0', '10', '110', '11000', '10001'):
        for prefix in ('', '0', '101', '01111'):
            for tail in ('', '01', '0101', '111'):
                u = prefix+'1101'+tail
                v = prefix+'1110'+tail
                # Numerators at the cut and its companion after the first arc.
                def difference(arc):
                    return offset(suffix+arc)-offset(arc+suffix)
                gap = abs(difference(v)-difference(u))
                k, d = len(suffix), suffix.count('1')
                i, j = len(prefix), tail.count('1')
                assert gap == (4 << i)*3**j*abs(2**k-3**d)
                a, b, _ = split(gap)
                assert a == i+2 and (d == 0 or b == j)
                count += 1
    print(f'{count} exact switch differences verified.')


def check_integral_signs():
    # Basic algebra specific to the extension of the earlier integral bound.
    for k in range(1, 14, 2):
        coeff = [1]
        for root, multiplicity in [(2, 7*k), (3, 11*k), (4, 4*k)]:
            for _ in range(multiplicity):
                coeff = [a-root*b for a, b in zip([0]+coeff, coeff+[0])]
        d = 11*k
        assert coeff[d] < 0 < coeff[d-1]
        for e in [0, 1]:
            for i in range(d-e):
                for endpoint in (2, 3, 4):
                    assert (coeff[i] << (7*k)) % endpoint**(d-i-e) == 0
    A = 128*Q(3025, 1000)**11
    C = Q(5**7*6**11*7**4, 3**11)
    assert A*Q(4023, 10**12) < Q(1, 10) and A*C < 10**19


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check_witness()
    check_switches()
    check_integral_signs()
