"""Small global window for prime-index links. Python 3.10+."""
from math import gcd
from drop_stride_chains import primes


def step(x):
    return (3*x+1)//2 if x%2 else x//2


def walk(x,k):
    path = [x]
    for _ in range(k):
        path.append(step(path[-1]))
    return path


def first(x):
    w = [x]
    while w[-1]>=x:
        w.append(step(w[-1]))
    return w


def verify_word(x,k,s,d):
    V = 1
    path = first(x)
    assert len(path)==k+1 and path[k]==d
    for j,y in enumerate(path[:-1],1):
        V *= 3**(y%2)
        assert (V>1<<j)==(j<k)
    assert V==3**s


def check():
    assert sum(gcd(i,210)==1 for i in range(210))==48
    assert 606*(210-4*48) < 52*210 < 607*(210-4*48)
    P = primes(6000)
    assert len(P)>607
    up,down = [],[]
    signatures = {}
    for n in range(2,607):
        p = P[n]
        if p>4*n:
            continue
        a = first(n)
        if p in a:
            up.append((n,a.index(p)))
        b = [p]
        while b[-1]>n:
            b.append(step(b[-1]))
        if b[-1]==n:
            down.append(n)
            signatures[n] = len(b)-1,sum(y%2 for y in b[:-1])
    assert up==[(3,1),(7,2),(27,14)] and down==[2,4,5,10,14,19,20,23]
    assert [n for n in down if signatures[n]==(59,36)]==[20,23]
    assert 2**59 < 4*3**36
    print('P(n)<=4n, up and down',up,down)
    assert P[20]==71 and P[23]==83 and P[27]==103 and P[61]==283
    assert walk(23,5)==[23,35,53,80,40,20]
    assert walk(83,5)==[83,125,188,94,47,71]
    assert walk(27,5)==[27,41,62,31,47,71]
    ranks = {}
    for x in range(2,max(walk(27,59))+1):
        w=first(x)
        h=len(w)-1+sum(y%2 for y in w[:-1])
        ranks.setdefault(h,x)
    a = walk(27,59)
    seen = [(j,x) for j,x in enumerate(a) if x in ranks.values()]
    assert seen==[(0,27),(3,31),(4,47),(5,71),(11,91),(14,103),
                  (15,155),(26,167),(27,251),(30,283)]
    assert [next(h for h,z in ranks.items() if z==x) for j,x in seen]==[
        96,91,88,83,73,68,65,47,44,39]
    print('length records on the first descent of 27',seen)
    for args in [(27,59,37,23),(31,56,35,23),(83,4,2,47),
                 (47,54,34,46),(46,1,0,23),(23,5,3,20)]:
        verify_word(*args)
    for t in (0,1,17,1909):
        x = 27+(1<<59)*t
        r,p = 31+9*(1<<56)*t,3*x+2
        y = 23+3**37*t
        z = 47+27*(1<<55)*t
        assert first(x)[-1]==first(r)[-1]==y
        assert first(p)[-1]==z and first(z)[-1]==2*y and first(2*y)[-1]==y
        assert walk(x,4)[-1]==walk(p,4)[-1]==z
        assert p<4*y and (t==0 or y>606)
    print('synchronized merge and lifted landings verified')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
