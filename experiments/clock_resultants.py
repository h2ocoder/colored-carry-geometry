"""Integer checks for Clock-resultants.md. Standard Python 3.9+, assertions on."""
from fractions import Fraction as Q
from math import gcd
from collections import Counter


def det(rows):
    """Fraction-free elimination, exact even with row exchanges."""
    A = [r[:] for r in rows]
    n = len(A)
    if n == 0:
        return 1
    prev = sign = 1
    for i in range(n-1):
        if not A[i][i]:
            j = next((j for j in range(i+1,n) if A[j][i]),None)
            if j is None:
                return 0
            A[i],A[j] = A[j],A[i]
            sign = -sign
        z = A[i][i]
        for j in range(i+1,n):
            w = A[j][i]
            for r in range(i+1,n):
                y = A[j][r]*z - A[i][r]*w
                assert y%prev == 0
                A[j][r] = y//prev
        prev = z
    return sign*A[-1][-1]


def sylvester(F,g,A,C,r,d):
    """Rows are shifts of F, C X^d-A Z^r modulo Z^g-1."""
    L = max(j for j,q in F)
    n = L+d
    rows = []
    for poly,num in ((F,d),({(d,0):C,(0,r%g):-A},L)):
        for e in range(num):
            for f in range(g):
                row = [0]*(n*g)
                for (j,q),c in poly.items():
                    row[g*(e+j)+(f+q)%g] = c
                rows.append(row)
    assert len(rows)==n*g
    return abs(det(rows))


def check_word(w,examples):
    k,s = len(w),sum(w)
    g = gcd(k,s)
    K,S = k//g,s//g
    D = 2**k-3**s
    assert D>0 and s>0
    u = pow(S,-1,K)
    v = (1-S*u)//K
    h = [K*sum(w[:i])-S*i for i in range(k)]
    assert h[0] == 0 < min(h[1:]) and max(h)<2*K
    B = 0
    for i,bit in enumerate(w):
        if bit:
            B = 3*B+(1 << i)
    G = gcd(D,B)
    F = Counter({(0,q):1 for q in range(g)})
    occupied = set()
    for i,height in enumerate(h):
        level,j = divmod(height,K)
        assert (i+u*j)%K == 0
        q = ((i+u*j)//K)%g
        assert (j,q) not in occupied
        occupied.add((j,q))
        if level:
            F[j,q] -= 1
            F[j+1,q] += 1
    F = {p:c for p,c in F.items() if c}
    assert all(abs(c)==1 for c in F.values())
    assert {q:c for (j,q),c in F.items() if j==0} == {0:1}
    L = max(0,max(h)+1-K)
    assert max(j for j,q in F) == L
    N = len(F)
    assert N<=g*(L+1)
    t = (pow(2,-u,D)*pow(3,-v,D))%D
    omega = (pow(2,K,D)*pow(3,-S,D))%D
    assert (pow(omega,g,D)-1)%D == 0
    f = sum(c*pow(t,j,D)*pow(omega,q,D) for (j,q),c in F.items())%D
    # (1-t)*4B/3^s = (2/3)F. This identity holds even when 1-t
    # is a zero divisor. The divisibility G|F suffices for the bound.
    assert (6*(1-t)*B-3**s*f)%D==0 and f%G==0
    for a,b in ((1,1),(2,1)):
        delta = b*K-a*S
        if not delta:
            continue
        # t^K = 3^{-1} omega^{-u}, t^S = 2^{-1} omega^v
        A,C,r = 2**a,3**b,-u*b-v*a
        d = abs(delta)
        if delta<0:
            A,C,r = C,A,-r
        assert (C*pow(t,d,D)-A*pow(omega,r,D))%D == 0
        R = sylvester(F,g,A,C,r,d)
        assert R>0 and R%G == 0
        assert R**2 <= (N**d*(A*A+C*C)**L)**g
        examples.append((k,s,D,B,G,N,L,a,b,R))
    return g


def small():
    counts, examples = Counter(),[]
    for k in range(2,17):
        for mask in range(1,1 << k):
            s = bin(mask).count("1")
            if 3**s>=1 << k:
                continue
            g = gcd(k,s)
            t = 0
            for i in range(1,k):
                t += k*((mask >> (i-1)) & 1)-s
                if not 0<t<2*k:
                    break
            else:
                w = [(mask>>i)&1 for i in range(k)]
                assert check_word(w,examples) == g
                counts[g] += 1
    print('Rooted words through 16 bits by gcd',sorted(counts.items()))
    print('Words',sum(counts.values()),'integer determinants',len(examples))
    assert sum(counts.values()) == 3448
    for k in (2,3,4):
        certs = [e for e in examples if gcd(e[0],e[1])==k and e[4]>1]
        if certs:
            print('Sample (length, ones, D, B, G, N, L, a, b, abs determinant)',min(certs,key=lambda e:e[-1]))


def logs(b):
    x = Q(b-1,b+1)
    low = sum(2*x**i/i for i in range(1,321,2))
    return low,low+2*x**321/(321*(1-x*x))


def upper(x):
    # log2 upper bound in thousandths by integer powers
    return Q((x**1000).bit_length(),1000)


def certificate(K,S,g,h,a,b,percent):
    k,s = g*K,g*S
    assert gcd(K,S)==1 and 0<S<K
    l2,u2 = logs(2)
    l3,u3 = logs(3)
    # 2^-150 < lambda < ln(3)/K, hence D > 2^(k-151).
    assert Q(1,1<<150)<k*l2-s*u3<k*u2-s*l3<l3/K
    M = K//h
    L = M+2
    assert L<K and M<min(S,K-S)
    d = abs(b*K-a*S)
    assert d>0
    bound = g*(L*upper(4**a+9**b)+d*upper(g*(L+1)))/2
    assert k-151-bound > k*Q(percent,100)
    print('k,s',k,s,'g,h',g,h,'a,b',a,b,'L at most',L)
    print('At least 2^'+str(g*M)+' words. log2 G/k below',
          str((bound*10000//k+1))+'/10000. log2 Q/k above',str(percent)+'/100.')


if __name__=='__main__':
    if not __debug__:
        raise SystemExit("Enable assertions")
    small()
    certificate(114208327604,72057431991,1,100,19,12,61)
    certificate(217976794617,137528045312,2,100,19,12,60)
    certificate(58747876685935641174643852319853461199,
                37065783360303743706198517700062797662,1,1000,84,53,80)
