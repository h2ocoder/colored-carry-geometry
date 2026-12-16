"""Certificate for research/Cycle-height-exclusion.md. No floating point."""
from fractions import Fraction as F
from functools import lru_cache
from cycle_product_band import Q, one_sided, continued_fraction, log_bounds
from cycle_product_transfer import anchored, number, cases, forbidden
from cycle_product_band import anchored as count_type, WIDTH

W = 1808*Q//1000
BLOCK = 512
G = 1 << 40
U = 7*G//2+2
LIMIT = 210


def check_cf():
    # A better constant when s <= 2^200.
    a, b = log_bounds(5, 1000)
    c, d = log_bounds(3, 1000)
    x, y, z, w = a, d, b, c
    q, qq = 0, 1
    while q <= 1 << 200:
        u = x//y
        assert u == z//w and u <= 55
        x, y, z, w = w, z-u*w, y, x-u*y
        assert y > 0 and w > 0
        q, qq = u*q+qq, q


def backward(cap, limit):
    """Count possible odd endpoints by refining their incoming words."""
    powers = [3**i for i in range(LIMIT+1)]

    @lru_cache(None)
    def bound(i, E, low, high):
        # For each *fixed* word, differences are multiples of 2*3^i.
        # One out of every three slots gives a predecessor divisible by 3.
        n = 1+(high-low)*cap//(2*G*powers[i])
        n -= n//3
        if n <= 1 or i == limit:
            return n
        total = 0
        for e in (1, 2, 3):
            exponent = E+e
            lower = max(low, (powers[i+1]*G) >> exponent)
            upper = min(high, 1+((powers[i+1]*U) >> exponent))
            if lower <= upper:
                total += bound(i+1, exponent, lower, upper)
                if total >= n:
                    return n
        return total

    result = bound(0, 0, G, U)
    bound.cache_clear()
    return result


def certify():
    # log2(7/2) < 1.8075. The remaining allowance exceeds 2^-20.
    assert 7**400 < 2**1123
    assert W*400*(1 << 20) > (723*(1 << 20)+400)*Q
    # 3.5 exp(LIMIT/(3*2^71)) < U/G, by exp(z) <= 1/(1-z).
    assert F(7, 2)/(1-F(LIMIT, 3 << 71)) < F(U, G)
    continued_fraction()
    check_cf()
    # Use a forbidden symbol outside the alphabet to count all paths.
    data = anchored(((4,),), BLOCK, W)
    A = [number(data, i) for i in range(BLOCK+1)]
    # Allow a sparse collection of exceptional positions. All 24
    # languages have a short upper bound with the same growth rate.
    def growth(data):
        for i in range(BLOCK+1):
            allowance = 0 if i == BLOCK else 16
            assert number(data, i)**4 <= 1 << (allowance + 3*i)

    growth(data)
    for digit in (11, 19, 27):
        growth(count_type(WIDTH, digit, BLOCK))
    for case in cases():
        growth(anchored(forbidden(*case), BLOCK, WIDTH))
    assert F(1025, 1024)**1024 < 4
    # The ratio to the square of the period lower bound decreases with k.
    assert 2**(2*789) < 3**1024
    assert (16*8230)**1024 * (1 << (8192+2*789*1025)) < 3**(1024*1024)
    assert 3**172 > 1 << 272
    assert 172*(F(1,6000)+F(1,10**6)) < F(3,100)
    assert 1025*(F(1,6000)+F(12,10**7)) < F(1,2)
    assert F(1,6000)+F(12,10**7) < F(1,2000) < F(3,4*1026)
    for bits, C in ((130, 57), (200, 8230)):
        for i in range(1, 2*BLOCK+1):
            words = A[-1]**(i//BLOCK)*A[i % BLOCK]
            assert (i <= BLOCK and 5*words < 1 << bits) or 25*C*words**2 < 3**(i-1)
    print('512-digit word count bit length', A[-1].bit_length())
    total = refined = 0
    peak = F(0)
    for a, b, end, hi in one_sided():
        cap = 1+int(F(3*b, 8*(a-hi*b)))
        if cap < 1 << 71:
            continue
        assert b >= 1 << 36
        assert cap < 1 << 272
        total += 1
        j = 1
        while 2*3**j <= 3*cap:
            j += 1
        assert j <= LIMIT
        count = A[j]
        if 100*count >= 97*b:
            refined += 1
            count = backward(cap, j)
            peak = max(peak, F(count, b))
        assert (j+1)*b < 2000*(b-count)
    print('small intervals', total, 'refinements', refined)
    print('largest refined upper bound divided by period lower bound', peak)
    assert peak < F(97, 100)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    certify()
