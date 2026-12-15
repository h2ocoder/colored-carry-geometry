"""Exact prime-power return clocks and attainable no-descent bounds."""
from math import gcd
import json


def order(m):
    assert m>1 and m%2
    h=1
    while pow(2,h,m)!=1:
        h+=1
    return h


def shortest(a,m):
    # C_j / 2^E_{j-1} modulo m. A final exponent of 1 suffices.
    h=order(m)
    states={1:()}
    sizes=[1]
    multipliers=[(e,a*pow(2,-e,m)%m) for e in range(1,h+1)]
    while 0 not in states:
        new={}
        for t,w in states.items():
            for e,u in multipliers:
                new.setdefault((1+u*t)%m,w+(e,))
        assert new.keys()!=states.keys() or 0 in new
        states=new
        sizes.append(len(states))
    return states[0]+(1,),sizes


def affine(a,w):
    E=C=0
    for e in w:
        C=a*C+(1<<E)
        E+=e
    return E,C


def witness(a,b,m,w,above):
    # Last odd output fixes the extra binary digit.
    E,C=affine(a,w)
    r=1<<(E+1)
    x=m*((2**E-b*C)*pow(m*a**len(w),-1,r)%r)
    # For negative sign, take a sufficiently large representative.
    if above and b<0:
        x+=m*r*(1+C)
    path=[x]
    for e in w:
        y=a*path[-1]+b
        assert y%(2**(e+1))==2**e
        path.append(y>>e)
    assert path[-1]%m==0
    assert all(y%m for y in path[1:-1])
    if above:
        assert min(path[1:])>x
    return path


def above_start(a,b,m):
    # For b=+1 use the most permissive bound x>=m. For b=-1
    # the multiplicative slope must exceed 1. Keep all viable prefixes.
    layer=[(0,0,())]
    counts=[]
    for k in range(1,30):
        new=[]
        for E,C,w in layer:
            c=a*C+2**E
            e=1
            while (2**(E+e)-a**k)*m < (c if b>0 else 0):
                if c%m==0:
                    return w+(e,),counts
                new.append((E+e,c,w+(e,)))
                e+=1
        counts.append(len(new))
        layer=new
    raise AssertionError


def lift_341(a):
    m=341
    # Chosen short exponents and final exponent give a unit denominator.
    w={3:[5,8,8,2],5:[6,2,8,1],7:[5,5,7,2]}[a]
    assert 2**10-1==3*m and order(m)==10
    out=[]
    for r in range(1,6):
        modulus=m**r
        if r>1:
            step=10*m**(r-2)
            for j in range(m):
                test=w[:]
                test[2]+=j*step
                c=sum(a**(3-i)*pow(2,sum(test[:i]),modulus) for i in range(4))
                if c%modulus==0:
                    w=test
                    break
            else:
                raise AssertionError
        c=sum(a**(3-i)*pow(2,sum(w[:i]),modulus) for i in range(4))
        assert c%modulus==0 and gcd(pow(2,sum(w),m)-a**4,m)==1
        out.append(dict(power=r,exponents=w[:]))
    return out


def four_cost(a,m):
    # Last exponent can be one. Scan triples in order of total cost.
    for E in range(4,200):
        for i in range(1,E-2):
            for j in range(1,E-1-i):
                k=E-1-i-j
                if (a**3+a*a*2**i+a*2**(i+j)+2**(E-1))%m==0:
                    return dict(E=E,word=[i,j,k,1])
    raise AssertionError


def short_costs(m,limit=20):
    # Least total with final exponent one, up to the cap.
    states={1:0}
    costs={}
    for k in range(2,11):
        nxt={}
        for z,cost in states.items():
            u=3*z
            for e in range(1,limit-cost):
                u=((u+m*(u%2))//2)%m
                r=(1+u)%m
                nxt[r]=min(nxt.get(r,limit),cost+e)
        states=nxt
        costs[k]=states[0]+1 if 0 in states else None
    return costs


def main():
    results={}
    for a,b in [(3,1),(3,-1),(5,1),(7,1)]:
        row={}
        for m in [55,275,341,8525]:
            if gcd(m,a)>1:
                continue
            w,sizes=shortest(a,m)
            u,counts=above_start(a,b,m)
            row[m]=dict(shortest=w,reachable_counts=sizes,example=witness(a,b,m,w,False),
                        above=u,prior_layer_sizes=counts,above_example=witness(a,b,m,u,True))
        results[f'{a}x{b:+}']=row
    controls=[]
    for a,b,x in [(3,1,1),(3,-1,5),(3,-1,17),(5,1,1),(5,1,13),(7,1,1)]:
        w=[]
        y=x
        while True:
            z=a*y+b
            e=(z&-z).bit_length()-1
            y=z>>e
            w.append(e)
            if y==x:
                break
            assert len(w)<100
        E,C=affine(a,w)
        D=2**E-a**len(w)
        assert x*D==b*C
        controls.append(dict(a=a,b=b,x=x,exponents=w,D=D,C=C))
    costs={m:short_costs(m) for m in (341,341**2)}
    for k in range(4,11):
        assert (costs[341][k] or 21)+10*k>=56
        assert (costs[341**2][k] or 21)+k>=22
    return dict(four={a:[four_cost(a,m) for m in (341,341**2)] for a in (3,5,7)},
                clock_cap_20=costs,controls=controls,results=results,lifts={a:lift_341(a) for a in [3,5,7]})


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(main(),indent=2))
