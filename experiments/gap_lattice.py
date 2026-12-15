"""Euclidean lattice test for two independent unknown parity gaps."""
from itertools import product
from math import comb, gcd


def carry(bits):
    c = 0
    for i, bit in enumerate(bits):
        if bit:
            c = 3*c + (1 << i)
    return c


def floor_sum(n, m, a, b):
    """Sum floor((a*i+b)/m) for i in [0,n)."""
    assert n >= 0 and m > 0
    ans = 0
    while True:
        q, a = divmod(a, m)
        ans += q*n*(n-1)//2
        q, b = divmod(b, m)
        ans += q*n
        if a*n+b < m:
            return ans
        n, b = divmod(a*n + b, m)
        m, a = a, m


def box(x0, x1, y0, y1, a, b, m):
    """Integer lattice points y == a*x+b mod m with inclusive bounds."""
    n = x1-x0+1
    b += a*x0
    return floor_sum(n, m, a, b-y0) - floor_sum(n, m, a, b-y1-1)


def bounds(length, ones):
    c = 3**ones - 2**ones
    return c, c << (length-ones)


def gap_boxes(R, S, g, h, total, modulus):
    """Allow two arbitrary known pieces R,S separated by unknown g,h bits."""
    l, k, r = len(R), sum(R), carry(R)
    p, j, s = len(S), sum(S), carry(S)
    t = total-k-j
    inv = pow(2**(l+g+p), -1, modulus)
    for u in range(max(0,t-h), min(t,g)+1):
        v = t-u
        a = -inv * 2**l * 3**(j+v) % modulus
        b = -inv * (3**(u+j+v)*r + 2**(l+g)*3**v*s) % modulus
        x0, x1 = bounds(g, u)
        y0, y1 = bounds(h, v)
        z = box(x0, x1, y0, y1, a, b, modulus)
        yield u, v, z


def lattice(R, S, g, h, total, modulus):
    return sum(z for u,v,z in gap_boxes(R, S, g, h, total, modulus))


def finite_checks():
    count = 0
    for m in range(1,22):
        for a in range(-m, m+1):
            for b in range(-2, m+1):
                for x0,x1,y0,y1 in [(0,0,0,0),(-1,4,7,11),(9,11,-20,21)]:
                    c = sum((y-a*x-b)%m == 0 for x in range(x0,x1+1)
                            for y in range(y0,y1+1))
                    assert box(x0,x1,y0,y1,a,b,m) == c
                    count += 1
    print('direct rectangle counts', count)
    words = [w for n in range(1,4) for w in product((0,1), repeat=n)]
    count = truth = 0
    for R, S in product(words, repeat=2):
        for g, h in product(range(4), repeat=2):
            n = len(R)+len(S)+g+h
            for t in range(g+h+1):
                s = sum(R)+sum(S)+t
                D = 2**n-3**s
                if D <= 0 or s == 0:
                    continue
                for d in (1, D, gcd(D,35)):
                    z = lattice(R, S, g, h, s, d)
                    actual = sum(carry(R+U[:g]+S+U[g:]) % d == 0
                                 for U in product((0,1),repeat=g+h) if sum(U)==t)
                    assert actual <= z
                    count += 1
                    truth += actual
    print('small completion tests', count, 'passing completions summed', truth)


def benchmarks():
    # n, s, repeated length, repeated weight, gap lengths, guaranteed log2
    # lower bound on each suffix capacity, decimal digits of completions.
    for n,s,l,k,g,h,bits,digits in [
            (46,29,10,6,12,14,5,7), (485,306,73,46,168,171,62,96),
            (1539,971,216,136,552,555,202,315),
            (2593,1636,364,230,931,934,334,532)]:
        D = 2**n-3**s
        assert gcd(n,s)==1 and D>0 and n==2*l+g+h
        R = tuple((i+1)*k//l-i*k//l for i in range(l))
        t = s-2*k
        count = comb(g+h,t)
        assert len(str(count)) == digits
        early = (1,)*t+(0,)*(g+h-t)
        late = tuple(reversed(early))
        for cut in (g,h):
            lo = carry(early[:cut]+R+early[cut:])
            hi = carry(late[:cut]+R+late[cut:])
            assert (hi-lo+1)//D >= 2**bits
        boxes = list(gap_boxes(R,R,g,h,s,D))
        assert len(boxes) == min(g,t)-max(0,t-h)+1
        assert all(z==0 for u,v,z in boxes)
        print('clock',n,s,'split count',len(boxes),'digits',digits,
              'suffix capacity >= 2^'+str(bits),'full lattice empty')
        if n == 1539:
            assert D%167==0 and D%167**2
            big = [(u,v,z) for u,v,z in gap_boxes(R,R,g,h,s,D//167) if z]
            assert big == [(338,361,1),(364,335,1)]
            small = {u:z for u,v,z in gap_boxes(R,R,g,h,s,167)}
            assert all(small[u] > 2**1508 for u,v,z in big)
            print('D/167 hits',big,'mod 167 more than 2^1508 each')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    finite_checks()
    benchmarks()
