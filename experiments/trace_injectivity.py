"""Exact finite trace-fiber checks. Python 3.9+, no dependencies.

Enumerates every positive start through H for each tested H and modulus.
Checks every pair in every non-singleton fiber, tracking synchronized mergers
separately. A graph BFS certificate and all bounds use integer arithmetic.
"""
from collections import defaultdict, deque
from itertools import combinations
from math import gcd, isqrt


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def path(x, n):
    v = [x]
    for _ in range(n):
        v.append(step(v[-1]))
    return tuple(v)


def shortest_gap(m):
    """First positive return from zero for the two affine maps on z."""
    inv = (m+1)//2
    queue, dist = deque([0]), {0: 0}
    while queue:
        z = queue.popleft()
        for a in (1, 3):
            w = (a*z+1)*inv % m
            if w == 0:
                return dist[z]+1
            if w not in dist:
                dist[w] = dist[z]+1
                queue.append(w)
    raise AssertionError("the even map is a permutation")


def recover(H, m, n, g):
    T = ((H-1)//m).bit_length()-1
    U = H
    for t in range(T+1):
        U = (3*U+1)//2
        # One mismatch at t, or two with the next one at t+g or later.
        if m*2**(n-t-1) <= U-1:
            return False
        if t+g < n and m*2**(g-1) <= U-1:
            return False
    return True


def count_cap(H, m, n, g):
    """Sum of the integer upper bounds from the signed carry equation."""
    T = ((H-1)//m).bit_length()-1
    U = H
    C = 0
    for t in range(T+1):
        U = (3*U+1)//2
        K = (H-1)//(m*2**t)
        for d in [n-t]+list(range(g, n-t)):
            if m*2**(d-1) > U-1:
                continue
            for s in range(t+1):
                B = (4*H*3**s)//(m*2**(t+d))
                C += 4*K*B*2**(t-s)
    return C


def check_pair(H, m, n, g, X, Y):
    diff = [i for i in range(n) if (X[i]-Y[i])%2]
    assert diff
    t = diff[0]
    if X[t]%2 == 0:
        X,Y = Y,X
    assert X[t]%2 == 1 and Y[t]%2 == 0
    assert (Y[0]-X[0])%(m*2**t)==0 and m*2**t < H
    assert (2*X[t]+1)%m == 0
    if X[n] == Y[n]:
        return 'merged'
    d = (diff[1] if len(diff)>1 else n) - t
    assert (X[t+1]-Y[t+1])%(m*2**(d-1)) == 0
    b = (X[t+1]-Y[t+1])//(m*2**(d-1))
    k = (Y[0]-X[0])//(m*2**t)
    assert b and k
    c=s=0
    for i in range(t):
        if X[i]%2:
            c=3*c+2**i
            s+=1
    assert 0 <= c <= 2**(t-s)*3**s-2**t
    assert 3**s*(3*X[0]-Y[0])+2*c+2**t == m*2**(t+d)*b
    assert m*2**(t+d)*abs(b)<=4*H*3**s
    assert (m*2**(t+d)*b-2**t-2*c)%3**s==0
    pairval=(m*2**(t+d)*b-2**t-2*c)//3**s
    xx=(pairval+m*2**t*k)//2
    assert (xx,xx+m*2**t*k)==(X[0],Y[0])
    L=min(min(X[:-1]),min(Y[:-1]))
    U=max(max(X[:-1]),max(Y[:-1]))
    W=max(max(X),max(Y))-min(min(X),min(Y))
    if len(diff) == 1:
        assert m*2**n < 3**(t+1)*(H+1)
        assert m*m*2**(n-1) <= W*W
        return 'single'
    assert d >= g and m <= 3**d-2**d
    assert m*m <= d*(U-L)*(2*U+1)//(2*L+1)
    assert m*2**(d-1) <= U-L
    s_mid=sum(x%2 for x in X[t+1:t+d])
    assert m*3**s_mid <= U-L
    assert m <= 2**(d-s_mid+1)*3**s_mid-3**s_mid-2**d
    return 'multiple'


def witness(t):
    q = 3**t
    for d in (q.bit_length()+4, q.bit_length()+5):
        D = 2**d
        m = (-pow(D,-1,q))%q
        if m%2 == 0:
            m += q
        if 2*m >= q:
            break
    assert q <= 2*m < 4*q and gcd(m,6)==1
    u = (1+m*D)//q
    assert u*q == 1+m*D
    j = 1 if (u-m)%4 == 0 else 3
    A, B = (u-j*m)//2, (u-3*j*m)//2
    assert 0 < B < A <= D and A%2==0 and B%2==1
    n = t+d
    X, Y = path(2**t*A-1,n), path(2**t*B-1,n)
    assert all((x-y)%m==0 and x!=y for x,y in zip(X,Y))
    assert [i for i in range(n) if (X[i]-Y[i])%2]==[t]
    assert X[t+1]-Y[t+1]==m*2**(d-1)
    return n,m,X[0],Y[0]


def main():
    assert __debug__
    cases = [witness(t) for t in range(2,513)]
    print("Sharp single-mismatch lifts:", len(cases), "first (length, m, x, y):", cases[0])
    sizes=(16,32,64,128,256,512,1024,2048)
    moduli=[m for m in range(5,400) if gcd(m,6)==1]
    gap={m:shortest_gap(m) for m in moduli}
    for m,g in gap.items():
        assert 3**g - 2**g >= m
    total=rows=branched=certs=graphgain=0
    kinds=defaultdict(int)
    for H in sizes:
        n=(H-1).bit_length()
        paths=[path(x,n) for x in range(1,H+1)]
        maxbad=maxsingle=maxmulti=0
        countgap=0
        for m in moduli:
            if m>=H:
                continue
            g=gap[m]
            T=((H-1)//m).bit_length()-1
            table=defaultdict(list)
            for X in paths:
                table[tuple(z%m for z in X)].append(X)
            bad=unmerged=0
            for trace,var in table.items():
                if len(var)<2:
                    continue
                bad+=len(var)
                B=sum((2*z+1)%m==0 for z in trace[:T+1])
                assert len(var)<=2**B and B<=1+T//g
                assert len({tuple(x%2 for x in X[:T+1]) for X in var})==len(var)
                for X,Y in combinations(var,2):
                    kind=check_pair(H,m,n,g,X,Y)
                    kinds[kind]+=1
                    if kind!='merged':
                        unmerged+=1
                        maxbad=max(maxbad,m)
                        if kind=='single':
                            maxsingle=max(maxsingle,m)
                        else:
                            maxmulti=max(maxmulti,m)
            assert bad <= sum(2**t*((H-1)//(m*2**t)+1) for t in range(T+1))
            assert bad*m < (T+3)*H
            assert unmerged<=count_cap(H,m,n,g)
            guaranteed=recover(H,m,n,g)
            if guaranteed:
                assert not unmerged
                certs+=1
            cheap=1
            while 3**cheap-2**cheap<m:
                cheap+=1
            if guaranteed and not recover(H,m,n,cheap):
                graphgain+=1
                countgap+=1
            rows+=H
            total+=1
            branched+=bad
        print(f"H={H:4}, largest tested unmerged collision modulus {maxbad:3}, "
              f"single {maxsingle:3}, multiple {maxmulti:3}, extra graph certificates {countgap:3}")
    print(f"{total} height/modulus cases, {rows} input rows, {branched} nonsingleton rows, "
          f"{certs} certified recoveries ({graphgain} extra by BFS), pair counts {dict(kinds)}")
    assert min(kinds[k] for k in ('merged','single','multiple'))>0


if __name__=='__main__':
    main()
