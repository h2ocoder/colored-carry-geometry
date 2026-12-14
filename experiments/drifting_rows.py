"""Finite audits of two deductions from the parity comparison work.

Cycle parameters Q vary. A cycle census at growing Q cannot test a limit
taken at fixed Q. The row calculation tests the local form cancellations,
not an asymptotic exclusion.
"""
from collections import Counter
from itertools import product
from math import gcd
import json
from agreement_budget import step, v2

if not __debug__:
    raise RuntimeError("Enable assertions.")


def rotations(n):
    shifts = cycles = 0
    small = Counter()
    nearest = Counter()
    for w in range(1,1<<n):
        k = w.bit_count()
        d = 2**n-3**k
        if d<=0:
            continue
        words = [(w>>j) | ((w%(1<<j))<<(n-j)) for j in range(n)]
        if w!=min(words) or len(set(words))<n:
            continue
        carry = 0
        for i in range(n):
            if (w>>i)&1:
                carry = 3*carry + 2**i
        g = gcd(carry,d)
        x,Q = carry//g,d//g
        traj = []
        for i in range(n):
            traj.append(x)
            assert x%2 == (w>>i)&1
            x = step(x,Q)
        assert len(set(traj))==n and x==traj[0]
        # Exact correction over the full cycle is 2^n / 3^k.
        lo = traj.index(min(traj))
        ds = []
        for lag in range(1,n):
            m = (words[lag]^w).bit_count()
            assert m>0 and m%2==0
            z = traj[(lo+lag)%n]
            assert z*3**k <= traj[lo]*3**m*2**n
            # Only m/2 mismatches can favour either one of the two paths.
            assert z*3**k <= traj[lo]*3**(m//2)*2**n
            shifts += 1
            ds.append(m)
        nearest[min(ds)] += 1
        if Q<=31:
            small[Q] += 1
        cycles += 1
    return dict(period=n, primitive=cycles,shifts=shifts,
                min_distances=dict(sorted(nearest.items())),Q_through_31=dict(sorted(small.items())))


def lifted(x,y,step_len,rows,stats):
    times = [i*step_len for i in range(rows)]
    T = times[-1]

    def observe(z):
        path, counts = [z],[0]
        for t in range(T):
            counts.append(counts[-1]+(z&1))
            z = step(z)
            path.append(z)
        return [path[t] for t in times], [counts[-1]-counts[t] for t in times]
    x,s = observe(x)
    y,u = observe(y)
    if x[-1]==y[-1]:
        return
    delta = [a-b for a,b in zip(s,u)]
    P = [v2(a-b) for a,b in zip(x,y)]
    # Use the whole finite interval of shifts. The proof instead uses
    # boundedly many classes modulo constant differences along a sequence.
    A = list(range(-3,4))
    B = sorted(set(a+d for a in A for d in delta))
    R = -min(A+B)
    assert R>=0
    cost = 1
    for values,counts,shifts in [(x,s,A),(y,u,B)]:
        # Test exact real forms after division by the common multiplier
        # for each row. Cross-multiply against the normalized carry.
        for h in shifts:
            previous = 0
            for i,t in enumerate(times):
                mult = 2**t*3**(R+counts[i]+h)
                current = mult*values[i]
                if i==0:
                    assert current-previous == mult*values[i]
                else:
                    a = t-times[i-1]
                    c = 2**a*values[i]-3**(counts[i-1]-counts[i])*values[i-1]
                    assert (current-previous)*2**a == c*mult
                    assert 0 <= c <= 3**a-2**a
                    stats['real_differences'] += 1
                previous = current
    for i,t in enumerate(times):
        used = set()
        for a in A:
            b = a+delta[i]
            assert b in B and b not in used
            used.add(b)
            X = 2**t * 3**(s[i]+R+a)*x[i]
            Y = 2**t * 3**(u[i]+R+b)*y[i]
            assert v2(X-Y)==t+P[i]
            stats['aligned_tests'] += 1
            cost *= 2**(v2(X-Y)-t)
        if delta[i]:
            stats['unequal_rows'] += 1
            uncorrected = 3**s[i]*x[i]-3**u[i]*y[i]
            if uncorrected and v2(uncorrected)<P[i]:
                stats['naive_losses'] += 1
    assert cost==2**(len(A)*sum(P))
    stats['comparisons'] += 1


def row_scan():
    stats = Counter()
    for lag,space in product((1,2,5,11,19,37),(4,9,16,24)):
        for seed in (27,871,6171,77031,837799):
            seq = [seed]
            while seq[-1]!=1:
                seq.append(step(seq[-1]))
            for i in range(0,len(seq)-lag-3*space,7):
                lifted(seq[i],seq[i+lag],space,4,stats)
    return dict(stats)


if __name__=='__main__':
    print(json.dumps(dict(lifted=row_scan(),cycles=[rotations(n) for n in range(2,16)]),indent=2))
