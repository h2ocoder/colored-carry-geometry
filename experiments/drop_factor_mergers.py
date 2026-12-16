"""Prime-factor replacements and exact record mergers. Python 3.10+."""
from itertools import combinations, product
from fractions import Fraction


def path(x):
    states, records = {}, {}
    low = x + 1
    k = s = 0
    while True:
        assert x not in states
        states[x] = k, s
        if x < low:
            records[x] = len(records)
            low = x
        if x == 1:
            return states, records
        s += x % 2
        k += 1
        x = (3*x+1)//2 if x % 2 else x//2


def meeting(a,b):
    return next(x for x in a if x in b)


def support(n):
    for p in (2,3):
        while n % p == 0:
            n //= p
    return n


def check():
    primes = [0]+[x for x in range(2,84) if all(x%j for j in range(2,x))]
    assert [primes[i] for i in (2,3,5,23)] == [3,5,11,83]
    starts = [a*b*c for a,b,c in product((3,5),(5,11),(23,83))]
    paths = {n:path(n) for n in starts}
    original,ref = paths[345]
    assert original[83][0] == 10 and ref[23] == 7
    expected = {575:(20,10),759:(20,5),1245:(263,46),1265:(20,10),
                2075:(20,10),2739:(92,46),4565:(107,46)}
    print('start, first drop, first meeting with 345, two times, first shared record')
    for n in sorted(expected):
        a,b = paths[n]
        z,y = meeting(original,a), meeting(ref,b)
        assert (z,y) == expected[n]
        print(n,list(b)[1],z,original[z][0],a[z][0],y)
    for a,b in combinations(starts,2):
        assert support(a) != support(b)
        # At any common record, the rational ratio of the two
        # accumulated slopes (including starting factors) differs from 1.
        x,r = paths[a]
        y,t = paths[b]
        for z in r.keys() & t.keys():
            i,j = (a,b) if x[z][0]>=y[z][0] else (b,a)
            k,s = paths[i][0][z]
            l,u = paths[j][0][z]
            ratio = Fraction(i*3**s*2**l,j*3**u*2**k)
            assert ratio != 1
            assert z <= 2*max(a,b)*(k+l)*2**(k-l)
    print('all 28 pairs checked')
    assert list(path(9)[1])[2] == list(path(15)[1])[2] == 5
    assert list(path(27)[1])[2] == 20 and list(path(45)[1])[2] == 17
    for t in (0,1,23,83,1909):
        m = 23+64*t
        x = list(path(2*m)[1])
        y = list(path(3*m)[1])
        assert x[:4] == [2*m,m,20+54*t,10+27*t]
        assert y[:5] == [3*m,52+144*t,26+72*t,13+36*t,10+27*t]
    print('2 to 3 affine exception checked')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
