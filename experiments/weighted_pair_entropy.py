"""Exact arithmetic checks for the grouped-pair entropy saving."""
from fractions import Fraction as Q
from itertools import product
from collections import Counter


def logs(n):
    z=Q(n-1,n+1)
    lo=sum(2*z**j/j for j in range(1,513,2))
    return lo, lo+2*z**513/(513*(1-z*z))


def main():
    l2,h2=logs(2); l3,h3=logs(3); l6,h6=logs(6)
    Hlo=3-Q(3,8)*h6/l2; Hhi=3-Q(3,8)*l6/h2
    eps=Q(1,256); delta=Q(1,2**21)
    # -log(1-eps) <= eps/(1-eps), giving a rational upper bound.
    small=8*eps+eps/l2+2*(1-eps)
    assert small < Hlo-delta
    assert Q(1,2**16)/16 > delta
    assert Q(1,2**16) > delta
    pairs=Counter(3*a+4*b for a,b in product(range(5),repeat=2))
    assert {k:v for k,v in pairs.items() if v>1}=={12:2,16:2}
    checked=0
    for a,b,c,d in product(range(5),repeat=4):
        assert (3*a+4*b==3*c+4*d)==(3*(a-c)+4*(b-d)==0)
        checked+=1
    blo=1-h2/l3; bhi=1-l2/h3
    oldlo=Hlo*blo/4
    newhi=(Hhi*bhi-delta*(3*blo-1))/4
    assert newhi < Q('0.18736211') < oldlo
    assert Q('0.18736211') < Q(1,1)/Q('5.13')
    print('Exact marginal entropy cutoff, information gap, and limiting exponent passed')
    print(f'Count-pair combinations: {checked}; collision values: 12, 16')
    print('Old limiting exponent > 0.18736211; new limiting exponent < 0.18736211')
    law=Counter(sum(w) for w in product((0,3,4,7),repeat=4))
    assert sum(law.values())==256 and law[12]==law[16]==5
    print('Uniform row law: 256 outcomes; both ambiguous outputs have mass 5/256')


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    main()
