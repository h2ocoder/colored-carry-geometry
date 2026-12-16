"""Exact sparse equal-clock pair automaton, alternating-reset bounds, and sharp barrier."""
from functools import lru_cache
from fractions import Fraction
from math import ceil
from collections import Counter
import json

STATS=Counter()
R=((6,4,4),(7,5,6),(8,6,9))
PRESERVE=((2,1),(4,2),(5,2),(6,3),(6,2))

def step(x):
    return (3*x+1)//2 if x%2 else x//2

def orbit(x,n):
    e=0
    for _ in range(n):
        e+=1-x%2
        x=step(x)
    return e,x

def children(D,a,b):
    for u in (0,1):  # 1 denotes even branch
        v=u^(D%2)
        if a+u>2 or b+v>2: continue
        N=3*D+v*3**(b+1)-u*3**(a+1)
        assert N%2==0
        yield u,v,N//2,a+u,b+v

@lru_cache(None)
def terminals(D,a,b):
    if D==0: return frozenset()
    out=set()
    if a==b:
        assert D%3**a==0 and D>0
        out.add((0,a,D//3**a))
    for _,_,E,c,d in children(D,a,b):
        out.update((t+1,e,g) for t,e,g in terminals(E,c,d))
    return frozenset(out)

@lru_cache(None)
def bounds(D,a,b):
    if D==0:return -1,0
    best_t,best_g=(-1,0) if a!=b else (0,D//3**a)
    if a==b: assert D%3**a==0 and D>0
    for _,_,E,c,d in children(D,a,b):
        t,g=bounds(E,c,d)
        if t>=0:
            best_t=max(best_t,t+1);best_g=max(best_g,g)
    return best_t,best_g

def lift_replay(D0):
    """Reconstruct every abstract path through its exact dyadic lift."""
    found=set()
    def rec(t,r,x,y,D,a,b):
        if D==0:
            STATS['zero_determinant_prunes']+=1
            return
        assert D==3**b*(y+1)-3**a*(x+1)
        STATS['symbolic_nodes']+=1
        if a==b:
            found.add((t,a,y-x))
            seed=next(r+2**t*j for j in (1,2,3) if (r+2**t*j)%3 and (r+2**t*j+D0)%3)
            ex,X=orbit(seed,t);ey,Y=orbit(seed+D0,t)
            assert ex==ey==a and Y-X==y-x>0
            STATS['terminal_lift_replays']+=1
            STATS['replayed_steps']+=2*t
        for u,v,E,c,d in children(D,a,b):
            j=(1-u-x)%2
            xx=x+3**(t-a)*j;yy=y+3**(t-b)*j
            assert 1-xx%2==u and 1-yy%2==v
            rec(t+1,r+2**t*j,step(xx),step(yy),E,c,d)
    rec(0,0,0,D0,D0,0,0)
    assert found==terminals(D0,0,0)

def main():
    # Exhaustive independent dyadic scans through length 12 for gaps 1..16.
    for l in range(13):
        B=2**l
        tab=[orbit(x,l) for x in range(B+16)]
        for d in range(1,17):
            observed=set()
            for x in range(B):
                e,y=tab[x];f,z=tab[x+d]
                STATS['dyadic_pair_rows']+=1
                if e==f<=2 and y!=z:
                    observed.add((l,e,z-y))
            predicted={p for p in terminals(d,0,0) if p[0]==l}
            assert observed==predicted,(l,d,observed,predicted)
            STATS['exact_set_comparisons']+=1
    # Full abstract paths, actual positive three-unit lifts and direct replay.
    for d in range(1,513):lift_replay(d)
    # All d up to 10000: exact finite automaton, and conservative integer log bound.
    max_case=(0,0); max_gap_ratio=Fraction(0); max_gap_case=None
    for d in range(1,10001):
        t,g=bounds(d,0,0)
        assert t<16*((d+9).bit_length()+1)
        if d<=512:
            assert (t,g)==(max(x[0] for x in terminals(d,0,0)),max(x[2] for x in terminals(d,0,0)))
        max_case=max(max_case,(t,d))
        if Fraction(g,d)>max_gap_ratio:max_gap_ratio=Fraction(g,d);max_gap_case=(d,g)
        STATS['bounded_gap_automata']+=1
    # Exact local max of all nonexpanding allowed clocks. For s<=1,
    # H/(B-A)<=1 whenever positive s and contracting. For sparse e<=2,
    # contracting implies s<=3, l<=5 (or all-even).
    nonexp=[]
    for l in range(1,7):
        for s in range(l+1):
            A=3**s;B=2**l;H=(2**(l-s)-1)*(A-2**s)
            if A<B:nonexp.append(Fraction(H,B-A))
    assert max(nonexp)==Fraction(57,5)<12
    K=max(Fraction((2**(l-s)-1)*(3**s-2**s),2**l-3**s) for l,s in PRESERVE)
    assert K==Fraction(133,37)
    small=[]
    for d in range(1,13):
        t,g=bounds(d,0,0)
        ex=[(n,e,h) for n,e,h in terminals(d,0,0) if n and 3**(n-e)>2**n and (n,n-e) not in [(6,4),(7,5),(8,6)]]
        small.append(dict(gap=d,max_length=t,max_gap=g,max_nonreset_expansion=max((x[2] for x in ex),default=0)))
    assert max(x['max_gap'] for x in small)==229
    # Two consecutive expansive phases, allowing any number of nonexpanding
    # phases between them (which cannot increase a sorted gap beyond max(g,12)).
    expansion_caps={}
    for cap in (6,8):
        m=12; vals=[]
        for _ in range(2):
            m=max(12,m,max((g for d in range(1,m+1)
                for n,e,g in terminals(d,0,0) if 0<n<=cap
                and 3**(n-e)>2**n and (n,n-e) not in [(6,4),(7,5),(8,6)]),default=0))
            vals.append(m)
        expansion_caps[cap]=vals
    assert expansion_caps=={6:[45,243],8:[90,750]}
    # Required gap at creation before the mandatory 6-step inversion and
    # subsequent adjacent-preserving contraction. Exact clock inequalities.
    cells=[]
    for l,s,d in R:
        b=3**(s+1)-d
        for L,S,g in R:
            c=3*2**L-1
            C=ceil(K+Fraction(64,9)*(c-K))
            # exact finite arithmetic search for the first feasible total length
            for t in range(1,100):
                good=[]
                for o in range(t+1):
                    A=3**o;B=2**t;e=t-o;H=(2**e-1)*(A-2**o)
                    STATS['switch_clock_checks']+=1
                    if B*C<=A*d+H and A*b<=B+H:good.append((o,e))
                if good:break
            assert good and C>229
            o_min=next(o for o in range(100) if (3**o-2**o)*(b+d)>2**o*(b*C-d))
            e_min=b.bit_length()  # 2**e > b
            assert (o_min,e_min)==(18+2*(L-6),8+2*(l-6))
            assert t==o_min+e_min
            cells.append(dict(from_reset=l,to_reset=L,b=b,c=c,creation_gap=C,min_odd=o_min,min_even=e_min,min_prefix=t,first_feasible_counts=good,min_interval=t+6))
    assert [v['min_prefix'] for v in cells]==[26,28,30,28,30,32,30,32,34]
    # Minimum template of 76 steps is already expansive (two 6-step resets).
    assert 3**48>2**76
    # Three-even sharp barrier: arbitrarily long matched clocks on adjacent
    # three-unit starts with final signed gap -4. The seed varies with k.
    for k in list(range(257))+[512,1024,2048,4096]:
        u=(-3*pow(pow(3,k,128),-1,128))%128
        while u%3:u+=128
        x=2**(k+1)*u-2
        assert x%3==1 and x>0 and (3**k*u+3)%128==0
        a,y=orbit(x,k+8);b,z=orbit(x+1,k+8)
        assert a==b==3 and y-z==4
        STATS['three_even_witnesses']+=1
        STATS['three_even_replayed_steps']+=2*(k+8)
    return dict(stats=dict(STATS),small_gaps=small,expansion_caps=expansion_caps,switch_cells=cells,largest_length_case_through_10000=max_case,largest_gap_ratio_case_through_10000=max_gap_case,all_assertions_passed=True)

if __name__=='__main__':print(json.dumps(main(),indent=2))
