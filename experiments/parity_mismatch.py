from fractions import Fraction
import json


def step(n, q):
    return (3*n+q)//2 if n%2 else n//2


def prefix(n, q, k):
    w=0
    for i in range(k):
        w |= (n%2)<<i
        n=step(n,q)
    return w


def valuation(n):
    assert n
    return (abs(n)&-abs(n)).bit_length()-1


def point_from_word(word,k):
    H=0
    s=word.bit_count()
    for i in range(k):
        if word>>i&1:
            H=3*H+2**i
    return Fraction(H,2**k-3**s)


def run():
    checks=equal=max_agreement=0
    for q in range(1,16,2):
        for r in range(1,16,2):
            for x in range(-20,21):
                for y in range(-20,21):
                    d=r*x-q*y
                    if not d:
                        assert prefix(x,q,32)==prefix(y,r,32)
                        equal+=1
                    else:
                        v=valuation(d)
                        assert prefix(x,q,v)==prefix(y,r,v)
                        assert prefix(x,q,v+1)!=prefix(y,r,v+1)
                        max_agreement=max(max_agreement,v)
                    checks+=1
    tests=forced=mismatch_bound=0
    for k in range(1,13):
        for w in range(1<<k):
            y=point_from_word(w,k)
            a,r=y.numerator,y.denominator
            assert prefix(a,r,k)==w
            for x in (-13,-1,0,1,2,7,27,97):
                b=x
                for _ in range(k):
                    b=step(b,1)
                d=b-x
                if d==0:
                    n=k
                    if prefix(x,1,n)^prefix(a,r,n)==(1<<n)-1:
                        n=3*k
                        assert prefix(x,1,n)^prefix(a,r,n)==(1<<n)-1
                        forced+=1
                else:
                    n=k+valuation(d)+1
                    assert prefix(x,1,n)^prefix(a,r,n)!=(1<<n)-1
                    mismatch_bound=max(mismatch_bound,n)
                tests+=1
    return dict(cross_denominator_pairs=checks,equal_rational_pairs=equal,max_unequal_agreement=max_agreement,cycle_candidate_tests=tests,forced_periodic_examples=forced,max_mismatch_certificate_length=mismatch_bound)


if __name__=='__main__':
    print(json.dumps(run(),indent=2))
