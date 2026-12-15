"""Exact arithmetic checks for Reverse-addresses.md, Python 3.9+."""
from math import gcd
from reverse_anchor import N, S, cap_for_example, local_direct, parameters


def gaps_for_address(a, r):
    """Realize a unit mod 3^(r+1) by gaps with 2 <= b <= 7."""
    assert 1 <= r and a % 3
    out = []
    for left in range(r, 0, -1):
        # Multiply by 4/a mod 9 while more digits remain, 1/a at the end.
        target = 4 if left > 1 else 1
        b = next(b for b in range(2,8) if 2**b*a % 9 == target)
        a, rem = divmod(2**b*a-1, 3)
        assert rem == 0
        assert a % 3 == int(left > 1)
        out.append(b)
    return out


def check_address(a, r):
    gaps = gaps_for_address(a, r)
    rev = tuple(bit for b in gaps for bit in ((0,)*(b-1)+(1,)))
    V = rev[::-1]
    A,B,C = parameters(V)
    assert A == 3**r and B == 2**sum(gaps)
    assert (a*B-C) % (3*A) == 0
    # Choose targets beyond the first positive period, without a height cap.
    root = a%A
    root += A*((3-root)*pow(A,-1,4)%4)
    assert 3 <= root < 4*A
    ok = 0
    for t in range(3):
        m = root+4*A*(t+1)
        result = local_direct(V, (1,1), m)
        assert result == ((m-a)%(3*A) != 0)
        ok += result
    assert ok == 2


def slope_words(f, X):
    """Count words whose every nonempty prefix has raw multiplier > 1."""
    row = [1]
    for j in range(1,f+1):
        k0 = 0
        while 3**(k0+1) < 2**j:
            k0 += 1
        assert 3**k0 < 2**j < 3**(k0+1)
        # All k <= k0 have corrected growth strictly below one for m >= X.
        assert (3*X+1)**k0 < 2**j*X**k0
        row = [0]*(k0+1)+[row[k-1]+(row[k] if k<j else 0)
                           for k in range(k0+1,j+1)]
    return sum(row)


def main():
    # Each six-step table produces every unit mod 9 once.
    for a in range(9):
        if a%3:
            assert sorted((2**b*a)%9 for b in range(2,8)) == [1,2,4,5,7,8]
    tests = 0
    for r in range(1,8):
        for a in range(3**(r+1)):
            if a%3:
                check_address(a,r)
                tests += 1
    print('All unit addresses tested through r=7:', tests)
    r, f, X = 156, 243, 2**20
    for a in (1,2,3**r-1,3**r+1,3**(r+1)-1,2**126):
        check_address(a,r)
    assert S-r >= f and N-S >= 6*r + f and gcd(N,S)==1
    H = cap_for_example()
    count = slope_words(f,X)
    assert count == 7482621155598206496549762125839207084858150083360820298856554448335
    max_lifts = (H+2**f-1)//2**f
    units = max_lifts-max_lifts//3
    assert (max_lifts,units) == (73,49)
    minimum_bound = X+units*count
    total = 2*3**r
    allowed = 2*minimum_bound
    assert 10**8*allowed < 136*total
    print('Prefix count', count)
    print('Minimum bound', minimum_bound)
    print('Admissible addresses at most', allowed, 'of', total)
    print('Parts per billion rounded up', (10**9*allowed+total-1)//total)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    main()
