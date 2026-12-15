import math, json, sys
from collections import defaultdict
def motifs(S,r,prefix=()):
    if r==1:
        if S>=2: yield prefix+(S,)
    else:
        for j in range(2,S-2*(r-1)+1):
            yield from motifs(S-j,r-1,prefix+(j,))
def carry(w):
    c=0
    D=1
    for j in w:
        c=3**j*c+(3**(j-1)-2**(j-1))*D
        D*=2**(j+1)
    return c
def runs(n, count):
    out=[]
    for _ in range(count):
        if n==1 or n%2==0: return out
        x=n; a=e=0
        while n%2:
            n=(3*n+1)//2;a+=1
        while n%2==0:
            n//=2;e+=1
        out.append((x,n,a,e))
    return out
def run(limit):
    res=dict(max_S=limit,motifs=0,ordered_distinct_pairs=0,positive_determinants_tested=0,determinants_within_gcd=0,divisible=0,actual_local_patterns=0,examples=[],adjacent_swap_checks=0)
    for S in range(2,limit+1):
        N=3**S
        for r in range(1,S//2+1):
            D=2**(S+r)
            entries=[(w,carry(w)) for w in motifs(S,r)]
            res['motifs']+=len(entries)
            for w,c in entries:
                assert 0<c<=N-D and 3*c>N-D and math.gcd(c,6)==1
                for i in range(r-1):
                    if abs(w[i]-w[i+1])==1:
                        wp=w[:i]+(w[i+1],w[i])+w[i+2:]
                        cp=carry(wp)
                        assert math.gcd(c,cp)==1
                        res['adjacent_swap_checks']+=1
                for wp,cp in entries:
                    if cp==c: continue
                    res['ordered_distinct_pairs']+=1
                    g=math.gcd(c,cp); k=c//g; h=cp//g
                    assert min(h,k)>=5
                    v=1; A=3; B=4
                    while B*D*h<=A*N*k:
                        v+=1; A*=3; B*=4
                    delta=B*D*h-A*N*k
                    res['positive_determinants_tested']+=1
                    if delta>g: continue
                    res['determinants_within_gcd']+=1
                    if g%delta: continue
                    assert g//delta>=5 and (g//delta)%3==2
                    res['divisible']+=1
                    y=A*k*k*g//delta
                    yp=A*h*k*g//delta
                    # exact local run test: M A^v M' A^v, then one expanding run
                    expected=w+(1,)*v+wp+(1,)*v
                    rr=runs(6*y+1,len(expected)+1)
                    legal=(len(rr)==len(expected)+1 and tuple(t[2] for t in rr[:-1])==expected and all(t[3]==1 for t in rr[:-1]) and rr[-1][2]>=2)
                    if legal:
                        assert rr[len(w)+v][0]==6*yp+1
                        res['actual_local_patterns']+=1
                    if len(res['examples'])<20:
                        res['examples'].append(dict(w=w,wp=wp,c=c,cp=cp,g=g,v=v,delta=delta,y=y,yp=yp,legal=legal))
    return res
def cancellation_counterfamily(limit):
    # The two central expanding motifs are separated and flanked by A.
    samples=[]
    for m in range(1,limit+1):
        j=m+1; k=2*m+1; w=(j,k); wp=(k,j)
        g=3**m-2**m
        assert math.gcd(carry(w),carry(wp))==g
        assert math.gcd(g,6)==1
        labels=(2,1)+w+(1,)+wp+(1,2)
        S=sum(labels); N=3**S; D=2**(S+len(labels)); c=carry(labels)
        x=(-c*pow(N,-1,D))%D
        if g>1:
            target=(-3*pow(27,-1,g))%g # valley after C2,A: (27*x+3)/32
            x+=D*((target-x)*pow(D,-1,g)%g)
        if x==0:x=D*g
        rr=runs(6*x+1,len(labels))
        assert len(rr)==len(labels) and tuple(t[2] for t in rr)==labels
        assert all(t[3]==1 and t[0]%6==1 and t[1]%6==1 for t in rr)
        assert D*((rr[-1][1]-1)//6)==N*x+c
        for index in (2,4,5,7,8):
            assert ((rr[index][0]-1)//6)%g==0
        if m in (1,2,5,10,25,50,limit):
            samples.append(dict(m=m,carry_gcd=str(g),seed=str(6*x+1),labels=labels))
    return dict(family_tests=limit,samples=samples)
if __name__=='__main__':
    print(json.dumps(dict(sieve=run(int(sys.argv[1]) if len(sys.argv)>1 else 20),counterfamily=cancellation_counterfamily(100)),indent=2))
