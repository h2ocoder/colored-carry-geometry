"""Certificates for 23 -> P(23) at all odd counts >= 21. Python 3.10+."""
from math import gcd, isqrt
from drop_factor_pairs import affine_word, primes

P, Q, M = 23, 83, 1909
A, B, C = 501439237, 548014405, 598346053
U, V = 2**34, 3**21
# One normalized offset per s=21,...,33. At 34,...,41 concatenate
# a 32-bit block B and one of the eight suffixes in TAIL.
BASE = [B,1690729423,4668486509,13957225031,41942978261,
        130996317311,377029625213,1178736169079,3441719226725,
        10539906044975,32822308977805,116811269125543,364520763236597]
TAIL = [77989,248047,918733,2143847,7711541,28311967,101713117,266079895]
BASE += [3**j*B + (c<<32) for j,c in enumerate(TAIL,13)]


def coefficient(s, tags=()):
    """Use len(tags) chosen 21-blocks, then Bs and one final base."""
    n, j = divmod(s-21,21)
    assert n >= len(tags)
    c = BASE[j]
    r = 21+j
    for b in reversed(list(tags)+[B]*(n-len(tags))):
        c = 3**r*b + (c<<32)
        r += 21
    assert r==s
    return c


def trace(s,c,a):
    v = 3**s
    k = v.bit_length()
    b, rem = divmod(v*a+c,1<<k)
    assert rem==0 and a>b
    for p in (P,Q):
        x = y = p*a
        u = z = 1
        for i in range(1,k+1):
            u *= 2
            if y%2:
                z *= 3
                y = (3*y+1)//2
            else:
                y //= 2
            assert (z<u)==(i==k) and (y<x)==(i==k)
        assert y==p*b and z==v
    return b


def powers(a,mod_bits,f,q,e0,step):
    """Lift f*q**e = a, e = e0 + step*t, from 4 bits."""
    assert (f*pow(q,e0,16)-a)%16==0 and pow(q,step,32)==17
    e=e0
    for i in range(4,mod_bits):
        if (f*pow(q,e,2**(i+1))-a)%2**(i+1):
            e+=step<<(i-4)
    assert (f*pow(q,e,2**mod_bits)-a)%2**mod_bits==0
    return e


def cover():
    out = {0:()}
    for i in range(10):
        out = {(V*x+(b<<(32*i)))%M:path+(b,)
               for x,path in out.items() for b in (A,B,C)}
    assert len(out)==M
    return out


def select(s,res,out):
    # Offset of the 10 blocks followed by the remaining word.
    tail = coefficient(s-210)
    need = (res-(tail<<320))*pow(3,210-s,M)%M
    c = coefficient(s,out[need])
    assert c%M==res%M
    return c


def chain(blocks):
    n,z,w = 0,1,0
    for s,c in blocks:
        v = 3**s
        w,z = v*w+(c<<n),v*z
        n+=v.bit_length()
    m = 1<<n
    a = -w*pow(z,-1,m)%m
    a += m*(1+(1-a-m)*pow(m,-1,M)%M)
    assert a%M==1 and a%16==9
    for s,c in blocks:
        a = trace(s,c,a)
        assert a%M==1
    return n


def is_prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))


def main():
    assert primes(89)[23:25]==[83,89] and 23*89==2**11-1
    assert C-B==3*2**24
    for c in (A,B,C):
        for p in (P,Q):
            w=affine_word(21,34,p*c)
            assert w.endswith('00')
        a=-c*pow(V,-1,U)%U
        assert a%64==25
        print('cofactor and exponents',a,
              [powers(a,34,*t) for t in ((15,23,1,2),(1,83,2,4),(3,83,1,4))])
    for s in range(21,85):
        v = 3**s
        m = 1<<v.bit_length()
        c = coefficient(s)
        a = -c*pow(v,-1,m)%m
        assert a%128==89
        trace(s,c,a+m)
    print('21 base certificates + 43 extensions passed')

    for a,b in [(689403539417,419758989109),(122467856345,74567333410)]:
        assert trace(21,B,a)==b
    assert is_prime(689403539417) and is_prime(419758989109)
    assert 122467856345==5*24493571269 and is_prime(24493571269)

    # Exact prime factor at each boundary of alternating templates.
    R = M*A*C
    den = U*U-V*V
    assert all(gcd(n,R)==1 for n in (den,V*A+U*C,V*C+U*A))
    r,t = ((V*A+U*C)*pow(den,-1,R)%R,(V*C+U*A)*pow(den,-1,R)%R)
    n=18
    w=0
    for i in range(n):
        w=V*w+U**i*(A if i%2==0 else C)
    m=U**n
    a=-w*pow(V,-n,m)%m
    a+=m*((r-a)*pow(m,-1,R)%R+R)
    for i in range(n):
        b=trace(21,A if i%2==0 else C,a)
        assert (a%R,b%R)==((r,t) if i%2==0 else (t,r))
        assert gcd(a,b)==gcd(a*b,M)==1
        a=b
    print('18 alternating drops, exact adjacent gcds')

    out=cover()
    hits=[]
    v=1
    for s in range(1,5982):
        v*=3
        k=v.bit_length()
        if ((1<<k)-v)%M==0:
            hits.append((s,k))
    assert hits==[(7,12),(998,1582),(1996,3164),(2994,4746),(3992,6328),
                  (4983,7898),(5981,9480)]
    assert [s for s,k in hits if gcd(s,k)==1]==[7,5981]
    blocks=[]
    for s in (231,998,5981):
        v=3**s
        c=select(s,(1<<v.bit_length())-v,out)
        blocks.append((s,c))
    print('all 1909 residues and mixed chain in bits',chain(blocks))


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    main()
