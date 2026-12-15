"""Check the signed minors of four marked paths for One-branch.md."""
from itertools import product,combinations
from collections import Counter,defaultdict
from resonant_flow import coeff,starts,orbit


def det(t):
    (a,b,c),(d,e,f),(g,h,i)=t
    return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)


def run():
    stats=Counter()
    for n in range(4,11):
        for w in product((0,1),repeat=n):
            for m in (5,7,11,13,17,19,25,35):
                for r in starts(w,m):
                    x=orbit(w,r,m)
                    occ=defaultdict(dict)
                    for i,(u,a) in enumerate(zip(x,w)):
                        occ[u][a]=i
                    branches=[u for u in occ if len(occ[u])==2]
                    if len(branches)==1:
                        u=branches[0]
                        entry={(a,r,y) for a,r,y in zip(w,x,x[1:])}
                        counts=Counter(y for a,r,y in entry)
                        t,=[y for y in counts if counts[y]==2]
                        linked=sum(1 for a,r,y in entry if r==u and y==t)
                        stats['links_'+str(linked)]+=1
                        assert (linked==2)==((2*u+1)%m==0)
                    for u,v in combinations(branches,2):
                        j=sorted(list(occ[u].values())+list(occ[v].values()))
                        M=[]
                        L=[]
                        for a,b in zip(j,j[1:]+[j[0]+n]):
                            w0=(w+w)[a:b]
                            row=[0,0,coeff(w0)[1]]
                            row[int(x[a]==v)]+=3**sum(w0)
                            row[int(x[b%n]==v)]-=2**len(w0)
                            assert (row[0]*u+row[1]*v+row[2])%m==0
                            M.append(row)
                            L.append(x[a]==x[b%n])
                        assert sum(L) in (0,2)
                        d=[(-1)**i*det(M[:i]+M[i+1:]) for i in range(4)]
                        assert all(t%2 and t%m==0 for t in d)
                        assert all(sum(t*r[i] for t,r in zip(d,M))==0 for i in range(3))
                        stats['loops' if any(L) else 'parallel']+=1
    assert all(stats[k]>0 for k in ['parallel','loops','links_0','links_1','links_2'])
    print(dict(stats))


if __name__=='__main__':
    if not __debug__: raise SystemExit('Enable assertions')
    run()
