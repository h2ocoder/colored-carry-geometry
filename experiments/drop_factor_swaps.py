"""One-factor substitutions at 345. Python 3.10+. Exact integer tests."""
from fractions import Fraction
from math import gcd
from drop_factor_pairs import primes
from drop_factor_ladder import U,V,B,trace
from drop_prime_indices import follow


def first(x):
    y,w,c = x,'',0
    while y>=x:
        assert len(w)<500
        if y%2:
            c = 3*c + (1<<len(w))
        w+=str(y%2)
        y = (3*y+1)//2 if y%2 else y//2
    assert follow(x,len(w))==(w,x-y)
    assert gcd(x,y)==gcd(x,c)
    return len(w)+w.count('1'),y,x-y,c


def main():
    P=primes(5000)
    assert [P[i] for i in (3,5,23,64,83,431)]==[5,11,83,311,431,3001]
    examples={345:(3,259,86,1),575:(16,410,165,665),
              759:(8,641,118,19),1245:(3,934,311,1),
              555:(8,469,86,23),195:(6,110,85,5),
              3243:(8,2737,506,23),6465:(3,4849,1616,1),
              45015:(8,37982,7033,19)}
    for x,target in examples.items():
        assert first(x)==target
        print(x,target)
    assert 3**12-2**19==23*311 and 2**12-3**7==23*83
    assert 15*P[23]-1==4*P[64]
    y,w=345,''
    for _ in range(10):
        w+=str(y%2)
        y=(3*y+1)//2 if y%2 else y//2
    assert w=='1011000101' and y==P[23]
    assert 3645*23+1157==1024*83
    assert 3645*1047+1157 < 4*1024*1047
    assert Fraction(4*8,35)+Fraction(20,1047)<1

    for n in range(100):
        p,q = 3+20*n,5+32*n
        assert first(15*p)[:3]==(3,34+225*n,11+75*n)
        assert first(15*q)[:3]==(8,64+405*n,11+75*n)
    assert [(P.index(p),P.index((8*p+1)//5)) for p in P[1:]
            if p<450 and p%20==3 and (8*p+1)//5 in P]==[
                (2,3),(9,12),(56,82),(76,112),(86,127)]

    # One exponent changes the amount of forced agreement.
    for p in P[2:200]:
        x = 15*p**32
        a = (81*x+65)//128
        assert first(x) == (11,a,x-a,65)
        assert a%2==int(p%8 in (3,5))
        assert (15*p**64)%256==15
    for n,p in enumerate([587,243787],2):
        assert (705*pow(p,32,128**n)-65)%128**n==0
        assert not any((705*pow(q,32,128**n)-65)%128**n==0
                       for q in primes(p)[2:-1])
        assert primes(p)[-1]==p
        x=15*p**32
        for _ in range(n):
            h,y,_,c=first(x)
            assert h==11 and c==65
            x=y
    print('first 32nd-power primes for two/three copies',587,243787)

    a0=-B*pow(V,-1,U)%U
    a=a0+7*U
    assert a==5*24493571269
    assert trace(21,B,a)==74567333410
    # Optional explicit check on the density exponent in Drop-factor-bound.
    F=Fraction
    assert 3**200<2**317
    assert 2*sum(F(1,(2*j+1)*3**(2*j+1)) for j in range(6))>F(69314,100000)
    t=F(824,10000)
    assert (F(5,2)-(1+t+t*t/2+t**3/6))**2<2
    assert F(428,100)*(6+F(585,1000)*t)-36*F(69314,100000)<F(94,100)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    main()
