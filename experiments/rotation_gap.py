"""Rotation gaps recover the order at every divisor. Python 3.9+, no packages."""
from collections import Counter, defaultdict
from itertools import product
from math import comb, gcd, lcm


def carry(w):
    c = 0
    for i, a in enumerate(w):
        if a:
            c = 3*c + (1 << i)
    return c


def order(d, x):
    return d // gcd(d, x)


def test(w, stats, example=False):
    n, s = len(w), sum(w)
    D = 2**n-3**s
    rows = [(w+w)[i:i+n] for i in range(n)]
    C = [carry(row) for row in rows]
    Q = order(D, C[0])
    stats['necklaces'] += 1
    assert all(order(D, c) == Q for c in C)
    # Every gap, including gaps invisible at some primes.
    for i in range(n):
        assert 2*C[(i+1)%n] == 3**w[i]*C[i]+D*w[i]
        for j in range(i+1, n):
            a, b = j-i, sum(w[i:j])
            H = 2**a-3**b
            delta = C[i]-C[j]
            assert 2**a*delta == H*C[i]-D*carry(w[i:j])
            assert order(D, delta) == Q//gcd(Q, H)
            stats['pairs'] += 1
            stats['unit'] += int(gcd(D,H)==1)
            stats['incomplete'] += int(order(D,delta)<Q)
    # At a given length it suffices to join each occurrence to one root.
    prev = Q
    height = 0
    for k in range(1,n+1):
        groups = defaultdict(list)
        for i,row in enumerate(rows):
            groups[row[:k]].append(i)
        H, detected = D, 1
        for R, group in groups.items():
            i = group[0]
            height = max(height, (len(group)-1)*max(2**k,3**sum(R)))
            for j in group[1:]:
                H = gcd(H, 2**(j-i)-3**sum(w[i:j]))
                diff = carry(rows[i][k:])-carry(rows[j][k:])
                assert 2**k*diff == C[i]-C[j]
                detected = lcm(detected, order(D,diff))
                if example and k==8:
                    assert (i,j,sum(w[i:j]),diff)==(49,58,6,-611598442057622795)
                    print('longest repeat', ''.join(map(str,R)), i,j,
                          'gap clock',2**(j-i)-3**sum(w[i:j]),
                          'suffix difference',diff,'gcd',gcd(D,diff))
        assert detected == Q//gcd(Q,H) and prev%detected==0
        if k==1 and n>2:
            assert H==1 and detected==Q
        if example:
            print('k, distinct factors, H, detected order:', k,len(groups),H,detected)
            assert detected==(Q if k<=8 else 1)
        prev=detected
        stats['factor_levels'] += 1
        if len(groups)==n:
            assert detected==1
            break
    if example:
        assert s==41 and n==65 and k==9 and height==405 and min(C)//D==435
        assert gcd(C[0],D)==551 and Q==763142958708379 and gcd(Q,551)==1
        print('D, C, Q, price, floor of rational minimum:',D,C[0],Q,height,min(C)//D)


def census():
    if not __debug__:
        raise SystemExit('Enable assertions')
    stats=Counter()
    for n in range(2,15):
        for w in product((0,1), repeat=n):
            if sum(w)>0 and 2**n>3**sum(w) and all(w<w[j:]+w[:j] for j in range(1,n)):
                test(w,stats)
    print(dict(stats))
    test(tuple(map(int,'10111011010111110101101100111110001010111001110100111100110111100')),Counter(),True)


def decode(y, length, ones):
    # For specified total weight, each low bit of the carry forces one digit.
    out = []
    for i in range(length):
        a = y % 2
        if a:
            if ones == 0:
                return None
            ones -= 1
            y -= 3**ones
        if y < 0 or ones > length-1-i:
            return None
        y //= 2
        out.append(a)
    return tuple(out) if y==ones==0 else None


def certificate():
    n, s = 65, 41
    D = 2**n-3**s
    R = tuple(map(int,'01111001'))
    total = comb(49,s-2*sum(R))
    assert total==11554258485616
    for digit in (0,1):
        U = R+(digit,)
        A, B = 3**sum(U), 2**len(U)
        H = B-A
        assert gcd(H,D)==1
        v = s-sum(U)-sum(R)
        # The word is U R J. Set y=C(J).
        # X-Y = (3^|RJ|_1-2^|RJ|)C(U)+(B-A)C(RJ).
        constant = (3**(sum(R)+v)-2**56)*carry(U)+H*3**v*carry(R)
        slope = H*2**len(R)
        y0 = -constant*pow(slope,-1,D)%D
        assert y0 == -3**v*carry(U+R)*pow(2**17,-1,D)%D
        lo = 3**v-2**v
        hi = lo*2**(48-v)
        first = lo+(y0-lo)%D
        failures = valid = 0
        for y in range(first,hi+1,D):
            assert (constant+slope*y)%D==0
            J = decode(y,48,v)
            if J is None:
                failures += 1
                continue
            assert len(J)==48 and sum(J)==v and carry(J)==y
            assert carry(U+R+J)%D==0
            valid += 1
        print('middle bit',digit,'ones left',v,'first',first,'candidates',failures+valid,
              'valid',valid)
        assert failures==(192,128)[digit] and valid==0
    print('rooted words excluded',total)


if __name__ == '__main__':
    census()
    for k in range(1,13):
        for w in product((0,1),repeat=k):
            assert decode(carry(w),k,sum(w))==w
    certificate()
