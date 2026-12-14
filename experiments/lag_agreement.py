"""Lagged parity agreement on individual positive shortened trajectories.

The periodic word is prescribed only through J bits. No claim is made
about its realization forever or its extension as a positive cycle.
"""
from collections import defaultdict
from fractions import Fraction
import json

if not __debug__:
    raise RuntimeError('Assertions are required.')


def step(x):
    return (3*x+1)//2 if x & 1 else x//2


def order(d):
    assert d
    return (d & -d).bit_length()-1


def construct(q,s):
    J = q*q
    H = 1<<J
    # Exactly 0 < s - p*q < 1/q, for p = log_3(2).
    assert 2**q < 3**s and 3**(q*s) < 3*H
    C = 0
    counts = [(i*s+q-1)//q for i in range(J+1)]
    for i in range(J):
        if counts[i+1]>counts[i]:
            C = 3*C + (1<<i)
    x = H + (-C*pow(3**counts[J],-1,H))%H
    path = [x]
    for i in range(J):
        assert (path[i]&1) == counts[i+1]-counts[i]
        path.append(step(path[-1]))
    assert H*path[-1] == 3**counts[J]*x + C
    assert H<=min(path) and max(path)<20*H
    N = J-q
    total = 0
    for i in range(N):
        diff = path[i+q]-path[i]
        assert diff>0 and order(diff)>=N-i
        total += order(diff)
    assert total >= N*(N+1)//2
    return dict(q=q,s=s,J=J,N=N,low_64_bits=x%(1<<64),
                peak_ceiling_in_H=(max(path)+H-1)//H,
                initial_agreement=order(path[q]-x),
                normalized_sum=str(Fraction(total,N*J)))


def lag_scan(seed):
    path, seen, counts = [], set(), [0]
    x = seed
    while x not in seen:
        path.append(x)
        counts.append(counts[-1]+(x&1))
        seen.add(x)
        x = step(x)
    # Use every ordered time pair i < j and every dyadic scale below.
    # A=16. Within each lag take maximal intervals in the common band.
    cells = checks = gaps = 0
    longest, worst = None,None
    for J in range(6,22):
        H = 2**J
        inside = [H//16<=x<=16*H for x in path]
        for lag in range(1,len(path)):
            start = 0
            for stop in range(len(path)-lag+1):
                if stop<len(path)-lag and inside[stop] and inside[stop+lag]:
                    continue
                N = stop-start
                if N>=3*J:
                    cells += 1
                    orders = []
                    for i in range(start,stop):
                        p = order(path[i+lag]-path[i])
                        # Direct parity comparison even past the sampled stretch.
                        u,v = path[i],path[i+lag]
                        for _ in range(p):
                            assert u%2 == v%2
                            u,v = step(u),step(v)
                        assert u%2 != v%2
                        orders.append(p)
                    checks += N
                    for off in range(J):
                        groups = defaultdict(list)
                        for i in range(start+off,stop,J):
                            groups[counts[i+lag]-counts[i]].append(i)
                        for row in groups.values():
                            for i,j in zip(row,row[1:]):
                                s = counts[j]-counts[i]
                                assert s==counts[j+lag]-counts[i+lag]
                                d = path[i+lag]-path[i]
                                e = path[j+lag]-path[j]
                                # Positive normalized carries <= length*16^2/3.
                                assert 3*abs(2**(j-i)*e-3**s*d) <= 2**(j-i)*(j-i)*256
                                gaps += 1
                    data = [J,start,lag,N,sum(orders),max(orders)]
                    if longest is None or longest[3]*J<N*longest[0]:
                        longest = data
                    if worst is None or worst[4]*N*J<sum(orders)*worst[0]*worst[3]:
                        worst = data
                start = stop+1
    return dict(seed=seed,distinct_states=len(path),intervals=cells,tests=checks,
                matched_gaps=gaps,longest=longest,highest_mean=worst)


if __name__ == '__main__':
    print(json.dumps(dict(finite_repetitions=[construct(*r) for r in
                     [(3,2),(11,7),(19,12),(38,24),(84,53)]],
                     measures=['J','start','lag','length','agreement_sum','max'],
                     lag_scans=[lag_scan(x) for x in (27,77031,837799)]),indent=2))
