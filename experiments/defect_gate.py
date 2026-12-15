"""Recheck boundary witnesses, small factors, and the symbolic obstruction."""
from fractions import Fraction as F
from pathlib import Path
from math import prod, gcd, isqrt
from odd_density import A, B, L2, L3, U2, U3

X, H, limit = 28*10**18, 605 << 60, 1120000000
primes = (79, 1153, 5821007)
P = prod(primes)
path = Path(__file__).parent


def step(x):
    return (3*x+1)//2 if x&1 else x//2


def excursion_checks():
    rows = (path/'endpoint_excursions_results.txt').read_text().splitlines()
    assert len(rows)==2
    for back,line in enumerate(rows):
        parts = line.split()
        length, anchor, state = map(int,parts[9::2])
        assert X<=anchor<H and length==(124 if back else 120)
        counts = {0:1}
        for t in range(1,(69 if back else 67)+1):
            new = {}
            for a,n in counts.items():
                for b in (a,a+1):
                    r = F(2**t,3**b) if back else F(3**b,2**t)
                    if 1 < r <= (F(500001,100000) if back else 5):
                        new[b] = new.get(b,0)+n
            counts = new
        assert sum(counts.values()) == int(parts[2])
        z = state if back else anchor
        for _ in range(length):
            assert anchor<=z and 100000*z<=500001*anchor
            if back:
                assert z%3
            z = step(z)
        assert z==(anchor if back else state)
        print(parts[0], 'leaf counts', counts, 'replayed',length)
    assert F(1,1-F(69,3*X))*5 < F(500001,100000)
    assert F(12023,100)*2**60 + limit < H//5
    assert (B//246)==42438457
    print('disjoint blocks',B//246)


def gate():
    lines=(path/'defect_primes_results.txt').read_text().splitlines()
    assert tuple(int(s.split()[1]) for s in lines if s.startswith('factor'))==primes
    assert P>limit and P**2>H
    for p in primes:
        assert all(p%d for d in range(2,1+isqrt(p)))
        assert pow(2,B,p)==pow(3,A,p)
        assert pow(2,B,p*p)!=pow(3,A,p*p)
    M=P**3
    D=(pow(2,B,M)-pow(3,A,M))%M
    assert gcd(D,M)==P
    print('P',P,'P^3 bits',M.bit_length())
    for x,e in [(X,1),(H-1,limit-1),(2**66-1,1),(X+1,79*1153)]:
        c = (D*x+pow(2,B,M)*e)%M
        r = c*pow(2,-B,P)%P
        t = ((c-pow(2,B,M)*r)//P)*pow(D//P,-1,P**2)%P**2
        assert (t,r)==(x,e)
    print('possible gcd', sorted(g for g in (a*b*c for a in (1,79)
          for b in (1,1153) for c in (1,5821007)) if g<limit))


def fake():
    # The two endpoint pieces are genuine. Step 246 of the assembled
    # symbolic word deliberately has the wrong parity.
    x, y = 2**66-1, 2**66
    assert X<x<120*2**60
    z=x
    s=0
    for i in range(1,246):
        s += z%2
        z=step(z)
        assert 3**s > 2**i and z>x
        if i==5:
            assert 3**s>5*2**i
    assert s==155 and z%2==0 and step(z)<x and 3**s<2**246
    print('true first contraction and drop',246,step(z))
    z=y
    b=t=0
    while b<43:
        if z%3==2 and z%9!=5 and (2*z-1)//3>y:
            z=(2*z-1)//3
            b+=1
        else:
            z*=2
        t+=1
        assert z%3 and z>y and 2**t>3**b
    assert t==105
    print('reverse steps, ones, ancestor',t,b,z)
    for _ in range(t):
        z=step(z)
    assert z==y
    # For 0<j<B, ceil(j log_3 2) = ceil(j A/B).
    assert 0 < B*L2-A*U3 and B*(B*U2-A*L3)<L3
    def base(j):
        return (j*A+B-1)//B
    assert base(245)==155
    chunks, rem=divmod(B-t-245,180)
    assert rem==101 and chunks>=20000
    i=245+180*chunks
    assert A-b-base(i)==86
    assert (2**t)*3**86 > 5*2**86*3**b # large final burst
    # The final 168 bits have >=61 zeros, excluding a final zero
    # leaves >=60. Need 60 sites to get 118 dyadic bits.
    assert 168-(168*A+B-1)//B-1>=60
    assert 3*A>B and 2*A>B and 3*A<2*B
    assert P**3<2**(2*59)
    assert (P**3 * 2**245 * 3**43).bit_length()==430
    assert gcd(A,B)==1 and 5*2**5<3**5
    assert 2*P**3*287**20000 < 289**20000
    print('chunks',chunks,'free sites used',60*20000,'mass ratio within 1/2')


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('enable assertions')
    excursion_checks()
    gate()
    fake()
