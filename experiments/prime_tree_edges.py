"""Exact checks for Eisenstein coordinates of first-drop edges."""
from math import gcd, isqrt


def norm(x, y):
    return x*x-x*y+y*y


def prime(n):
    return n > 1 and all(n % k for k in range(2, isqrt(n)+1))


def drop(x, h):
    y = x
    for i in range(1,h+1):
        y = 3*y+1 if y%2 else y//2
        assert (y<x)==(i==h)
    return y


def edge(p, a):
    x = p*a
    d = drop(x,3)
    M = norm(x,d)
    assert 4*d==3*x+1 and gcd(x,d)==1
    assert 16*M==13*x*x+2*x+1
    return M


def main():
    labels = (23,83,431)
    for p,q in zip(labels,labels[1:]):
        assert prime(q) and sum(map(prime,range(q+1)))==p
    assert prime(23)
    assert all(map(prime,[31,3121,1259551,7,4851463,67,157]))
    assert [edge(p,15) for p in labels]==[31*3121,1259551,7*4851463]
    assert norm(575,drop(575,16))==25*67*157
    assert gcd(*(edge(p,15) for p in labels))==1
    assert gcd(*(edge(p,7) for p in labels))==3

    # The ray example uses two different first-drop words.
    a,b=2208772057,1344860989
    assert all(drop(p*a,55)==p*b for p in (23,83))
    assert gcd(norm(23*a,23*b),norm(83*a,83*b))==norm(a,b)

    cases = [(23,83,3943,7,103),(23,431,1370359,43,1279),
             (83,431,687403,7,31,79)]
    for p,q,a,*split in cases:
        M = 3
        assert prime(a) and a%4==3
        assert not any((q-p)%l==0 and prime(l) and l%3==1
                       for l in range(2,q-p+1))
        for l in split:
            assert prime(l) and l%3==1
            M *= l
            # The shared rational prime vanishes on opposite components.
            roots = {u for u in range(l) if (u*u+u+1)%l==0}
            def side(r):
                return {u for u in roots if (r*a+u*drop(r*a,3))%l==0}
            assert len(side(p))==len(side(q))==1
            assert side(p).isdisjoint(side(q))
        D = 13*(p+q)**2-4*p*q
        assert D//(D & -D)==M and gcd(13*(p+q),M)==1
        assert (13*(p+q)*a+2)%M==0
        assert gcd(edge(p,a),edge(q,a))==M
        print(p,q,'max gcd',M,'prime witness',a)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
