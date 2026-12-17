"""Exact inverse tree and parity costs. Run without -O."""
from fractions import Fraction as Q
from itertools import product
from math import lcm


def inverse(labels, delta, h=1):
    """Yield each origin choice mod 3 and the resulting previous phase data."""
    assert h % 2 and h % 3 and min(labels) == delta[0] == 0
    for v in (1, 2):
        u = [(v+x*pow(h,-1,3)) % 3 for x in delta]
        if 0 in u:
            continue
        a = tuple(1 if r == pow(-1, b+1, 3) else 2
                  for r,b in zip(u,labels))
        T = max(c-b for c,b in zip(a,labels))
        earlier = tuple(b-c+T for c,b in zip(a,labels))
        numerators = [(x << T)-h*((1 << c)-(1 << earlier[0]))
                      for x,c in zip(delta,earlier)]
        assert T >= 1 and all(x%3 == 0 for x in numerators)
        yield v, a, earlier, tuple(x//3 for x in numerators)


def tree():
    b = (0,0,1)
    g = (0,6,15)
    assert [x for x in range(4) if all((x+j) % (2 << a) == 1 << a
                                      for j,a in zip(g,b))] == [3]
    states = [(b, g)]
    history = []
    for depth in range(3):
        states = [(d, f) for labels,delta in states
                  for _,_,d,f in inverse(labels,delta)]
        history.append([f for _,f in states])
    assert history == [[(0,8,19),(0,4,10)],[(0,5,13)],[]]
    print('successive triple lists',history)
    for i,j in ((0,1),(0,2),(1,2)):
        labels,delta = (b[i],b[j]), (0,g[j]-g[i])
        assert len(list(inverse(labels,delta))) == 2
        for _ in range(120):
            steps = list(inverse(labels,delta))
            assert steps
            _,_,labels,delta = steps[-1]
    # Enumerate attainable difference residues via all odd-row histories.
    row = {0}
    for n in range(1,6):
        M = 3**n
        row = {((3*x+1)*pow(2**a,-1,M)) % M for x in row for a in (1,2)}
        assert len(row) == 2**n
        residues = {((x1-x0)%M,(2*x2-x0)%M)
                    for x0,x1,x2 in product(row, repeat=3)}
        assert len(residues) <= 8**n
        assert ((6%M,15%M) in residues) == (n < 3)
        print('depth, feasible triple residues, all', n, len(residues), 9**n)


def pairs():
    # Every prescribed exponent pair can be checked on odd predecessors
    # represented by its ternary input. No cap in the formulas.
    tested = 0
    for h,d,a,b in product((1,5,7),range(-6,7),range(1,10),range(1,10)):
        # Produce odd inputs with exactly these exponents.
        def row(t):
            y = 6*(1 << t) + (((1 << t)-h)*pow(3,-1,2 << t) % (2 << t))
            if y%3 == 0:
                y += 2 << t
            x, r = divmod(3*y+h,1 << t)
            assert not r and x%2 == y%2 == 1 and x%3 and y%3
            return y,x
        u,x = row(a)
        v,y = row(b)
        e = d+b-a
        z = (v << max(0,d))-(u << max(0,-d))
        Z = (y << max(0,e))-(x << max(0,-e))
        T = a+max(0,-d)-max(0,-e)
        assert T >= 1 and (Z << T) == 3*z+h*((1 << max(0,d))-(1 << max(0,-d)))
        options = [(A,B) for A,B in product((1,2),repeat=2)
                   if (h*(pow(-1,max(0,e)+B,3)-pow(-1,max(0,-e)+A,3))-Z)%3 == 0]
        assert (2-a%2,2-b%2) in options
        assert len(options) == (1 if d%2 else 2)
        assert (Z%3 == 0) == (d%2 == 0)
        tested += 1
    print('signed row tests',tested)


def constants():
    # Strict upper bound on rho and the full exponential rate.
    def check(q,r,xi,p,w,upper):
        assert upper > 1+q and (upper-1-q)**2 > 3+q*q
        factors = [(upper,1+xi), (1+q,Q(1,2)),
                   (1/(1-r),2*(2+xi)), (1/q,p*(2+xi))]
        if r:
            factors.append((1/r,w*(2+xi)))
        exponent = lcm(*(a.denominator for _,a in factors))
        value = Q(1)
        for x,a in factors:
            value *= x**int(a*exponent)
        assert value < 3**exponent
    check(Q(1,500),Q(1,500),Q(1,50),Q(1,200),0,Q(27341,10000))
    check(Q(1,50),Q(0),Q(1,50),Q(7,1000),0,Q(27522,10000))
    check(Q(1,50),Q(0),Q(0),Q(97,10000),0,Q(27522,10000))
    print('strict transfer inequalities passed')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    tree()
    pairs()
    constants()
