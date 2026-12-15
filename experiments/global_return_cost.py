"""Exact, standard-library checks for research/Global-return-cost.md."""
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm, comb
import json


def compositions(total, n):
    if n == 1:
        yield (total,)
    else:
        for first in range(total+1):
            for rest in compositions(total-first, n-1):
                yield (first,) + rest


def constant(extras):
    # C_k only uses the first k-1 exponents.
    c = power = 1
    for d in extras:
        power <<= d+1
        c = 3*c+power
    return c


def constraints(marks, cyclic):
    n = len(marks)
    for i in range(n):
        for k in range(1, (n+1 if cyclic else n-i)):
            m = gcd(marks[i], marks[(i+k) % n])
            if m > 1:
                assert k > 1
                yield i, i+k, m


def minimum(i, j, m, cap):
    for t in range(cap+1):
        if any(constant(v) % m == 0 for v in compositions(t, j-i-1)):
            return t
    raise ValueError("No witness within the search cap")


def joint(arcs, slots, cap):
    def valid(d):
        return all(constant(d[t % slots] for t in range(i,j-1)) % m == 0
                   for i,j,m,_ in arcs)
    tried = paid = 0
    for t in range(cap+1):
        solutions = []
        for d in compositions(t, slots):
            tried += 1
            paid += all(sum(d[r % slots] for r in range(i,j-1)) >= c for i,j,_,c in arcs)
            if valid(d):
                solutions.append(d)
        if solutions:
            assert tried == comb(t+slots, slots)
            return dict(cost=t, tested=tried, meet_all_prices=paid, solutions=solutions)
    raise ValueError("No joint witness within the search cap")


def path(start, steps):
    xs, ds = [start], []
    for _ in range(steps):
        y = 3*xs[-1]+1
        e = (y & -y).bit_length()-1
        ds.append(e-1)
        xs.append(y >> e)
    arcs = [(i,j,m,minimum(i,j,m,sum(ds[i:j-1])))
            for i,j,m in constraints(xs,False)]
    dp = [0]
    for t in range(1,steps+1):
        dp.append(max([dp[-1]]+[dp[i]+c for i,j,_,c in arcs if j-1 == t]))
    # Independent exhaustive disjoint-subset check.
    best = 0
    for k in range(len(arcs)+1):
        for subset in combinations(arcs,k):
            if all(j-1 <= p or q-1 <= i
                   for (i,j,_,_), (p,q,_,_) in combinations(subset,2)):
                best = max(best,sum(c for _,_,_,c in subset))
    cert = joint(arcs,steps-1,sum(ds))
    assert best == dp[-1] <= cert['cost'] <= sum(ds)
    assert cert['solutions'] == [tuple(ds[:-1])] and ds[-1] == 0
    return dict(states=xs,extras=ds,arcs=arcs,naive=sum(c for _,_,_,c in arcs),
                prefix_bounds=dp,disjoint=best,joint=cert,actual=sum(ds))


def cyclic():
    marks = [5,7,31]
    n = len(marks)
    arcs = [(i,j,m,minimum(i,j,m,7)) for i,j,m in constraints(marks,True)]
    edges = [(i,1,0) for i in range(n)]+[(i,j-1-i,c) for i,j,_,c in arcs]
    def cycles(at, seen, length, weight):
        for u,delta,c in edges:
            if u != at:
                continue
            v = (at+delta) % n
            if v == seen[0]:
                assert (length+delta) % n == 0
                yield Fraction(weight+c, (length+delta)//n)
            elif v not in seen:
                yield from cycles(v,seen+[v],length+delta,weight+c)
    rate = max(r for i in range(n) for r in cycles(i,[i],0,0))
    lower = -(-rate.numerator//rate.denominator)
    def fits(d):
        return all(sum(d[r % n] for r in range(i,j-1)) >= c for i,j,_,c in arcs)
    feasible = [d for t in range(lower+1) for d in compositions(t,n) if fits(d)]
    assert feasible and min(map(sum,feasible)) == lower
    cert = joint(arcs,n,7)
    assert rate == Fraction(7,2) and cert['cost'] == 7
    e = [z+1 for z in cert['solutions'][0]]
    M = lcm(*marks)
    for x in range(M):
        r, states = x,[]
        for h in e:
            states.append(r)
            r = (3*r+1)*pow(2,-h,M) % M
        if r == x and all(y%m == 0 for y,m in zip(states,marks)):
            break
    else:
        raise AssertionError("Missing closed modular walk")
    return dict(marks=marks, arcs=arcs, rate=str(rate), relaxation=lower,
                minimizer=feasible[0],joint=cert,modulus=M,residue_walk=states)


def potential():
    M = 55
    edges = []
    for x in range(M):
        edges.append((x, x*pow(2,-1,M) % M, 1))
        edges.append((x, (3*x+1)*pow(2,-1,M) % M, 2-3*(x%5==0)-3*(x%11==0)))
    P = [0]*M
    for _ in range(M-1):
        for x,y,c in edges:
            P[x] = min(P[x],c+P[y])
    assert all(c+P[y]-P[x] >= 0 for x,y,c in edges)
    r, visits = 40, 0
    walk = []
    for e in [1,3]:
        walk.append(r)
        visits += (r%5==0)+(r%11==0)
        r = (3*r+1)*pow(2,-e,M) % M
    assert r == 40 and 3*visits == 4+2
    return dict(modulus=M, potential=P, verified_edges=len(edges),
                tight_word=[1,3], odd_residues=walk)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    assert constant((2,1)) == 65 and minimum(0,3,5,3) == 3
    assert sorted(constant(v) for t in range(3) for v in compositions(t,2)) == [19,23,29,31,37,49]
    a, b = path(3575,6), path(2107,7)
    assert (a['naive'],a['disjoint'],a['actual']) == (12,3,3)
    assert (b['naive'],b['disjoint'],b['actual']) == (7,3,5)
    assert b['joint']['meet_all_prices'] == 138
    print(json.dumps(dict(paths=[a,b],cyclic=cyclic(),potential=potential()),indent=2))
