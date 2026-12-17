"""Finite tests of the affine identities in Rank-loss-exteriors.md.

Small variable length groups exercise the algebra. They do not test
the asymptotic Fourier bound or replace the five-prime checkpoint tests.
"""
from itertools import product
from fractions import Fraction
from math import gcd
from drop_spine_crt import affine, A, H, O


def pair(inner, bit):
    # Each group has fixed counts on each side for both choices.
    # Vary the group lengths to check the distinct k and k' in the proof.
    u,v = ((1,2),(2,1))[bit]
    b=3+inner%2
    return O+A*u+O+A*v, A*(b-v)+'1'+H+A*(4-u)+'1'+H


G=7


def data(mask):
    return [pair(i,e) for i,e in enumerate(mask)]  # inside to outside


def words(mask):
    L,R=zip(*data(mask))
    return ''.join(reversed(L))+O,H+''.join(R)


def inverse(word,z):
    a,b,c=affine(word)
    q,r=divmod(a*z-c,b)
    assert not r
    return q


def forward(word,z):
    a,b,c=affine(word)
    q,r=divmod(b*z+c,a)
    assert not r
    return q


def sample(mask,cut,Q,back):
    l,r=words(mask)
    L,R=zip(*data(mask)[cut:]) if cut<G else ((),())
    side=''.join(R) if back else ''.join(reversed(L))
    a,b,c=affine(side)
    d,e,f=affine(l)
    u,v,w=affine(r)
    if Q%3:
        residue=(b*13+c)*pow(a,-1,Q) if back else (a*13-c)*pow(b,-1,Q)
        parts=[(-f*pow(e,-1,d),d),(w*pow(u,-1,v),v),(residue,Q)]
    else:  # Test divisibility of the innermost padded H input.
        assert back and cut==0 and Q==81
        parts=[(-f*pow(e,-1,d),d),(w*pow(u,-1,v*Q),v*Q)]
    m=d*v*Q
    pts=[Fraction((z*pow(m//p,-1,p))%p,p) for z,p in parts]
    val=sum(pts)%1
    assert m%val.denominator==0
    z=int(val*m)
    forward(l,z)
    t=inverse(r,z)
    if Q%3:
        assert (inverse(side,z) if back else forward(side,z))%Q==13%Q
    else:
        assert t%Q==0
    x,y=pts[:2]
    if len(pts)>2:
        if back:
            y+=pts[2]
        else:
            x+=pts[2]
    return x%1,y%1


def tuples(i):
    (a,b,c),(u,v,w)=map(affine,pair(i,0))
    (d,e,f),(s,t,y)=map(affine,pair(i,1))
    assert (a,b,u,v)==(d,e,s,t) and f!=c and y!=w
    return a,b,u,v,f-c,y-w


def check(cut,Q,back):
    def val(mask):
        return sample(mask,cut,Q,back)
    zero=val([0]*G)
    changes=[]
    for j in range(G):
        e=[int(i==j) for i in range(G)]
        changes.append(tuple((v-z)%1 for v,z in zip(val(e),zero)))
    for i in range(G-1):
        if i+1==cut:
            continue
        a,b,u,v,h,k=tuples(i)
        d,e,s,t,l,m=tuples(i+1)
        x,y=changes[i]
        X,Y=changes[i+1]
        assert (d*h*X-b*l*x)%1==0
        assert (t*k*Y-u*m*y)%1==0
    for mask in product(range(2),repeat=G):
        x,y=val(mask)
        assert all((z-z0-sum(ch[j]*bit for ch,bit in zip(changes,mask)))%1==0
                   for j,(z,z0) in enumerate(zip((x,y),zero)))


def rotated():
    # Rotate a word at a position not cutting either variable flank.
    # The raw numerator must be a fixed affine combination of their offsets.
    j=0
    for mask in product(range(2),repeat=G):
        l,r=words(mask)
        term=O+A*4+'1'+H
        left,right=l[:-2],r[len(H):]
        for prefix,L,mid,R,suffix in [('',left,term,right,''),
                (term[3:],right,'',left,term[:3])]:
            word=prefix+L+mid+R+suffix
            def coef(block,before,after):
                return affine(before)[0]*affine(block)[2]*affine(after)[1]
            U=coef(L,prefix,mid+R+suffix)
            V=coef(R,prefix+L+mid,suffix)
            rest=coef(prefix,'',L+mid+R+suffix)+coef(mid,prefix+L,R+suffix)+affine(suffix)[2]*affine(prefix+L+mid+R)[0]
            assert affine(word)[2]==U+V+rest
            j+=1
    print('rotated affine identities',j)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    tests=0
    for Q in (25,77,385,13**4):
        assert gcd(Q,6)==1
        for cut in range(G+1):
            for back in (False,True):
                check(cut,Q,back)
                tests+=1
    check(0,81,True)
    print('CRT masks including extended ternary modulus',(tests+1)*2**G)
    rotated()
