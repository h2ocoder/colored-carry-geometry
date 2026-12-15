"""Exact tests for Sparse-sampled-traces.md, using only integer arithmetic."""
from collections import Counter
from random import Random


def trajectory(x, steps):
    out=[x]
    for _ in range(steps):
        x=((1+2*(x%2))*x+x%2)//2
        out.append(x)
    return out


def affine(xs, i, t):
    A,W=1,0
    for h in range(t):
        if xs[i+h]%2:
            A*=3
            W=3*W+(1<<h)
    assert (1<<t)*xs[i+t]==A*xs[i]+W
    return A,W


def check_chain(xs,ys,m,k,rows,stats):
    assert xs[rows[0][0]]>ys[rows[0][0]]
    M=3**k
    g=len(rows)-1
    z=[b*xs[i]+a for i,b,a in rows]
    assert all(v%m==0 for v in z)
    U=1
    for _,b,_ in rows:
        U*=b
    lo=rows[0][0]
    end=rows[-1][0]
    H=max(max(xs[lo:end+1]),max(ys[lo:end+1]))
    assert all(xs[j]*(4**(g*k))*(1<<k)>=m for j in range(lo,end+1))
    T=end-lo
    G=1
    L=min(xs[lo:end+1])
    terms=[]
    zeros=0
    for h in range(g):
        i,b,a=rows[h]
        j,B,A=rows[h+1]
        t=j-i
        P,W=affine(xs,i,t)
        P2,_=affine(xs,i+k,t-k)
        assert (xs[j]-ys[j])*(1<<(t-k))==P2*(xs[i+k]-ys[i+k])
        assert P2*m < H
        R=b*B*W+(1<<t)*b*A-P*B*a
        assert R%m==0
        r=R//m
        assert (1<<t)*b*z[h+1]==P*B*z[h]+m*r
        assert abs(R)*L <= (1<<t)*M*M*(t+2)*H
        if r==0:
            zeros+=1
            stats["zero_gaps"]+=1
        else:
            zeros=0
            stats["nonzero_gaps"]+=1
            stats["negative_quotients"]+=int(r<0)
        assert zeros<3
        terms=[v*P for v in terms]+[(1<<(i-lo))*(U//(b*B))*r]
        G*=P
    v0=G*(U//rows[0][1])*(z[0]//m)
    assert v0+sum(terms)==(1<<T)*(U//rows[-1][1])*(z[-1]//m)
    if abs(v0)>sum(map(abs,terms)):
        stats["dominant_chains"]+=1
    stats["chains"]+=1
    stats["max_g"]=max(stats["max_g"],g)


def check_intersections(stats):
    # A k-word applied to a rational with odd denominator can have an
    # odd-denominator image only on its one input residue modulo 2^k.
    for k in range(1,10):
        words=[affine(trajectory(x,k),0,k) for x in range(1<<k)]
        assert len(set(words))==1<<k
        for i,(A,W) in enumerate(words):
            for B,V in words[:i]:
                if A==B:continue
                # At u=(V-W)/(A-B), both words have equal output.
                num=A*V-B*W
                den=(1<<k)*(A-B)
                assert num!=0
                assert (abs(num)&-abs(num)) < (abs(den)&-abs(den))
                stats["intersections"]+=1


def run():
    rng=Random(13123)
    stats=Counter()
    check_intersections(stats)
    for k,m in [(2,11),(2,13),(3,29),(3,35),(4,83),(5,251)]:
        for _ in range(60000):
            y=rng.randrange(1,1<<18)
            x=y+m*rng.randrange(1,2500)
            xs=[x]
            ys=[y]
            rows=[]
            for j in range(16):
                xx=trajectory(xs[-1],k)
                yy=trajectory(ys[-1],k)
                if (xx[-1]-yy[-1])%m or xx[-1]==yy[-1]:break
                xs+=xx[1:]
                ys+=yy[1:]
                A,W=affine(xx,0,k)
                B,V=affine(yy,0,k)
                if (A,W)==(B,V):continue
                assert A!=B
                sign=1 if A>B else -1
                b,a=sign*(A-B),sign*(W-V)
                assert 0<b<3**k and abs(a)<3**k
                assert (b*xx[0]+a)%m==(b*yy[0]+a)%m==0
                rows.append((j*k,b,a))
                stats["mismatch_blocks"]+=1
            if len(rows)>=2:
                i=rows[0][0]
                if xs[i]<ys[i]:xs,ys=ys,xs
                check_chain(xs,ys,m,k,rows,stats)
    # Two exact CRT lifts ensure the test includes a zero and a negative quotient.
    for k,m,i,j,I,J in [(5,251,25,17,23,16),(4,127,1,0,12,7)]:
        M=1<<k
        rows=[]
        for at,u,v in [(0,i,j),(k,I,J)]:
            A,W=affine(trajectory(u,k),0,k)
            B,V=affine(trajectory(v,k),0,k)
            sign=1 if A>B else -1
            rows.append((at,sign*(A-B),sign*(W-V)))
        _,b,a=rows[0]
        residue=-a*pow(b,-1,m)%m
        def seed(u,v):
            us=trajectory(u,k)
            A,W=affine(us,0,k)
            x=u+M*((v-us[-1])*pow(A,-1,M)%M)
            return x+M*M*((residue-x)*pow(M*M,-1,m)%m)+M*M*m
        xs=trajectory(seed(i,I)+M*M*m,2*k)
        ys=trajectory(seed(j,J),2*k)
        assert xs[0]>ys[0] and xs[-1]!=ys[-1]
        assert all((xs[t]-ys[t])%m==0 for t in (0,k,2*k))
        check_chain(xs,ys,m,k,rows,stats)
    assert stats["max_g"]>=3 and stats["zero_gaps"] and stats["negative_quotients"]
    for name,number in sorted(stats.items()):
        print(name,number)


if __name__=="__main__":
    if not __debug__:raise RuntimeError("Enable assertions")
    run()
