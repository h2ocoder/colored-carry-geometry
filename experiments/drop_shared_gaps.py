"""Shared divisors of consecutive first drops. Python 3.10+, standard library."""
from collections import Counter
from itertools import combinations, product
from math import gcd, prod
from pathlib import Path
import csv
import io

from drop_prime_indices import classify, follow, RANK

CSV = Path(__file__).with_name('drop_19_to_8.csv')


def D(f):
    return f.U-f.V


def bezout(a, b):
    """Return d,i,j satisfying i*a+j*b=d=gcd(a,b)."""
    u, v, w, z = 1, 0, 0, 1
    while b:
        q, r = divmod(a,b)
        a,b = b,r
        u,v,w,z = w,z,u-q*w,v-q*z
    return a,u,v


def first_start(fs):
    """Compose the word and intersect its individual strict-drop constraints."""
    U,V,C = 1,1,0
    floor = 1
    for f in fs:
        assert f.last is None
        # The current input (V*x+C)/U must exceed f.C/D(f).
        floor = max(floor, (U*f.C-D(f)*C)//(D(f)*V))
        U,V,C = U*f.U,V*f.V,f.V*C+U*f.C
    residue = (-C*pow(V,-1,U)) % U
    x = residue+U*((floor-residue)//U+1)
    return x, U, (V*x+C)//U, V


def boundary_values(fs, x):
    values = [x]
    for f in fs:
        word, g = follow(values[-1],len(f.word))
        assert word == f.word and g > 0
        values.append(values[-1]-g)
    return values


def gap_gcd(values):
    return gcd(*(x-y for x,y in zip(values,values[1:])))


def invariants(fs):
    """Compute J,R,H,d,beta for a list with at least two different patterns."""
    d, beta = 0, 0
    for f in fs:
        d, u, v = bezout(d,D(f))
        beta = u*beta+v*f.C
    G = gcd(*(f.C for f in fs))
    J = gcd(d,G)
    H = gcd(*(abs(D(a)*b.C-D(b)*a.C) for a,b in combinations(fs,2)))//d
    assert H > 0 and H % J == 0
    assert H == gcd(*(f.C-(D(f)//d)*beta for f in fs))
    R = H//J
    while (q := gcd(R,d//J)) > 1:
        R //= q
    prefix = next(i for i, bits in enumerate(zip(*(f.word for f in fs)))
                  if len(set(bits)) > 1)
    assert (H & -H) == (R & -R) == 1 << prefix
    return J, R, H, d, beta


def progression(fs):
    """For starts x+U*t, the gap gcd is J*gcd(R,t-phase)."""
    x, U, y, V = first_start(fs)
    J,R,_,d,beta = invariants(fs)
    two = R & -R
    odd = R//two
    # The 2-part is read from the last destination. The odd part is
    # a common fixed point of the individual affine maps.
    a = (x-y)*pow(V,-1,two) % two
    b = (beta//J - (d//J)*x)*pow((d//J)*U,-1,odd) % odd
    phase = a + two*((b-a)*pow(two,-1,odd) % odd)
    return x, U, J, R, phase


def test_list(fs):
    x,U,J,R,phase = progression(fs)
    if len(set(fs)) >= 2:
        assert invariants(fs)[:4] == invariants(tuple(set(fs)))[:4]
    for t in {0,1,2,phase,phase+1,phase+R,phase+27,31372}:
        assert gap_gcd(boundary_values(fs,x+U*t)) == J*gcd(R,t-phase)
    return J*R


def product_test(groups):
    exact, multiples, count = [], [], 0
    for j, small in groups.items():
        if j == 1:
            continue
        M = 2*prod(f.x for f in small)
        for h, large in groups.items():
            if h <= j:
                continue
            t,i = divmod(j-1,len(large))
            f = large[i]
            g = f.g+t*D(f)
            count += 1
            if g%M == 0:
                multiples.append((j,h,g))
            if g == M:
                exact.append((j,h,g))
    assert count==78 and exact==[(8,19,506)]
    assert multiples == [(3,21,50),(6,34,240),(8,19,506)]
    print('Ordered pairs tested:',count,'exact match:',exact,'divisible:',multiples)


def table(groups):
    data = io.StringIO()
    writer = csv.writer(data,lineterminator='\n')
    writer.writerow(['slot_19','slot_8','word_19','word_8','C_19','C_8',
                     'max_gcd','first_x_at_max','intermediate','destination',
                     'gap_19','gap_8','reduced_gap_19','reduced_gap_8',
                     'next_start_stride_at_max','multiple_506_possible'])
    for i,a in enumerate(groups[19],1):
        for j,b in enumerate(groups[8],1):
            fs = (a,b)
            x,U,J,R,t = progression(fs)
            H = D(a)*b.C-D(b)*a.C
            assert H == R and J == 1 and U == 2**17
            X = x+U*t
            values = boundary_values(fs,X)
            gaps = [p-q for p,q in zip(values,values[1:])]
            assert gaps == [743*H,133*H]
            assert H == 10935*gaps[0]-61088*gaps[1]
            assert X == (4096*gaps[0]+a.C)//1909
            assert (H%506==0) == (i==8 and j==1)
            for t2 in (1,17):
                v = boundary_values(fs, X+U*H*t2)
                assert v[0]-v[1] == H*(743+61088*t2)
                assert v[1]-v[2] == H*(133+10935*t2)
                assert gap_gcd(v) == H
            writer.writerow([i,j,a.word,b.word,a.C,b.C,H,*values,*gaps,
                             743,133,U*H,int(H%506==0)])
    return data.getvalue()


def nesting(groups):
    A,B = groups[19][7],groups[8][0]
    host = groups[11][0]
    assert A.word == host.word[:3]+'11100'+host.word[3:]
    assert boundary_values((A,host),25663) == [25663,13703,8672]
    assert follow(86615,5) == ('11100',13533)
    assert gcd(11960,5031,13533)==13
    for f in (B,host):
        X,U,_,_=first_start((A,f))
        for j in range(128):
            x = X+U*j
            _,y,z = boundary_values((A,f),x)
            t = (x-1087)//4096
            g = x-y
            word, inner = follow((27*x+19)//8,5)
            assert word == '11100' and inner == 573+2160*t
            assert 2160*g-1909*inner == -897
            if f is B:
                assert gcd(g,inner,y-z) == 1
            else:
                assert 128*(y-z) == 81*g-24*inner
    assert gcd(897,31372)==23
    assert (1087-3*4096)%23==0 and (573-2160)%23==0
    assert (573-3*2160)%23!=0


def cycle_check():
    from fractions import Fraction as F
    from cycle_product_band import log_bounds
    m = 1 << 71
    s, N = 72057431991,114208327604
    a,b = log_bounds(5,256)
    c,d = log_bounds(3,256)
    lower = F((N-s)*c-s*b,s*(1 << 255))
    assert 3*m*lower > F(54174,100000)
    A = F(8,9)
    b = F(75001,100000)
    z = F(24,100)
    assert F(3*m+1,4*m)<b and F(5,3)*b**2 <= b+b*b
    assert b**5 < z < b**4
    assert 12*(1-A)*A**9 < 2*z < 12*(1-A)*A**8
    C = 15-12*A**9+sum(b**i for i in range(1,5))
    assert 24*z < C < F(12894,1000) and C/24 < F(538,1000)
    for j in range(1,100):
        assert 3*(1-F(4,9))+F(8,9)*(15-12*A**(j-1)) == 15-12*A**j
    count = 0
    for size in range(2,16):
        for mask in range(1,(1 << size)-1):
            word = format(mask, '0%db'%size)
            j = word.index('01')+1 if '01' in word else 0
            word = word[j:]+word[:j]
            assert word[0]=='1' and word[-1]=='0'
            runs = []
            i = 0
            while i < size:
                z = word.index('0',i)
                end = word.find('1',z)
                if end < 0:
                    end = size
                runs.append((z-i,end-z))
                i = end
            rising = [a>=2 and b==1 for a,b in runs]
            mark = []
            n = len(runs)
            for i,(a,b) in enumerate(runs):
                mark.append((rising[i] and runs[(i+1)%n][0]==1) or
                            (a>=3 and b>=2) or (a==2 and b>=2 and rising[i-1]))
            for i in range(n):
                if rising[i-1] and not rising[i]:
                    assert mark[i-1] or mark[i]
            cyclic = word*5
            actual = sum(cyclic.startswith(('11010','11100','1101100'),i)
                         for i in range(size))
            assert sum(mark) == actual
            if not actual:
                assert all(rising) or not any(rising)
            count += 1
    print('Cyclic marking tests:',count,'and conditional bound above 1/24')


def check():
    groups = classify(34)
    assert all(f.last is None for fs in groups.values() for f in fs)
    assert all(fs[-1].x < fs[0].x+fs[0].U for fs in groups.values())
    product_test(groups)
    assert [prod(f.x for f in groups[h]) for h in (3,6,8,11,13)] == [
        5,3,253,6195,274571625612375]
    assert prod(range(3,20,4)) == 65835 > 2**16
    assert [next(e for e in range(1,p) if pow(2,e,p)==1)
            for p in (11,23)] == [10,11]
    nesting(groups)
    cycle_check()
    fs = [f for h in groups if h<=19 for f in groups[h]]
    small = fs[:15]
    assert len(fs)==57 and groups[13][-1] == small[-1]
    for a,b in product(fs,repeat=2):
        if a != b:
            test_list((a,b))
    for a,b,c in product(small,repeat=3):
        if a!=b or a!=c:
            test_list((a,b,c))
    print('Different-word ordered pairs:',len(fs)*(len(fs)-1),
          'nonconstant triples:',len(small)**3-len(small))
    A,B,C = groups[19][7],*groups[8]
    assert (A.x,A.g,A.C,B.C,C.C)==(1087,506,2507,23,19)
    assert [(i,f.x) for i,f in enumerate(groups[19],1) if f.g%23==0]==[(8,1087)]
    assert D(A) == 23*83 and D(B)==D(C)==5
    assert 506 == 2*11*23 and RANK[31] == 11 and RANK[83] == 23
    assert 31372 == 4*11*23*31 and 23736 == 8*3*23*43
    assert gcd(10935,61088)==1 and 10935*743-61088*133==1
    assert progression((A,B)) == (74815,131072,1,31372,381)
    assert boundary_values((A,B),50013247) == [50013247,26703851,22531375]
    assert boundary_values((A,C),37839935) == [37839935,20204087,17047199]
    # Exhaust a full period by direct iteration of both first drops.
    x,U,J,R,t = progression((A,B))
    hist = Counter(gap_gcd(boundary_values((A,B),x+U*i)) for i in range(R))
    assert hist == Counter(gcd(i,R) for i in range(R))
    assert sum(v for k,v in hist.items() if not k%506)==62
    # Check arbitrary order, multiplicity, and the single-pattern case.
    for n in range(1,7):
        for seq in product((A,B,C),repeat=n):
            if len(set(seq))>1:
                Q=test_list(seq)
                assert Q==(31372 if C not in seq else 23736 if B not in seq else 4)
            else:
                f=seq[0]
                x,U,_,_=first_start(seq)
                for i in (0,1,2):
                    u=x+U*i
                    assert gap_gcd(boundary_values(seq,u))*U == D(f)*u-f.C
    print('One full period:', R, 'pairs. All lists of A,B,C up to length 6 passed.')
    return table(groups)


if __name__=='__main__':
    import sys
    if not __debug__:
        raise RuntimeError('enable assertions')
    content=check()
    if sys.argv[1:] == ['--write-csv']:
        CSV.write_text(content,encoding='utf-8')
    else:
        assert not sys.argv[1:]
        assert content == CSV.read_text(encoding='utf-8')
    print('Verified rows:',len(content.splitlines())-1)
