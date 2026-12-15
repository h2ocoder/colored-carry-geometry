"""Exact common-lift upper sums. Python 3.10+, standard library."""
from fractions import Fraction as F
from functools import lru_cache
from odd_density import (M, N, S, SCALE, L2, PL, PU, counts, slope, census,
                         check_inputs)

K, D = 70, 14
T = K-D
G = (0, 2, 6, 10, 0)
GAMMA = (0, F(2,3), F(8,9), F(26,27), F(62,100))


def up(a, b):
    return (a*b + SCALE-1)//SCALE


@lru_cache(None)
def weight(delta, beta, h):
    c = F(2)**delta * F(3)**(-(delta*S//N))
    v = (beta*GAMMA[h]*c - F(G[h],K))*F(693147,10**6)
    assert 1 <= c < 3 and v >= 0
    term = total = F(1)
    for i in range(1,15):
        term *= v/i
        total += term
    return (SCALE*total.denominator+total.numerator-1)//total.numerator


def best(row, stride, size):
    # Every translation appears once since stride is odd. Slide the
    # interval, maintaining sums by the absolute index modulo three.
    n = len(row)
    seq = [row[(i*stride) % n] for i in range(n)]
    data = seq * (2+size//n)
    bins = [sum(data[i:size:3]) for i in range(3)]
    ans = sum(bins)-min(bins)
    for i in range(n-1):
        bins[i%3] -= data[i]
        bins[(i+size)%3] += data[i+size]
        ans = max(ans, sum(bins)-min(bins))
    return ans


def suffix(steps):
    # For r remaining steps all heights >= 4+r have the same row.
    rows = [[SCALE] for _ in range(5)]
    for down, factors in reversed(steps):
        n = len(rows[0])
        perm = [(3*i+2) % n for i in range(n)]
        new = []
        for h in range(len(rows)+1):
            w = factors[min(h,4)]
            z = h-down
            evens = rows[min(z,len(rows)-1)] if z >= 0 else [0]*n
            odds = rows[min(z+1,len(rows)-1)]
            row = [0]*(2*n)
            row[::2] = [up(w,x) for x in evens]
            row[1::2] = [up(w,odds[i]) for i in perm]
            new.append(row)
        rows = new
    return rows


def transfer(ratio, beta):
    phases = {j*S % N:j for j in range(K+1)}
    cuts = sorted(list(phases)+[N])
    assert len(cuts) == K+2
    def height(cut):
        if cut == N:
            return F(3)
        j = phases[cut]
        return F(2**j,3**(j*S//N))
    mass = 0
    for l,u in zip(cuts,cuts[1:]):
        j = phases[u%N]
        width = height(u)-height(l)
        assert width > 0
        steps = []
        for i in range(K):
            low, high = (l-i*S)%N, (u-i*S)%N or N
            assert high-low == u-l and not low < S < high
            steps.append((int(low<S),[weight(i-j,beta,h) for h in range(5)]))
        rows = suffix(steps[T:])
        maxima = [max(row) for row in rows]
        wraps = sum(d for d,_ in steps[:T])
        for start in range(4):
            size = 1+(ratio*M*3**start*width)//2**T
            v = [0]*start + [SCALE >> G[start]]
            for down,factors in steps[:T]:
                v = [up(x,factors[min(h,4)]) for h,x in enumerate(v)]
                v = [x+y for x,y in zip([0]+v,v+[0])][down:]
            for h,x in enumerate(v):
                if not x:
                    continue
                a = h-start+wraps
                assert 0 <= a <= T
                if h < 4:
                    cap = best(rows[h],pow(3,a,1<<D),size)
                else:
                    cap = (size-size//3)*maxima[min(h,len(rows)-1)]
                mass += up(x,cap)
    print('ratio, beta, upper mass in units 2^-256:',ratio,beta,mass,flush=True)
    return mass


def checks():
    check_inputs()
    assert L2 > F(693147,10**6) and F(S,N)<PL<PU<F(S,N)+F(1,2*K*N)
    tests = 0
    for d in range(1,7):
        steps = [(i%2,[SCALE//(h+1) for h in range(5)]) for i in range(d)]
        rows = suffix(steps)
        for h,row in enumerate(rows):
            for y in range(1<<d):
                z, x, factors = h, y, []
                for down,w in steps:
                    factors.append(w[min(z,4)])
                    z += (x&1)-down
                    x = (3*x+1)//2 if x&1 else x//2
                    if z < 0:
                        break
                val = 0 if z < 0 else SCALE
                for w in reversed(factors):
                    val = up(val,w)
                assert row[y] == val
                tests += 1
            for size in (1,2,5,19,70):
                stride = 3**(h+1)
                brute = max(sum(row[(x+i*stride)%len(row)] for i in range(size)
                                if i%3 != miss)
                            for x in range(len(row)) for miss in range(3))
                assert best(row,stride,size) == brute
    print('direct suffix checks:',tests,flush=True)


def bound(n, bits, beta, exponent, mass):
    assert n**bits.denominator > 2**bits.numerator
    assert mass**exponent.denominator < SCALE**exponent.denominator * 2**exponent.numerator
    b = (bits-exponent)/(K*beta)
    cost = b+F(3,2)/(K*beta)
    assert 0 < cost < F(80,81)-GAMMA[4]
    assert F(K,3*M) < F(1,10**12)
    bad = 4*(K+1)*(54*K+2)
    loss = (1-F(1,10**12))*(b-cost*F(bad,n))
    return (F('1.8205')-loss)/12


def certify(mass, first):
    import cyclic_weights as cw
    target = F('.1243')
    n = counts(17,16)[0]
    assert slope(1,1)[1] < target and cw.OLD/target < F('1.23')
    cw.transfer(F('1.23'),F('21.55'))
    assert cw.bound(F('40.74'),F('21.55'),n) < target*F('1.023')
    beta, exponent = F('.86'), F('21.12')
    assert bound(n,F('40.74'),beta,exponent,mass) < F('.1249') < slope(19,18)[0]
    assert bound(counts(20,19)[0],F('40.98'),beta,exponent,mass) < target < slope(20,19)[0]
    print('scaled gap <',target,'and i<=j below',counts(21,20)[0])
    assert census(2**40,target)[:2] == (34,30)
    assert census(2**41,target)[:2] == (141,115)
    prior = {counts(i,j)[0] for i in range(1,22) for j in range(1,22)
             if counts(i,j)[0] <= 2**41 and target < slope(i,j)[0] < slope(i,j)[1] < cw.CAP}
    assert prior == {counts(i,i-1)[0] for i in range(17,21)}
    print('additional exclusions vs 0.127:',sorted(prior))
    at_first = bound(counts(1,1)[0],F('36.73'),F('1.07'),F('17.48'),first)
    assert at_first/slope(1,1)[0] < F(2343,2048)
    print('first fraction requires m < 2343 * 2^60')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    checks()
    mass = transfer(F('1.023'),F('.86'))
    first = transfer(F(2376,2048),F('1.07'))
    certify(mass,first)
