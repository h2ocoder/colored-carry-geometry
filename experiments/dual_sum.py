"""Exact checks for Dual-sum.md. Run Python 3 with assertions enabled."""
from fractions import Fraction as Q
from itertools import product
from math import gcd
from collections import Counter


def carry(w):
    c = 0
    for j, a in enumerate(w):
        if a == '1':
            c = 3*c + (1 << j)
    return c


def data(w):
    """Return D times the shortcut sum, odd sum, and full sum."""
    n,s = len(w),w.count('1')
    D = 2**n-3**s
    assert s and D > 0
    x = B = carry(w)
    T = S = 0
    for a in w:
        assert x%2 == int(a)
        T += x
        if a == '1':
            S += x
            x = (3*x+D)//2
        else:
            x //= 2
        assert gcd(x,D) == gcd(B,D)
    assert x == B and T == 2*S+s*D
    assert ((1 << (n-1))*S-B*carry(w[::-1]))%D == 0
    return T,S,5*S+2*s*D


def total_checks():
    count = 0
    for n in range(2,15):
        for bits in product('01',repeat=n):
            w = ''.join(bits)
            D = 2**n-3**w.count('1')
            if '1' not in w or D <= 0:
                continue
            T,S,U = data(w)
            assert (T,S,U) == data(w[::-1])
            B,R = carry(w),carry(w[::-1])
            df,dr = D//gcd(D,B), D//gcd(D,R)
            assert Q(T,D).denominator == D//gcd(D,B*R) == df*dr//gcd(D,df*dr)
            assert Q(U,D).denominator == D//gcd(D,5*B*R)
            count += 1
    print('Contracting nonzero words checked through 14 bits',count)
    for w in ['11010','00010011101','000100101']:
        T,S,U = data(w)
        D = 2**len(w)-3**w.count('1')
        B,R = carry(w),carry(w[::-1])
        print(w,'D,B,R',D,B,R,'denominators',D//gcd(D,B),D//gcd(D,R),
              'shortened sum',Q(T,D),'ordinary sum',Q(U,D))


def base(s):
    """The unique word at height cap three. Use only integer comparisons."""
    k = (3**s).bit_length()
    r = 0
    w = ''
    for j in range(1,k):
        if 3**r < 1 << j:
            w += '1'
            r += 1
        else:
            w += '0'
        assert 1 << j < 3**r < 3 << j
    assert r == s
    return w+'0'


def choices(w):
    for i in range(len(w)-1):
        if w[i:i+2] == '01':
            left = w[:i].count('1')
            right = w[i+2:].count('1')
            height = Q(3**(left+1),1 << (i+1))
            a,b = -(3**right << i),3**left << (len(w)-i-2)
            z = w[:i]+'10'+w[i+2:]
            assert 3 < height < Q(9,2)
            assert a == carry(z)-carry(w) and b == carry(z[::-1])-carry(w[::-1])
            yield height,i,a,b


def distribution(s,m):
    w = base(s)
    D = 2**len(w)-3**s
    assert D%m == 0
    st = {(carry(w)%m,carry(w[::-1])%m):1}
    first = allpairs = None
    for j,(cap,i,a,b) in enumerate(sorted(choices(w)),1):
        t = st.copy()
        for (x,y),n in st.items():
            key = ((x+a)%m,(y+b)%m)
            t[key] = t.get(key,0)+n
        if first is None and (0,0) in t:
            first = (j,cap)
        if allpairs is None and len(t) == m*m:
            allpairs = (j,cap,len(st))
        st = t
    assert len(st) == m*m and sum(st.values()) == 1 << j
    print('k,s,m',len(w),s,m,'swaps',j,'words',sum(st.values()),'pairs',len(st))
    print('First (0,0) at',first[0],'cap',first[1], 'all pairs at',allpairs[0],
          'cap',allpairs[1],'previous pair count',allpairs[2])
    print('min/max multiplicity',min(st.values()),max(st.values()),
          'forward zero',sum(n for (x,y),n in st.items() if x==0),
          'both zero',st[0,0])
    return st


def enumerate_band(s,m):
    """Independent prefix recursion for the 27-bit example."""
    k = (3**s).bit_length()
    result = Counter()
    def visit(w,t):
        j = len(w)
        if j == k:
            if t == s:
                result[carry(w)%m,carry(w[::-1])%m] += 1
            return
        if j and not (1 << j < 3**t and 2*3**t <= 9 << j):
            return
        visit(w+'0',t)
        visit(w+'1',t+1)
    visit('',0)
    return result


def sieve():
    """Reconstruct every forward survivor modulo 551 from two exact half lists."""
    w = base(41)
    D = 2**65-3**41
    assert D == 19*29*17021*44835377399
    assert all(17021%i for i in range(2,131))
    switches = list(choices(w))
    def sums(items):
        out = [(0,0)]
        for _,_,a,b in items:
            out += [(x+a,y+b) for x,y in out]
        return out
    left = {}
    for j,(a,b) in enumerate(sums(switches[:11])):
        x,y = carry(w)+a,carry(w[::-1])+b
        left.setdefault(x%551,[]).append((x,y,j))
    n = both = 0
    for i,(a,b) in enumerate(sums(switches[11:])):
        for x,y,j in left.get((-a)%551,[]):
            B,R = x+a,y+b
            bits = list(w)
            mask = j+(i << 11)
            for index,(_,pos,_,_) in enumerate(switches):
                if mask >> index & 1:
                    bits[pos:pos+2] = '10'
            z = ''.join(bits)
            assert (B,R) == (carry(z),carry(z[::-1]))
            assert gcd(B,D) == 551 and B%17021 != 0
            n += 1
            if R%551 == 0:
                assert gcd(R,D) == 551 and R%17021 != 0
                if both == 0:
                    print('Sample passing both mod 551',z)
                    print('B,R',B,R,'mod 17021',B%17021,R%17021)
                both += 1
    assert (n,both) == (15232,39)
    print('All',n,'forward survivors fail mod 17021. Both directions fail there on all',both,'dual survivors.')


COEFF = {(2,2):(12,-25,12), (3,3):(72,-145,72),
         (2,3):(-204,-295,504), (3,2):(504,-295,-204)}


def errors():
    """Verify exact recurrence, then directly check injectivity on small moduli."""
    for (d,e),(a,b,c) in COEFF.items():
        r,t = Q(2**d,3**(d-1)),Q(2**e,3**(e-1))
        assert a+b*r+c*r*t == a+b/r+c/(r*t) == 0
    C = 3*max(sum(y*y for y in row) for row in COEFF.values())
    assert C == 1147971
    v = list(choices(base(41)))
    for m in (5,7,17,35,49,119):
        length = 12
        assert 3**(length-2)>153*m
        for start in range(len(v)-length+1):
            chunk = v[start:start+length]
            d = [b[1]-a[1] for a,b in zip(chunk,chunk[1:])]
            assert set(d) == {2,3}
            rows = [COEFF[a,b] for a,b in zip(d,d[1:])]
            seen = set()
            for x,y in product(range(m),repeat=2):
                h = [(a*x+b*y+m//2)%m-m//2 for _,_,a,b in chunk]
                e = [a*z+b*p+c*q for (a,b,c),z,p,q in zip(rows,h,h[1:],h[2:])]
                assert all(t%m == 0 for t in e)
                assert sum(t*t for t in e) <= C*sum(t*t for t in h)
                seen.add(tuple(e))
            assert len(seen)==m*m
        print('Distinct recurrence error vectors in every 12-site window mod',m, m*m)


def certificate():
    # The small logarithm estimates use pi>3.14, e>2.7, and the cubic Taylor bound.
    k, s, L, h = 114208327604,72057431991,15000,2750000
    assert 2**30 < 3**19 and 3**3 < 2**5
    assert (11*(k-2))//30 >= L*h
    assert 3**(L-2)>153*10**7100
    assert Q(314,100)**2*h/(2*1147971)>Q(118,10)
    x = Q(4,5)
    assert Q(27,10)**11*(1+x+x*x/2+x*x*x/6)>8*L
    assert Q(2*(L-2),8*L-1)<Q(1,3)
    # Verify that the specific pair has its first possible contraction at k.
    def logs(d):
        z = Q(d-1,d+1)
        a = sum(2*z**i/i for i in range(1,121,2))
        return a,a+2*z**121/(121*(1-z*z))
    a,b = logs(2)
    c,d = logs(3)
    assert 0 < k*a-s*d < k*b-s*c < a
    assert (k*a-s*d)*2**100>1 and k>25000
    print('Explicit length bound',k,'sites needed',L*h,'guaranteed',11*(k-2)//30)
    print('Verified constants for all moduli coprime to 6 through 10^7100')


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    total_checks()
    assert distribution(17,5) == enumerate_band(17,5)
    for m in (19,29,551):
        distribution(41,m)
    sieve()
    errors()
    certificate()
