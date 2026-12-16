"""Exact phase minor and mixed-rank tests. Python 3.10+."""
from math import gcd
from drop_phase_lock import O,A,Z,affine


def v(x,p):
    assert x
    k=0
    while x%p==0:
        k+=1
        x//=p
    return k


def det(a):
    a=[r[:] for r in a]
    s=last=1
    for i in range(len(a)-1):
        if a[i][i]==0:
            k=next(k for k in range(i+1,len(a)) if a[k][i])
            a[k],a[i]=a[i],a[k]
            s=-s
        for j in range(i+1,len(a)):
            for l in range(i+1,len(a)):
                a[j][l],r=divmod(a[j][l]*a[i][i]-a[j][i]*a[i][l],last)
                assert r==0
        last=a[i][i]
    return s*a[-1][-1]


def rank(matrix,p):
    basis={}
    for row in matrix:
        row=[x%p for x in row]
        for i in sorted(basis):
            u=row[i]
            if u:
                row=[(x-u*b)%p for x,b in zip(row,basis[i])]
        if any(row):
            i=next(i for i,x in enumerate(row) if x)
            h=pow(row[i],-1,p)
            basis[i]=[x*h%p for x in row]
    return len(basis)


def check():
    n,q=1269,7468
    N=3*q+n
    D=2**N-9**q
    assert D>0
    # Count the tokens in proper blocks from inside out, by exact powers.
    c=[0]
    p=0
    nine=1
    for j in range(1,n):
        while nine < (1<<(3*p+j)):
            p+=1
            nine*=9
        assert 8*nine<9*(1<<(3*p+j))
        c.append(p)
    c.append(q)
    bs=[x-y-2 for x,y in zip(c[:0:-1],c[-2::-1])]
    assert bs[-1]==4 and set(bs)=={3,4}
    # Start after two levels. Early difference matrix is anti-identity.
    L=13
    es=[0]*L+[1]*((n-3)//2-L)
    ps=[1,2]+[p for e in es for p in ((2,1) if e else (1,2))]
    ll=[O+A*p for p in ps]
    rr=[A*(b-p)+Z for b,p in zip(bs,ps)]
    word=''.join(ll)+O+A*4+Z+''.join(reversed(rr))
    a,b,C=affine(word)
    assert (a,b)==(2**N,9**q) and C%D
    # Propagate the rational orbit at both ends over the common odd D.
    x=y=C
    xs,ys,Q,K=[],[],[],[]
    steps=0
    for i,(l,r) in enumerate(zip(ll,rr)):
        a,b,c0=affine(l)
        d,e,f=affine(r)
        x,t=divmod(b*x+c0*D,a)
        y,w=divmod(d*y-f*D,e)
        assert t==w==0 and x%2 and y%2 and y%3
        if i>=2:
            steps+=bs[i]+2
        if i%2:
            xs.append(x)
            ys.append(y)
            Q.append(steps)
            K.append(3*steps+i-1)
    a,b,c0=affine(O+A*4+Z)
    assert a*y==b*x+c0*D
    # floor(2i/g), 0 <= i < L, with no rational approximations.
    floors=[]
    for i in range(L):
        p=0
        while 9**(p+1)<2**(3*(p+1)+2*i):
            p+=1
        floors.append(p)
    def carries(j):
        out=[Q[j+i]-Q[j]-floors[i] for i in range(L)]
        assert set(out)<={0,1}
        return out
    # Every 22-row window covers every threshold for L=13.
    for j in range(len(xs)-L-20):
        assert {carries(t).count(0) for t in range(j,j+22)}==set(range(1,L+1))
    R=10*L
    h=R+6*L
    rows=[next(t for t in range(h,h+22) if carries(t).count(0)==k) for k in range(1,L+1)]
    # Multiply all rows of the scaled matrix except the last by 8.
    B=[[ys[t+i]*(9 if c else 8) for i,c in enumerate(carries(t))] for t in rows]
    assert all(x%8==0 for x in B[-1])
    B[-1]=[x//8 for x in B[-1]]
    d=det([[x%6 for x in row] for row in B])
    assert gcd(d,6)==1
    # Independently test the actual joint matrix over a finite field.
    prime=1000003
    assert all(prime%k for k in range(2,1001)) and D%prime
    Y=[pow(9,Q[i],prime)*pow(2,-K[i],prime)*ys[i]%prime for i in range(len(Q))]
    rows=list(range(R+2))+rows
    a=[[xs[t+i] for i in range(L)]+Y[t:t+L] for t in rows]
    assert rank(a,prime)==2*L
    # Anti-diagonal first differences force full rank on the forward side.
    assert all(es[i+j+1]-es[i+j]==int(i+j==L-1) for i in range(L) for j in range(L))
    assert K[h]-K[R+L] > 7+2*L
    print('bits in reduced denominator',(D//gcd(D,C)).bit_length())
    print('threshold windows',len(xs)-L-20,'det unit at 2 and 3; mixed rank',2*L)
    print('26 independent columns modulo',prime,'on a nonintegral return')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
