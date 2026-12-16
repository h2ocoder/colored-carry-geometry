"""Exact local order certificates and six-step rank-flow checks."""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random

def iterate(x, length, q=1):
    s = 0
    for _ in range(length):
        b = x & 1
        s += b
        x = (3*x+q)//2 if b else x//2
    return s, x

def diameter(length, s):
    return (2**(length-s)-1)*(3**s-2**s)

def good(length, s):
    return s <= 1 or length-s <= 2 or diameter(length,s) < 2**length+3**s

def main():
    stats = Counter()
    for l in range(1,17):
        B = 2**l
        groups = defaultdict(list)
        for x in range(B):
            s,y = iterate(x,l)
            groups[s].append((x,y))
            stats['residue_rows'] += 1
        for s, rows in groups.items():
            for (x,y),(u,v) in zip(rows,rows[1:]+[(rows[0][0]+B,rows[0][1]+3**s)]):
                if l <= 5 or good(l,s):
                    assert y <= v, (l,s,x,u,y,v)
                    stats['monotone_comparisons'] += 1
                assert iterate(u+B,l) == (s,v+3**s)
                stats['dyadic_lift_checks'] += 1
    inversions=[]
    for s in range(7):
        maxd = max(0,(diameter(6,s)-64)//3**s)
        for x in range(64):
            t,y = iterate(x,6)
            if t != s:
                continue
            for d in range(1,maxd+1):
                u,z = iterate(x+d,6)
                stats['six_inversion_candidates'] += 1
                if u == s and z < y:
                    inversions.append((s,x,d,y,z))
    assert inversions == [(2,48,1,8,7)], inversions
    for k in range(1000):
        x=48+64*k
        s,y=iterate(x,6)
        t,z=iterate(x+1,6)
        assert (s,t,y,z)==(2,2,8+9*k,7+9*k)
        assert ((x%3!=0 and (x+1)%3!=0) == (x%192==112))
        stats['inversion_lifts']+=1
    rng=Random(20261215)
    for _ in range(2000):
        s=rng.randrange(7)
        lo=rng.randrange(1,10000)
        xs=[x for x in range(lo,lo+512) if x%3 and iterate(x,6)[0]==s]
        # Select a subset with distinct outputs, as a cycle phase must have.
        rng.shuffle(xs)
        ys={}
        for x in xs:
            y=iterate(x,6)[1]
            ys.setdefault(y,x)
        xs=sorted(ys.values())
        out=[iterate(x,6)[1] for x in xs]
        observed=[(i,j) for i,j in combinations(range(len(xs)),2) if out[i]>out[j]]
        predicted=[(i,i+1) for i in range(len(xs)-1) if s==2 and xs[i]%192==112 and xs[i+1]==xs[i]+1]
        assert observed==predicted
        assert len(observed)<=len(xs)//2
        stats['phase_sets']+=1
        stats['phase_state_pairs']+=len(xs)*(len(xs)-1)//2
        stats['phase_inversions']+=len(observed)
    # Actual rational counterexample: q=7, numerator orbit 10,5,11,20.
    assert iterate(10,2,7)==(1,11)
    assert iterate(11,2,7)==(1,10)
    assert iterate(10,4,7)==(2,10)
    stats['rational_counterexamples']=1
    print(dict(stats))
    print('six-step inversion classes:',inversions)
    print('all assertions passed')
if __name__=='__main__':
    main()
