"""Independent support check for nine predecessor times (pure Python)."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product


def geometry():
    b0, b1 = Q('0.36907024642'), Q('0.36907024644')
    z0, z1, W = Q('0.00002'), Q('0.000031'), Q('0.3752')
    motion = []
    for d in range(1,28):
        n = int(d*b0)+1
        lo, hi = z0+n-d*b1, z1+n-d*b0
        assert 0 < lo < hi < 1
        if lo>W: continue
        assert hi<W
        if hi<2-5*b1:
            assert lo>W-b0
            cap=32
        elif hi<1-2*b1:
            assert lo>2-5*b0
            cap=40
        else:
            assert lo>1-2*b0
            cap=48
        motion.append((d,n,cap))
    assert [d for d,_,_ in motion] == [2,5,8,10,13,16,18,21,24,27]
    assert [c for _,_,c in motion] == [48,40,32,48,40,32,48,40,32,32]
    return [(b-a, b-a-(nb-na), cap)
            for (a,na,_),(b,nb,cap) in zip(motion,motion[1:])]


def table():
    # Digit j counts ones after complementing negative summands, with
    # the four unmarked summands still free.  Signed discrepancy is the
    # total eight-digit count minus four, up to a global sign.
    steps=geometry()
    print('gaps, multiplier exponents and caps',steps,flush=True)
    @lru_cache(None)
    def accepted(j,domain):
        if not domain: return bytes(5**(9-j))
        if j==9: return b'\x01'
        d,c,cap=steps[j]
        def prev(count):
            out=set()
            for x in domain:
                for discrepancy in range(count-4,count+1):
                    y,rem=divmod((x-discrepancy)*2**d,3**c)
                    if rem==0 and abs(y)<=cap:
                        out.add(y)
            return accepted(j+1,tuple(sorted(out)))
        return b''.join(prev(cnt) for cnt in range(5))
    valid=accepted(0,tuple(d for d in range(-48,49) if d%8==4))
    assert len(valid)==5**9
    return valid


def check():
    valid=table()
    states=set(range(-44,45,8))
    counts=(2,1,2,1,2)
    survivors=[]
    for v,(gap,c,cap) in zip(counts,geometry()):
        states={y for x in states for r in range(v-4,v+1)
                for y,rem in [divmod((x-r)*2**gap,3**c)] if rem==0 and abs(y)<=cap}
        survivors.append(sorted(states))
    assert survivors==[[-40,-32,-24,-16,16,24,32,40],[16,24],[20,24,32],[24],[]]
    print('example',counts,'survivors',survivors)
    print('number accepted',sum(valid),flush=True)
    code=[sum(x*5**(8-j) for j,x in enumerate(row))
          for row in product((0,1),repeat=9)]
    F=code[-1]
    # All signs allowed for the three selected colors. Passing to
    # complement classes leaves 256 candidates. Complementing t and
    # the other three inputs simultaneously is harmless.
    assert valid==valid[::-1]
    classes=code[:256]
    best=0
    example=None
    biggest_graph=largest_degree=0
    for t in classes:
        def triples(a,b,c):
            return (valid[t+a+b+c] and valid[t+a+b+F-c]
                    and valid[t+a+F-b+c] and valid[t+a+F-b+F-c]
                    and valid[t+F-a+b+c] and valid[t+F-a+b+F-c]
                    and valid[t+F-a+F-b+c] and valid[t+F-a+F-b+F-c])
        possibles=[u for u in classes if triples(u,u,u)]
        adj={u:set() for u in possibles}
        for a,b in combinations(possibles,2):
            if triples(a,a,b) and triples(a,b,b):
                adj[a].add(b)
                adj[b].add(a)
        biggest_graph=max(biggest_graph,len(possibles))
        largest_degree=max(largest_degree,1+max(map(len,adj.values()),default=0))
        def test(s,remaining):
            nonlocal best,example
            if len(s)>best:
                best=len(s)
                example=(code.index(t),[code.index(x) for x in s])
            while len(remaining)+len(s)>best:
                a=remaining.pop()
                nxt=[b for b in remaining if b in adj[a]
                     and all(triples(a,b,c) for c in s)]
                test(s+[a],nxt)
        test([],sorted(possibles,key=lambda v:len(adj[v])))
    print('max candidate count, closed degree, clique',biggest_graph,largest_degree,best)
    print('attained by',example)
    assert best==6 and sum(valid)==1038429


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    check()
