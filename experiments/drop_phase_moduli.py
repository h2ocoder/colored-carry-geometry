"""Reconstruct joint endpoint shifts, check synchronization and congruent closure."""
from math import gcd
from fractions import Fraction as F
from itertools import product
from drop_phase_lock import O,A,Z,affine


def words(bs,ps):
    return (''.join(O+A*p for p in ps),
            ''.join(A*(b-p)+Z for b,p in reversed(list(zip(bs,ps)))))


def maps(bs):
    s=sum(bs)
    a,b,c=affine(words(bs,(1,2))[0])
    h,t,f=affine(words(bs,(1,2))[1])
    u,v,w=affine(words(bs,(2,1))[0])
    j,k,z=affine(words(bs,(2,1))[1])
    assert (a,b,h,t)==(u,v,j,k)==(2**13,3**10,2**(3*s+1),9**(s-1))
    assert F(w-c,a)==F(45,64)
    assert F(f-z,t)==F(45,64)*F(2**(3*bs[1]+3),3**(2*bs[1]+1))


def apply(word,x,m,inv=False):
    a,b,c=affine(word)
    return ((a*x-c)*pow(b,-1,m) if inv else (b*x+c)*pow(a,-1,m))%m


def digits(n):
    q=0
    nine=1
    bs=[]
    for i in range(1,n):
        old=q
        while nine<2**(3*q+i):
            q+=1
            nine*=9
        assert 8*nine < 9*2**(3*q+i)
        bs.append(q-old-2)
    return bs[::-1]


def check():
    for bs in product((3,4),repeat=2):
        maps(bs)
    assert gcd(3**22-2**35,3**24-2**38)==1
    assert 2**13*2<3**10
    assert all(2*9**(h-1)<2**(3*h+1) for h in (7,8))
    n,q=1269,7468
    bs=digits(n)
    bs=[q-2-sum(bs)-2*len(bs)]+bs
    assert set(bs)=={3,4}
    # Reserve a contiguous paired segment strictly inside both ends.
    start,J=100,32
    end=start+2*J
    m,M=5,385
    mod=5*M
    l0,r0=words(bs[:start],[1,2]*(start//2))
    l1,r1=words(bs[end:-1],[1,2]*((n-end-1)//2))
    center=l1+O+A*bs[-1]+Z+r1
    segment=bs[start:end]

    def endpoints(mask):
        ps=[p for i in range(J) for p in ((2,1) if mask>>i&1 else (1,2))]
        l,r=words(segment,ps)
        return apply(l0+l,m,mod),apply(r+r0,m,mod,True),l,r

    x,y,_,_=endpoints(0)
    shifts=[]
    for i in range(J):
        u,v,_,_=endpoints(1<<i)
        assert (u-x)%5==(v-y)%5==0
        shifts.append((((u-x)//5)%M,((v-y)//5)%M))
    assert all(gcd(u*v,M)==1 for u,v in shifts)
    for i,((a,b),(c,d)) in enumerate(zip(shifts,shifts[1:])):
        h=segment[2*i+1]+segment[2*i+2]
        assert h in (7,8)
        assert (3**10*c-2**13*a)%M==0
        assert (2**(3*h+1)*d-9**(h-1)*b)%M==0
    # Exhaust reachable residue pairs. Save a mask for each.
    states={(0,0):0}
    for i,(a,b) in enumerate(shifts):
        new={((x0+a)%M,(y0+b)%M):mask|(1<<i) for (x0,y0),mask in states.items()}
        states.update(new)
        if len(states)==M*M:
            break
    assert len(states)==M*M
    print(len(states),'reduced endpoint classes mod',M,'after',i+1,'switches')
    target=(apply(center,x,mod)-y)%mod
    assert target%5==0
    mask=states[(0,target//5)]
    u,v,l,r=endpoints(mask)
    assert x==u and apply(center,u,mod)==v
    word=l0+l+center+r+r0
    a,b,c=affine(word)
    D=a-b
    assert a==2**(3*q+n) and b==9**q and D>0
    assert gcd(D,mod)==1 and c%D and (c-m*D)%mod==0
    print('mask',hex(mask),'rational minimum residue',m,'mod',mod)
    print('reduced denominator bits',(D//gcd(D,c)).bit_length())


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
