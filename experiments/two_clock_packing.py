#!/usr/bin/env python3
"""Exact joint shortened/odd-clock packing and cycle multiplier bounds."""
from collections import defaultdict, deque
from itertools import product
from math import gcd
import json, sys
sys.setrecursionlimit(20000)

def T(x,q=1):
    return (3*x+q)//2 if x&1 else x//2

def F(x,q=1):
    assert x&1
    y=3*x+q
    return y//(y&-y)

def endpoints(x,k,j,m,q=1):
    """Both paths must stay >=m. F ignores even intermediate states,
    whose values are >= the following odd state."""
    y=z=x
    for _ in range(k):
        y=T(y,q)
        if y<m:return None
    for _ in range(j):
        z=F(z,q)
        if z<m:return None
    return y,z

class Matching:
    def __init__(self):
        self.graph=defaultdict(list)
        self.rights=set()
        self.match={}  # right -> left
        self.lefts=set()
    def aug(self,a,seen):
        for b in self.graph[a]:
            if b in seen:continue
            seen.add(b)
            if b not in self.match or self.aug(self.match[b],seen):
                self.match[b]=a
                return True
        return False
    def add(self,a,b):
        if b in self.graph[a]:return False
        self.graph[a].append(b); self.rights.add(b)
        # Old matching is maximum. One edge changes rank by at most one.
        for u in self.graph:
            if u not in self.lefts and self.aug(u,set()):
                self.lefts=set(self.match.values())
                return True
        return False
    def cover(self):
        # Standard alternating reachability gives a matching-size cover.
        inverse={a:b for b,a in self.match.items()}
        L=set(self.graph)-self.lefts; R=set();todo=deque(L)
        while todo:
            a=todo.popleft()
            for b in self.graph[a]:
                if inverse.get(a)==b:continue
                if b in R:continue
                R.add(b)
                if b in self.match and self.match[b] not in L:
                    L.add(self.match[b]);todo.append(self.match[b])
        coverL=set(self.graph)-L
        assert len(coverL)+len(R)==len(self.match)
        assert all(a in coverL or b in R for a,bs in self.graph.items() for b in bs)
        assert len(self.lefts)==len(self.match)
        assert all(b in self.graph[a] for b,a in self.match.items())
        return sorted(coverL),sorted(R)

def profile(m,H,k,j,forced=(),audit_every=False):
    assert 1<=m<=H and k>=1 and j>=1
    forced=set(forced); LA=set(); RB=set()
    for x in forced:
        assert x>=m and x%2 and x%3
        v=endpoints(x,k,j,m)
        if v is None: return None
        a,b=v
        if a in LA or b in RB:return None
        LA.add(a);RB.add(b)
    graph=Matching(); independent=[]; joint=[]; left=[];right=[]
    known=0;eligible=0;edges=[]
    for x in range(m|1,H+1,2):
        if x%3==0:continue
        v=endpoints(x,k,j,m)
        if v is None:continue
        a,b=v
        if x in forced:
            known+=1
        elif a not in LA and b not in RB:
            eligible+=1;edges.append((x,a,b))
            graph.add(a,b)
        else:continue
        ranks=(len(graph.graph)+known,len(graph.rights)+known,len(graph.match)+known)
        for arr,r in [(left,ranks[0]),(right,ranks[1]),(independent,min(ranks[:2])),(joint,ranks[2])]:
            assert r-len(arr) in (0,1)
            if r>len(arr):arr.append(x)
        if audit_every:graph.cover()
    cover=graph.cover()
    return dict(left=left,right=right,independent=independent,joint=joint,eligible=eligible,forced_inside=known,
                edges=edges,cover=cover,matching=sorted((a,b) for b,a in graph.match.items()))

def extend(v,H,s):
    v=v[:]; x=H+1
    while len(v)<s:
        if x%2 and x%3:v.append(x)
        x+=1
    return v[:s]

def threshold_scan(profile_,H,limit):
    I=extend(profile_['independent'],H,limit); J=extend(profile_['joint'],H,limit)
    a=b=c=d=1; p3=1;found=[]; passes=0
    for s,(x,y) in enumerate(zip(I,J),1):
        assert x<=y
        a*=3*x+1;b*=3*x;c*=3*y+1;d*=3*y
        p3*=3;n=p3.bit_length(); p2=1<<n
        separate=(a*p3>=b*p2); joint=(c*p3>=d*p2)
        assert not joint or separate
        if separate and not joint:found.append((n,s,x,y))
        if joint:passes+=1
    return found,passes

def brute(edges):
    if not edges:return 0
    a,b=edges[0]
    return max(brute(edges[1:]),1+brute([(c,d) for c,d in edges[1:] if c!=a and d!=b]))

def validate_matching():
    checks=0
    for bits in product((0,1),repeat=9):
        G=Matching();edges=[]
        for i,v in enumerate(bits):
            if not v:continue
            a,b=divmod(i,3)
            G.add(a,b);edges.append((a,b))
            assert len(G.match)==brute(edges)
            G.cover();checks+=1
    return checks

def validate_cycles():
    from inverse_compatibility import affine,orbit
    cases=0; clocks=0; endpoints_checked=0;seen=set()
    for n in range(2,11):
        for w in product((0,1),repeat=n):
            s=sum(w)
            if not s or 3**s>=2**n:continue
            w,m,q,primitive=orbit(w)
            if not primitive or w in seen:continue
            seen.add(w)
            x=m; odd=[]
            for a in w:
                if a:odd.append(x)
                x=T(x,q)
            assert x==m and gcd(m,q)==1 and len(odd)==s
            for k,j in [(1,1),(5,1),(7,2),(9,2),(12,3),(16,5)]:
                pairs=[endpoints(x,k,j,m,q) for x in odd]
                assert all(p is not None for p in pairs)
                assert len({a for a,b in pairs})==len({b for a,b in pairs})==s
                # In the graph made of these states, every edge is a matching.
                G=Matching()
                for a,b in pairs: G.add(a,b)
                assert len(G.match)==s
                G.cover();clocks+=1;endpoints_checked+=s
            cases+=1
    return dict(primitive_rational_cycles=cases,clock_pairs=clocks,odd_state_checks=endpoints_checked)

def monotone_checks():
    checks=0
    for m,H in [(5,120),(31,250),(101,500)]:
        grid={(k,j): profile(m,H,k,j)['joint'] for k in range(1,9) for j in range(1,5)}
        for (k,j),v in grid.items():
            for nxt in [(k+1,j),(k,j+1)]:
                if nxt not in grid:continue
                w=grid[nxt]
                assert len(w)<=len(v)
                # Ordered jump labels increasing means pointwise smaller rank.
                assert all(a<=b for a,b in zip(v,w))
                checks+=1
    return checks

def shadow_checks():
    used=set(); count=0
    for t in range(10000):
        x=32*t+7
        if x%3==0:continue
        y=3*x+2
        z=4*x+1 if x%3==1 else 16*x+5
        u,v=x,y
        for _ in range(5):u,v=T(u),T(v)
        assert u==v and F(x)==F(z)
        assert y%2 and z%2 and y%3 and z%3
        assert y%32==23 and z%32 in (29,21)
        assert y not in used and z not in used and y!=z
        used.update((y,z)); count+=1
    return count

def main():
    brute_checks=validate_matching();cycles=validate_cycles()
    examples=[];total_strict=0;configs=0;total_prefixes=0;total_tests=0;pass_count=0;larger=[]
    for m in [5,7,11,17,29,41,59,101,201,301,501,1001,2001]:
        H=max(m+2000,4*m)
        for k,j in [(5,1),(7,2),(9,2),(12,3)]:
            p=profile(m,H,k,j)
            f,passes=threshold_scan(p,H,1000)
            configs+=1;total_tests+=1000;total_prefixes+=p['eligible'];total_strict+=len(f);pass_count+=passes
            if f:examples.append(dict(m=m,H=H,k=k,j=j,independent=len(p['independent']),joint=len(p['joint']),strict=len(f),first=f[0]))
            if m==1001 and k==12:larger=f
    p=profile(7,101,5,1,audit_every=True)
    small={key:p[key] for key in ['eligible','cover','matching','edges']}
    small.update(ranks=[len(p[x]) for x in ['left','right','joint']])
    assert small['ranks']==[25,25,24]
    # Force an actual forward arc from seed 31; this only illustrates
    # conditional packing, not existence of a cycle containing the seed.
    x=31;forced=[]
    for _ in range(10):
        if x%2:forced.append(x)
        x=T(x)
    a=profile(31,500,7,2)
    b=profile(31,500,7,2,forced,audit_every=True)
    assert b and len(b['joint'])<=len(a['joint'])
    mandatory=dict(m=31,H=500,forced=forced,unforced_rank=len(a['joint']),forced_rank=len(b['joint']))
    # A near-resonant test cell not excluded by this fixed profile.
    p=profile(1001,4004,12,3); s=971;n=1539
    R=extend(p['joint'],4004,s)
    A=B=1
    for x in R:A*=3*x+1;B*=3*x
    assert A*3**s>=B*2**n
    print(json.dumps(dict(brute_checks=brute_checks,cycles=cycles,shadow_anchor_checks=shadow_checks(),monotonicity_checks=monotone_checks(),configurations=configs,eligible_prefix_insertions=total_prefixes,
          clock_tests=total_tests,strict_improvements=total_strict,joint_passes=pass_count,examples=examples,
          larger_strict=larger,small=small,mandatory=mandatory,near_resonant_survivor=dict(n=n,s=s,m_floor=1001,H=4004,k=12,j=3)),indent=2))

if __name__=='__main__': main()
