"""Exact examples of balanced rational returns, Python 3.10+.

The proof handles arbitrary fixed finite S. Here S={5,7}, K=2,
q=19. All local checks use integer arithmetic.
"""
from math import gcd

U='121212121212211221122112121212122112121221211221212112121212121221212121'
V='211212121212121212121212121221121212122121211212212112121212122112212121'
D=U+'2'*36+V
E='1'*3


def image(word,z,m,check=False):
    for a in word:
        z=(3*z+1)*pow(2**int(a),-1,m)%m
        if check:
            assert z%25 and z%49
    return z


def blocks():
    for w in (U,V):
        assert len(w)==72 and all(w[i:i+2] in ('12','21') for i in range(0,len(w),2))
    assert image(U,-1,1225,True)==1
    assert image(V,1,1225,True)==1224
    assert image(U,-1,19)==18 and image(V,-1,19)==0
    assert 3**len(D)<2**sum(map(int,D))
    for p in (5,7):
        assert image(D,0,p)==0 and image(D,1,p)==1
        assert image(E,-1,p)==p-1 and image(E,0,p)!=0
    for z in range(19):
        assert image(E,z,19)==z and image(D,z,19)==(z+1)%19


def verify(a,b):
    assert a%19==1 and b%12==1
    n=a+b
    w=''.join(E if (i+1)*b//n>i*b//n else D for i in range(n))
    A,C=0,0
    for j in map(int,w):
        C=3*C+(1<<A)
        A+=j
    den=(1<<A)-3**len(w)
    assert den>0 and den%19==0 and C%19
    assert gcd(den,6*1225)==1 and (C+den)%1225==0
    num=lo=hi=C
    for j in map(int,w):
        assert num&1 and num%3 and num%25 and num%49
        z=3*num+den
        assert (z&-z)==1<<j
        num=z>>j
        lo=min(lo,num)
        hi=max(hi,num)
    assert num==C
    print('steps',len(w),'floor(min)',lo//den,'floor(max/min)',hi//lo,
          'reduced denominator bits',(den//gcd(C,den)).bit_length())


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    blocks()
    verify(1,1)
    verify(172,265)
    verify(343,529)
