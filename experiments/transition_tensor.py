"""Exact checks for research/Transition-tensor.md. No dependencies."""
from collections import Counter
from itertools import product, permutations
from math import comb, gcd, prod


def step(x):
    return (3*x+1)//2 if x%2 else x//2


def path(seed,n):
    xs=[seed]
    for _ in range(n):
        xs.append(step(xs[-1]))
    return xs


def table(rs,bits):
    assert len(rs)==len(bits)+1
    return Counter(zip(bits,rs,rs[1:]))


def observe(seed,n,m):
    xs=path(seed,n)
    rs=[x%m for x in xs]
    bits=[x%2 for x in xs[:-1]]
    return xs,rs,bits,table(rs,bits)


def margins(t,branch=False):
    I,O,B=Counter(),Counter(),Counter()
    for (a,r,y),w in t.items():
        I[(a,r) if branch else r]+=w
        O[(a,y) if branch else y]+=w
        B[a]+=w
    return I,O,B


def det(t,m):
    # Coefficient j multiplies s^(m-j) t^j.
    ans=[0]*(m+1)
    for perm in permutations(range(m)):
        inv=sum(b>a for i,a in enumerate(perm) for b in perm[:i])
        p=[(-1)**inv]
        for r,y in enumerate(perm):
            A=t[0,r,y]
            B=t[1,r,y]
            p=[A*u+B*v for u,v in zip(p+[0],[0]+p)]
        ans=[x+y for x,y in zip(ans,p)]
    return ans


def rank(rows,p=1000003):
    basis={}
    for row in rows:
        x={j:v%p for j,v in row.items() if v%p}
        while x:
            j=min(x)
            if j not in basis:
                a=pow(x[j],-1,p)
                basis[j]={i:v*a%p for i,v in x.items()}
                break
            a=x[j]
            for i,v in basis[j].items():
                u=(x.get(i,0)-v*a)%p
                if u: x[i]=u
                else: x.pop(i,None)
    return len(basis)


def flatten(t):
    ranks=[]
    for i in range(3):
        rows={}
        for e,w in t.items():
            rows.setdefault(e[i],{})[e[:i]+e[i+1:]]=w
        ranks.append(rank(rows.values()))
    return ranks


def scaled_equal(a,b):
    return a==b or a==[-v for v in b]


def factors(t,m):
    e,o=([0]*m for _ in range(2))
    for (a,r,y),w in t.items():
        assert (2*y-(1+2*a)*r-a)%m==0
        (o if a else e)[r]+=w
    ans=[1]
    seen=set()
    for r in range(m):
        if r in seen:continue
        u=r
        cyc=[]
        while u not in seen:
            cyc.append(u)
            seen.add(u)
            u=(3*u+1)%m
        assert u==r
        k=len(cyc)
        assert (pow(3,k,m)-1)*(2*r+1)%m==0
        A=prod(e[j] for j in cyc)
        B=(-1)**(k-1)*prod(o[j] for j in cyc)
        ans=[A*x+B*y for x,y in zip(ans+[0]*k,[0]*k+ans)]
    return ans


def contraction(t,N):
    # An explicit minor modulo 1000003 lower bounds rank over C as well.
    from random import Random
    gen=Random(458+N)
    coeff={b:gen.randrange(1,1000003) for b in product((0,1),repeat=N)}
    rows={}
    for item in product(t,repeat=N):
        a,r,y=zip(*item)
        row=rows.setdefault(r,Counter())
        row[y]+=coeff[a]*prod(t[e] for e in item)
    return rank(rows.values())


def formula(N):
    return sum(comb(N,a)*comb(N-a,b)*(1<<(N-a-b+min(a,b)))
               for a in range(N+1) for b in range(N-a+1))


def closed_control():
    xs,rs,bits,t=observe(45,6,5)
    assert xs==[45,68,34,17,26,13,20] and rs==[0,3,4,2,1,3,0]
    assert bits==[1,0,0,1,0,1]
    fake=[0,1,4,2,3,3,0]
    z=table(fake,bits)
    assert margins(t,True)==margins(z,True)
    assert flatten(t)==flatten(z)==[2,5,5]
    assert not any(det(t,5)) and scaled_equal(det(z,5),[0,0,0,1,0,0])
    # Endpoints, ordered bits, per-branch input and output counts fixed.
    candidates=[]
    for middle in product(range(5),repeat=5):
        word=[0,*middle,0]
        if margins(table(word,bits),True)==margins(t,True):
            candidates.append(word)
    assert fake in candidates and rs in candidates
    valid=[w for w in candidates if all((2*y-(1+2*a)*r-a)%5==0
             for a,r,y in zip(bits,w,w[1:]))]
    assert valid==[rs]
    print('45 controls: total, distinct tables, affine, regular',
          len(candidates),len({frozenset(table(w,bits).items()) for w in candidates}),
          len(valid),sum(any(det(table(w,bits),5)) for w in candidates))
    def overlap(w):
        u=Counter((2*bits[i]+bits[i+1],w[i],w[i+2]) for i in range(5))
        return tuple(flatten(u))
    assert {overlap(w) for w in candidates}=={(3,5,5),(3,4,5),(3,5,4),(3,4,4)}
    assert [w for w in candidates if overlap(w)==(3,5,5)]==[rs]
    for w in candidates: print(' ',w,'rank',contraction(table(w,bits),1),'two-step ranks',overlap(w))
    for N in range(1,5):
        a,b=contraction(t,N),contraction(z,N)
        assert (a,b)==(formula(N),5**N)
        print('Power',N,'ranks',a,b)


def actual_pair():
    X,R,A,t=observe(6522,15,5)
    Y,S,B,z=observe(6417,15,5)
    assert X[-1]==436 and Y[-1]==431
    assert (R[0],R[-1])==(S[0],S[-1])==(2,1)
    assert margins(t)==margins(z)
    assert flatten(t)==flatten(z)==[2,5,5]
    assert scaled_equal(det(t,5),[4,0,0,0,-32,0])
    assert scaled_equal(det(z,5),[0,64,0,0,0,0])
    assert rank({y:1} for a,x,y in z if a)==4
    z[1,4,4]+=1
    assert scaled_equal(det(z,5),[0,64,0,0,0,-4])
    print('Genuine 15-step paths, matching margins:',margins(t))


def arithmetic_pair():
    xs=path(2954041617,32)
    assert (xs[16],xs[32])==(295737722,29607167)
    for i,goal,axis in [(0,2,1),(16,4,0)]:
        t=observe(xs[i],16,5)[-1]
        assert sum(w*w for w in t.values())==38
        odd={(a,x,y) for (a,x,y),w in t.items() if w%2}
        active={x for _,x,y in odd}
        chosen={(x,y) for a,x,y in odd if a==axis}
        assert len(active)==len(chosen)==len({y for _,y in chosen})==goal
        assert len({x for x,y in chosen})==goal
        for N in range(1,6):
            e={(tuple(x for x,y in pair),tuple(y for x,y in pair)) for pair in product(chosen,repeat=N)}
            assert len({r for r,c in e})==len({c for r,c in e})==goal**N
        print('Window',i,'nonzero cells mod 2', sorted(odd),'max contraction rank',goal)


def word_map(bits,m):
    f=[]
    for r in range(m):
        y=r
        for a in bits:
            y=((1+2*a)*y+a)*pow(2,-1,m)%m
        f.append(y)
    assert len(set(f))==m
    return f


def swap_tests():
    count=0
    for m in range(5,91):
        if gcd(m,6)!=1: continue
        for k in range(2,8):
            for w in product((0,1),repeat=k):
                for i in range(k-1):
                    if w[i:i+2]!=(0,1): continue
                    v=w[:i]+(1,0)+w[i+2:]
                    f,g=word_map(w,m),word_map(v,m)
                    inv={y:r for r,y in enumerate(g)}
                    delta=(inv[f[0]])%m
                    assert delta==pow(2,i,m)*pow(3,-1-sum(w[:i]),m)%m
                    assert gcd(delta,m)==1
                    assert all((inv[f[r]]-r)%m==delta for r in range(m))
                    assert len({(delta*j)%m for j in range(m)})==m
                    count+=1
    print('Adjacent-swap instances:',count)


def resonance(nmax=11):
    tested=hits=primitive=0
    for n in range(1,nmax+1):
        for w in product((0,1),repeat=n):
            s=sum(w)
            D=2**n-3**s
            if not s or D<=0: continue
            C=0
            for i,a in enumerate(w):
                if a:C=3*C+(1<<i)
            tested+=1
            r=0
            for a in w:r=((1+2*a)*r+a)*pow(2,-1,D)%D
            assert (r==0)==(C%D==0)
            if r:continue
            hits+=1
            xs=path(C//D,n)
            assert xs[-1]==xs[0] and tuple(x%2 for x in xs[:-1])==w
            if all(w!=w[:j]*(n//j) for j in range(1,n) if n%j==0):
                primitive+=1
                assert n==2 and set(xs)=={1,2}
    print('Resonant words, closed, primitive (rooted):',tested,hits,primitive)


if __name__=='__main__':
    if not __debug__: raise SystemExit('Enable assertions')
    closed_control()
    actual_pair()
    arithmetic_pair()
    swap_tests()
    for m in (5,7):
        for x in range(1,101):
            t=observe(x,30,m)[-1]
            assert scaled_equal(det(t,m),factors(t,m))
    print('Independent determinant expansions:',200)
    resonance(15)
