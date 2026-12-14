"""Exact finite tests for mismatches and the two dyadic cut gains.

No orbit is treated as random. The matrices use actual histories with a
common sequence of block types, but varying lengths and odd counts.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import gcd
import json

if not __debug__:
    raise RuntimeError("Enable assertions.")


def step(x, Q=1):
    return (3*x+Q)//2 if x&1 else x//2


def v2(x):
    assert x
    return (x & -x).bit_length()-1


def v3(x):
    assert x
    s = 0
    while x % 3 == 0:
        s += 1
        x //= 3
    return s


def rough(x):
    return abs(x)//(2**v2(x)*3**v3(x))


def compare(J, cap=8):
    # Stop before the first merged endpoint. Also check every length by
    # jumping from mismatch to mismatch using its exact valuation.
    H = 1 << J
    paths = []
    for x in range(H+1):
        seq = [x]
        for _ in range(128):
            seq.append(step(seq[-1]))
        paths.append(seq)
    records = [[-1,0,0] for _ in range(cap+1)]
    compared = 0
    for y in range(H//2+1,H+1):
        for x in range(1,y):
            compared += 1
            a,b = paths[x],paths[y]
            costs = []
            count = 0
            for t in range(129):
                if a[t]==b[t] or count>cap:
                    break
                if t==128:
                    raise RuntimeError("Unfinished comparison")
                if count==len(costs):
                    costs.append(t)
                costs[count] = t
                count += (a[t]^b[t]) & 1
            u = 0
            jumps = []
            while len(jumps)<=cap and a[u]!=b[u]:
                j = u+v2(a[u]-b[u])
                assert (a[j]^b[j]) & 1
                jumps.append(j)
                u = j+1
            assert costs==jumps
            for m,t in enumerate(costs):
                if t>records[m][0]:
                    records[m] = [t,x,y]
    assert records[0][0]==J-1
    return dict(J=J,pairs=compared,records=records)


def primitive(v):
    g = gcd(*v)
    return tuple(x//g for x in v) if g else v


def greedy(rows):
    # Exact row echelon reduction, preserving the supplied priority.
    pivots = {}
    ids = []
    for i,row in enumerate(rows):
        v = tuple(row)
        for j,p in pivots.items():
            if v[j]:
                v = primitive(tuple(p[j]*a-v[j]*b for a,b in zip(v,p)))
        if any(v):
            j = next(j for j,a in enumerate(v) if a)
            pivots[j] = primitive(v)
            ids.append(i)
    return ids


def path(x,y,Q,N):
    # C = common word, L/R = the left/right input alone is odd.
    blocks = []
    t = S = 0
    while t<N:
        a,b,c,k,l = x,y,0,0,0
        if (x-y)%2 == 0:
            kind = 'C'
            while t+l<N and (x-y)%2==0:
                if x&1:
                    k += 1
                    c = 3*c + 2**l
                x,y = step(x,Q),step(y,Q)
                l += 1
            assert 2**l*x == 3**k*a+Q*c and 2**l*y == 3**k*b+Q*c
            assert 2**k*(c+2**l) <= 2**l*3**k
            assert (x-y) % 3**k == 0
            if k>v3(Q):
                assert v3(x)==v3(y)==v3(Q)
        else:
            kind = 'L' if x&1 else 'R'
            c = l = 1
            x,y = step(x,Q),step(y,Q)
        if x==y:
            return None
        blocks.append((kind,t,S,l,k,c,a,b,x,y))
        t += l
        S += k
    # Row labels are symbolic block numbers rather than their varying times.
    X,Y = 3**S*blocks[0][6], 3**S*blocks[0][7]
    sources = [X,Y]
    boundary = []
    times = [0,0]
    for kind,t,r,l,k,c,a,b,x,y in blocks:
        z = Q*2**t*3**(S-r-k)*c
        sources.append(z)
        times.append(t)
        X = (3 if kind=='L' else 1)*X + (0 if kind=='R' else z)
        Y = (3 if kind=='R' else 1)*Y + (0 if kind=='L' else z)
        mul = 2**(t+l)*3**(S-r-k)
        assert X==mul*x and Y==mul*y
        boundary += [X,Y]
    return ''.join(row[0] for row in blocks), sources, boundary, times+[N], blocks


def cuts(rows,Q):
    shape = rows[0][0]
    r = len(shape)
    early = list(zip(*(row[1] for row in rows)))
    late = list(zip(*(row[2] for row in rows)))
    chosen = greedy(early)
    # At each cut prefer every candidate with the highest guaranteed order.
    labels = [(0,u) for u in early[:2]]
    for j in range(r):
        labels += [(j,early[j+2]),(j+1,late[2*j]),(j+1,late[2*j+1])]
    labels.sort(key=lambda pair:-pair[0])
    selected = greedy([v for _,v in labels])
    assert len(selected)==len(chosen)
    gains = []
    dependent = 0
    for j in range(r):
        old = sum(c>=3+j for c in chosen)
        new = sum(labels[c][0]>=j+1 for c in selected)
        both = len(greedy(late[2*j:2*j+2]))
        assert new-old>=both>=1
        gains.append(both)
        if both==1 and shape[j]=='C':
            dependent += 1
            _,_,_,_,_,_,_,_,x,y = rows[0][4][j]
            a,b = y//gcd(x,y), -x//gcd(x,y)
            for row in rows:
                k = row[4][j][4]
                assert a*row[4][j][8]+b*row[4][j][9]==0
                assert (a+b)*Q % (3**k)==0
    zero_products = 0
    for index,(_,sources,_,times,blocks) in enumerate(rows):
        old = sum(times[i] for i in chosen)
        new = sum(times[2+labels[c][0]] for c in selected)
        gain = sum(both*block[3] for both,block in zip(gains,blocks))
        assert new-old>=gain
        assert all(v2(labels[c][1][index]) >= times[2+labels[c][0]] for c in selected)
        # Product of local forms in the actual restricted space.
        # A form can vanish on a single sample without vanishing on the
        # whole span. In that case the local product is exactly zero.
        if any(sources[i]==0 for i in chosen):
            zero_products += 1
            continue
        real, three, two, cost = 1,0,0,1
        for i in chosen:
            real *= abs(sources[i])
            three += v3(sources[i])
            cost *= rough(sources[i]) * 2**(v2(sources[i])-times[i])
        for c in selected:
            two += v2(labels[c][1][index])
        assert real*2**gain <= cost*3**three*2**two
    return int(len(chosen)<len(early)), dependent, gains.count(2), zero_products


def rank_audit():
    stats = Counter()
    for Q,N in [(1,9),(3,9),(7,10),(9,11)]:
        groups = defaultdict(list)
        for x,y in combinations(range(1,161),2):
            row = path(x,y,Q,N)
            if row is not None:
                groups[row[0]].append(row)
        for group in groups.values():
            if len(group)<2:
                continue
            reduced,dep,full,zero = cuts(group,Q)
            stats.update(groups=1,histories=len(group),proper_spaces=reduced,
                         dependent_common_cuts=dep,independent_cuts=full,zero_products=zero)
    # Force exact proportionality at the output of a long all-even block.
    for N in (8,32,64):
        rows = [path(a*2**N,3*a*2**N,1,N) for a in range(1,9)]
        assert cuts(rows,1) == (1,1,0,0)
    # An all-even prefix followed by one shared odd step. The endpoint
    # line is fixed even though C=2^k grows without bound.
    one = [path(2**k,3*2**k,1,k+1) for k in (5,20,40,80,160)]
    assert all(row[4][-1][8:]==(2,5) for row in one)
    assert cuts(one,1)[1]==1
    return dict(stats, proportional_zero_families=3, one_odd_endpoints=[2,5])


def tagged(k):
    # Construct a binary word, NOT an integer orbit. All lengths are exact.
    L = 16*k
    B = 1<<k
    parts = []
    s = 0
    p3 = 1
    for j in range(B):
        old = s
        while p3*3 <= 1<<((j+1)*L):
            s += 1
            p3 *= 3
        w = s-old
        d,e = L-w-5-(k+1), w-2-(k+1)
        assert d>0 and e>d
        parts.append('000001'+''.join('10' if c=='1' else '01' for c in format(j,f'0{k}b')))
        parts.append('1'+'10'*d+'1'*(e-d))
        assert len(parts[-1])+len(parts[-2])+2==L
        assert e-d >= L//5
    def copy(bit):
        return ''.join(parts[j]+bit+parts[j+1] for j in range(0,len(parts),2))
    left,right = copy('01'),copy('10')
    word = left+right
    assert len(word)==2*B*L and sum(a!=b for a,b in zip(left,right))==2*B
    assert len({word[i:i+2*L] for i in range(len(word)-2*L+1)})==len(word)-2*L+1
    assert len(word)<2**L
    return dict(k=k,L=L,length=len(word),lag=B*L,flips=2*B,
                distinct_factors=len(word)-2*L+1)


if __name__=='__main__':
    print(json.dumps(dict(record_fields=['length','x','y'],
                         by_exact_mismatches=[compare(J) for J in range(3,11)],
                         rank=rank_audit(),symbolic=[tagged(k) for k in range(4,10)],
                         merge=[step(3),step(10)]),indent=2))
