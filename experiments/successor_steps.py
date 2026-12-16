"""Polynomial and numerical certificates for Successor-steps.md.
Run from the repository root with Python 3.10+ and assertions enabled.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from math import factorial
from prime_tree_geometry import M, P, X, Y, add, mul, ranks


def diff(a, b):
    ans = Counter(M(b))
    ans.subtract(M(a))
    return {k:v for k,v in ans.items() if v}


D = {(0,1):1, (0,2):1, (1,1):-1}


def certificates():
    assert ranks(345)==(2,3,9) and ranks(346)==(1,40)
    groups = defaultdict(list)
    for n in range(1,167):
        groups[tuple(sorted(diff(n,n+1).items()))].append(n)
    assert sorted(v for v in groups.values() if len(v)>1)==[[7,13],[22,166]]
    for n in range(1,2050):
        step = diff(n,n+1)
        assert (-1)**n * sum(v for (x,_),v in step.items() if x==0)>0
        if n>=2:
            assert diff(P[n],P[n+1])==step
    assert (P[22],P[23])==(79,83) and 2*P[23]==166
    assert 2*P[167]!=15766
    hits = []
    for v in range(1,501):
        a,b = 2*P[P[3*v]],P[3*P[2*v]]
        assert diff(a,b)==D
        if b==a+1:
            hits.append((v,a,b))
    assert hits==[(1,22,23),(3,166,167),(56,15766,15767)]
    print('First hits',hits)
    u,v,r = 6,39,11079
    U,V = M(u),M(v)
    assert M(r)==add(mul(X,mul(U,V)),mul(Y,add(U,V)))
    a,b = 2*P[r],P[P[2*u]*P[2*v]]
    assert (a,b)==(234778,160049) and diff(a,b)==D
    print('Composite index, wrong distance',a,b)


def exp_bounds(t):
    """Positive rational input. Geometric upper bound for the tail."""
    s = sum(t**j/factorial(j) for j in range(61))
    assert 0<t<62
    return s,s+t**61/factorial(61)/(1-t/62)


def tail_constants():
    assert exp_bounds(Q(13))[1]<700000
    assert exp_bounds(Q('.69'))[1]<2
    assert exp_bounds(Q('.406'))[0]>Q(3,2)
    assert exp_bounds(Q('.224'))[0]>Q(5,4)
    assert exp_bounds(Q('2.6'))[0]>13
    assert exp_bounds(Q('2.1'))[1]<13
    assert exp_bounds(Q(3))[0]>10
    assert 1+Q(1,13)+Q(1,13**2)<Q('1.084')
    assert Q('1.084')*Q('.406')+Q('.1')/13<Q('.45')
    assert Q('.69')-Q('.45')/13>Q('.655')
    assert Q('.655')-Q('.1')/13>Q('.64')
    assert Q('.406')+Q('.224')<13*Q('.05')
    assert Q('.406')+2*Q('.224')<Q('.9')
    assert Q('.64')-Q('.45')*Q('1.4')==Q('.01')
    print('Rational bounds for the analytic tail passed')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    certificates()
    tail_constants()
