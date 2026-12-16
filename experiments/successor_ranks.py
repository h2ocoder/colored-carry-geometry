"""Exact checks of prime-rank coincidences and two root contractions."""
from math import gcd, prod


def ranks(limit):
    # Smallest prime factors, 1-based prime indices, R(n).
    spf = [0]*(limit+1)
    rank = {}
    R = [0, 1]
    for p in range(2,limit+1):
        if not spf[p]:
            rank[p] = len(rank)+1
            for j in range(p,limit+1,p):
                if not spf[j]:
                    spf[j] = p
        t = spf[p]
        R.append(rank[t]*R[p//t])

    def children(n):
        result = []
        while n>1:
            p = spf[n]
            result.append(rank[p])
            n //= p
        return result

    return R, children


def main():
    R, children = ranks(3*10000+1)
    for n in range(1,len(R)):
        assert R[n] == prod(children(n))
        pooled = sorted(j for i in children(n) for j in children(i))
        assert pooled == children(R[n])
    equal = [(n,R[n]) for n in range(1,10001) if R[n]==R[n+1]]
    assert equal == [(1,1),(1881,160),(3621,280),(5185,378),(5425,396),
                     (6398,352),(7594,528),(7846,544)]
    assert children(1881)==[2,2,5,8] and children(1882)==[1,160]
    assert children(160)==[1,1,1,1,1,3]
    print("successors through 10000",equal)
    hits = []
    for n in range(1,2000,2):
        z = 3*n+1
        y = z//(z & -z)
        assert R[z]==R[y] and gcd(n,y)==1
        if R[n]==R[y]:
            hits.append((n,y,R[n]))
    assert hits == [(1,1,1),(9,7,4),(225,169,36),(817,613,112),
                    (1291,1937,210),(1305,979,120),(1641,1231,202),
                    (1865,1399,222)]
    print("odd transitions below 2000",hits)
    assert [R[n] for n in (345,346,1036,259)]==[54,40,48,48]
    assert gcd(R[345],R[346])==2 and gcd(R[345],R[1036])==6


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    main()
