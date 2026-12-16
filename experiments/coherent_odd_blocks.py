from math import gcd
from fractions import Fraction
from itertools import product


def v2(n):
    return (n & -n).bit_length()-1


def block(x):
    d = v2(x+1)
    u = (x+1) >> d
    z = 3**d*u-1
    a = v2(z)
    return z >> a, d, a, u


def trace(xs):
    data = [block(x) for x in xs[:-1]]
    ds = [z[1] for z in data]+[v2(xs[-1]+1)]
    us = [(x+1)>>d for x,d in zip(xs,ds)]
    aa = [z[2] for z in data]
    M = gcd(*us)
    assert M == gcd(us[0],*(2**a-1 for a in aa))
    P,Q,B = 1,1,0
    terms = [us[0]//M]
    for i,a in enumerate(aa):
        p,q,k = 3**ds[i],2**(a+ds[i+1]),(2**a-1)//M
        assert (2**a-1)%M==0
        assert q*us[i+1] == p*us[i]+2**a-1
        terms = [p*t for t in terms]+[Q*k]
        P,Q,B = P*p,Q*q,p*B+Q*k
    assert sum(terms)==Q*(us[-1]//M)==P*(us[0]//M)+B
    assert v2(sum(terms))==sum(aa)+sum(ds[1:])
    assert terms[0]%2==terms[1]%2==1
    return Fraction(xs[0]+1,M**len(xs)*2**sum(ds)),M


def lift(ds,aa,M):
    P,Q,B=1,1,0
    for i,a in enumerate(aa):
        p,q=3**ds[i],2**(a+ds[i+1])
        assert (2**a-1)%M==0
        P,Q,B = P*p,Q*q,p*B+Q*((2**a-1)//M)
    t=((Q-B)*pow(P,-1,2*Q))%(2*Q)
    assert 0<t<2*Q and t%2==1
    x=(M*t<<ds[0])-1
    xs=[x]
    for i,a in enumerate(aa):
        y,d,b,u=block(x)
        assert (d,b)==(ds[i],a) and u%M==0
        x=y
        xs.append(x)
    assert v2(x+1)==ds[-1] and (x+1)%M==0
    assert (xs[0]+1)<M*2**(sum(aa)+sum(ds)+1)
    trace(xs)
    return xs


def main():
    minimum={r:(None,None) for r in range(1,7)}
    counts={r:0 for r in minimum}
    for x in range(1,100000,2):
        xs=[x]
        for r in minimum:
            xs.append(block(xs[-1])[0])
            ratio,M=trace(xs)
            counts[r]+=1
            if minimum[r][0] is None or ratio<minimum[r][0]:
                minimum[r]=(ratio,x)
    for r in minimum:
        ratio,x=minimum[r]
        print('window',r,'checks',counts[r],'minimum ratio',ratio,'seed',x)
    arbitrary=0
    for r in range(1,4):
        for ds in product(range(1,5),repeat=r+1):
            for aa in product(range(1,4),repeat=r):
                M=gcd(*(2**a-1 for a in aa))
                lift(ds,aa,M)
                arbitrary+=1
    print('arbitrary prescribed lifts',arbitrary)
    count=0
    for h in range(2,257):
        M=2**h-1
        d=1
        while 3**d<=2**(d+h): d+=1
        for r in range(1,7):
            xs=lift([d]*r+[1],[h]*r,M)
            assert all(y>x for x,y in zip(xs,xs[1:]))
            count+=1
            if h in (16,64,256) and r in (1,2,4,6):
                print('Mersenne',h,'blocks',r,'seed bits',(xs[0]+1).bit_length())
    print('Mersenne lifts',count)


if __name__=='__main__':
    main()
