"""Exact finite tests of the paired-window estimate for the shortened map."""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb
import json

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


def word(x, t, q=1):
    bits = 0
    for i in range(t):
        if x % 2:
            bits |= 1 << i
            x = (3*x+q)//2
        else:
            x //= 2
    return x, bits


def audited_constants():
    # p = log_3(2), lambda = log_2(p/(1-p)), alpha = binary entropy.
    assert 3**63 < 2**100 and 3**631 > 2**1000
    assert 63**4 > 2**3*37**4 and 631**5 < 2**4*369**5
    assert 1000**1000 > 2**940*631**631*369**369
    # (2 sqrt(p(1-p)))^20 < 1/2.  (3/4) H_2(4/75) < 23/100.
    assert 2*(4*63*37)**10 < 10000**10
    assert 75**75 < 2**23*4**4*71**71
    # All costs here use units of 10^-9 bits per J.
    tau, d, eta = 250000, 25, 11
    assert 45*d > 100*eta and 94*d > 100*eta
    assert 2*tau*tau > (3*d+eta)*10**9
    assert 7*tau+4*d+2*eta < 2000000
    assert 230000000+tau+eta < 940000000//4
    return dict(tau_ppb=tau, height_slack_ppb=d, raw_saving_ppb=eta, visit_saving_ppb=10)


def paired_mass():
    # Every lift at every tested offset is used. Equal weights are 2u or
    # 2v, the two unequal pairs have weight u+v.
    u, v = 37, 63
    tested = lifts = 0
    examples = {}
    for k in range(10):
        n = 2**k
        bits = [word(x, k)[1] for x in range(n)]
        assert len(set(bits)) == n
        for r, s in ((1,1), (1,3), (3,9), (-5,7)):
            for offset in range(n):
                mass = 0
                hist = Counter()
                for i in range(n):
                    w, z = bits[(i*r)%n], bits[(offset+i*s)%n]
                    m, common = (w^z).bit_count(), (w&z).bit_count()
                    mass += (u+v)**m*(2*v)**common*(2*u)**(k-m-common)
                    hist[m] += 1
                assert mass == (2*(u+v))**k
                tested += 1
                lifts += n
                if k == 9 and r == s == 1 and offset in (0, 1, 3, n//2):
                    examples[offset] = dict(sorted(hist.items()))
    return dict(translations=tested, lifts=lifts, mismatch_histograms_at_9=examples)


def floor_sum(n, m, a, b):
    """Sum floor((a*i+b)/m), 0 <= i < n, by Euclidean reciprocity."""
    ans = 0
    while True:
        x, a = divmod(a, m)
        y, b = divmod(b, m)
        ans += x*n*(n-1)//2 + y*n
        if a*n+b < m:
            return ans
        n, b = divmod(a*n+b, m)
        m, a = a, m


def near_count(n, m, a, bound):
    # Count d=1,...,n such that a*d modulo m has distance < bound from 0.
    assert 2*bound <= m
    return floor_sum(n,m,a,a+bound-1)-floor_sum(n,m,a,a-bound)


def separation_scan():
    for m in range(2,45):
        for a in range(1,m+3):
            for bound in (1, m//2):
                n = 2*m+5
                assert near_count(n,m,a,bound) == sum(
                    min(a*i%m, -a*i%m)<bound for i in range(1,n+1))
    cases, failures, by_scale = 0, [], Counter()
    for J in range(4,1025):
        a, b = J//4, J-J//4
        # Broaden both odd-count intervals by using .630..631 around p,
        # rounding outwards, and allow the entire height 2^(J+1).
        def counts(t):
            return range((2520*t-J)//4000, (2524*t+J+3999)//4000+1)
        for l in counts(b):
            D = (2**(J+1)-1)//3**l
            for s in counts(a):
                cases += 1
                n = near_count(D,2**J,3**(l+s),3**a)
                if J<=60:
                    assert n == sum(min(3**(l+s)*i%2**J, -3**(l+s)*i%2**J)<3**a
                                    for i in range(1,D+1))
                if n:
                    failures.append([J,l,s,n])
                    by_scale[J] += 1
    return dict(first_J=4,last_J=1024,cases=cases,near_cases=len(failures),
                largest_J_with_near_case=max(by_scale,default=None),
                near_by_J=dict(by_scale),last_examples=failures[-5:])


def full_separation(last=1024):
    # For Q=1, starts in the entire signed box. A shared w makes D the
    # difference of two states after a steps divided by 2^b. Hence
    # 0<|D|<=2*3^a for J>=4. Test every possible exponent l+s.
    possible, fallbacks, tests = {}, {}, 0
    for J in range(2,last+1):
        a = J//4
        M = 2**J
        C = 3**a-2**a
        D = 2*3**a
        assert 2*C < M and D<M
        survivors = []
        A = 1
        for e in range(J+1):
            tests += 1
            # Positive D by exchange. K=0 is inadmissible.
            if A*D+C >= M:
                n = near_count(D,M,A,C+1)-min(D,C//A)
                assert n>=0
                if n:
                    survivors.append(e)
            A *= 3
        if survivors:
            possible[J] = survivors
            # Do not present a passed numerical filter as an actual pair.
            # Resolve every remaining scale by direct orbit enumeration.
            assert J<=20, ('unresolved scale',J)
            seen = {}
            for x in range(-M,M+1):
                y,p = word(x,J)
                z,u = word(y,J)
                key = (p>>a,(u%(2**a)).bit_count(),u>>a)
                assert seen.setdefault(key,z)==z, ('collision',J,x,key)
            fallbacks[J] = 2*M+1
    # A small counterexample for a different fixed denominator.
    examples = []
    for x in (1678,2761):
        y,p = word(x,12,7)
        z,u = word(y,12,7)
        assert (p>>3,(u%8).bit_count(),u>>3)==(37,2,333)
        examples.append([x,y,z])
    assert examples==[[1678,34,32],[2761,493,275]]
    return dict(first_J=2,last_J=last,tests=tests,possible_exponents=possible,
                starts_checked_at_surviving_scales=fallbacks,denominator_7_failure=examples)


def traces(J,denom=1,signed=False):
    """Exhaust all positive starts in the box, keeping one witness per z.
    Use a broad height band, with no restriction on the internal odd counts.
    """
    H, a, b = 2**J, J//4, J-J//4
    reps = {}
    for x in range(-H if signed else 1,H+1):
        y, p = word(x,J,denom)
        if not H//4 <= abs(y) <= 4*H:
            continue
        z, u = word(y,J,denom)
        if abs(z) < H//4 or z in reps:
            continue
        w, v, r = p>>a, u%(2**a), u>>a
        reps[z] = (x,y,z,w,v,r)
    groups = defaultdict(list)
    missed = {}
    examples = {}
    for row in reps.values():
        x,y,z,w,v,r = row
        s = v.bit_count()
        groups[w,s].append(row)
        for name,key in (('no_incoming_word',(s,r)),('no_middle_count',(w,r))):
            if (name,key) in missed and name not in examples:
                examples[name] = [missed[name,key],row]
            missed[name,key] = row
    pairs = Counter()
    repeats = 0
    for (w,s),rows in groups.items():
        q = 3**w.bit_count()
        assert all(y%q == rows[0][1]%q for _,y,*_ in rows)
        for first,second in combinations(rows,2):
            _,y,_,_,v,r = first
            _,Y,_,_,V,R = second
            t, tv = word(y,a,denom)
            T, tV = word(Y,a,denom)
            assert tv==v and tV==V and T != t
            assert ((T-t)%2**b==0)==(r==R)
            assert (Y-y)%q==0
            c, C = 2**a*t-3**s*y, 2**a*T-3**s*Y
            assert 0<=c<=denom*(3**a-2**a) and 0<=C<=denom*(3**a-2**a)
            assert c%denom==C%denom==0
            assert 3**s*(Y-y)-2**a*(T-t) == c-C
            pairs[(r^R).bit_count()] += 1
            if r==R:
                repeats += 1
                assert abs(3**s*q*((Y-y)//q)-2**J*((T-t)//2**b)) < denom*3**a
                examples.setdefault('same_suffix',[first,second])
    return dict(J=J,denominator=denom,starts=2*H+1 if signed else H,distinct_endpoints=len(reps),groups=len(groups),
                pairs=sum(pairs.values()),suffix_collisions=repeats,
                suffix_mismatches=dict(sorted(pairs.items())),examples=examples)


def single_window(J):
    # All parity words through J-1 occur once among the upper-half starts.
    n, H = J-1, 2**J
    s = next(i for i in range(n+1) if 3**i >= 2**n)
    ends = Counter()
    for x in range(H//2+1,H+1):
        y,w = word(x,n)
        if w.bit_count()!=s:
            continue
        if any(3**(w%(2**i)).bit_count()<2**i for i in range(1,n+1)):
            continue
        assert 0 <= 3*(2**n*y-3**s*x) <= n*3**s
        z,_ = word(y,1)
        assert H//4 <= z <= 5*H
        ends[z] += 1
    assert n*sum(ends.values()) >= comb(n,s)
    assert max(ends.values()) <= 2*(1+n//3)
    return dict(J=J,words=sum(ends.values()),endpoints=len(ends),max_fiber=max(ends.values()))


if __name__ == '__main__':
    print(json.dumps(dict(constants=audited_constants(), paired_mass=paired_mass(),
                          separation=separation_scan(),
                          unconditional_scan=full_separation(),
                          traces=[traces(J) for J in range(6,21,2)],
                          signed=[traces(14,q,True) for q in (1,3,5,7,15,25,81)],
                          single_window=[single_window(J) for J in range(6,21,2)]),indent=2))
