"""Check attainability of the two pairs surviving D/167, using integer arithmetic."""
from gap_lattice import bounds, box, carry, gap_boxes
from rotation_gap import decode


def single_pair(x0, x1, y0, y1, a, b, m):
    assert box(x0, x1, y0, y1, a, b, m) == 1
    while x0 < x1:
        mid = (x0+x1)//2
        if box(x0, mid, y0, y1, a, b, m):
            x1 = mid
        else:
            x0 = mid+1
    y = y0+(a*x0+b-y0)%m
    assert y <= y1 < y+m
    return x0,y


def main():
    if not __debug__: raise SystemExit('Enable assertions')
    n,s,l,k,g,h = 1539,971,216,136,552,555
    R = tuple((i+1)*k//l-i*k//l for i in range(l))
    D = 2**n-3**s
    m,rem = divmod(D,167)
    assert rem == 0
    survivors = [(u,v,z) for u,v,z in gap_boxes(R,R,g,h,s,m) if z]
    assert survivors == [(338,361,1),(364,335,1)]
    inv = pow(2**(2*l+g),-1,m)
    for u,v,z in survivors:
        a = -inv*2**l*3**(k+v)%m
        b = -inv*carry(R)*(3**(u+k+v)+2**(l+g)*3**v)%m
        x,y = single_pair(*bounds(g,u),*bounds(h,v),a,b,m)
        whole = 3**(u+k+v)*carry(R)+2**l*3**(k+v)*x+2**(l+g)*3**v*carry(R)+2**(2*l+g)*y
        assert whole % m == 0
        p,q = decode(x,g,u), decode(y,h,v)
        print('split',u,v,'bit lengths',x.bit_length(),y.bit_length(),
              'decodable',p is not None,q is not None,'whole mod 167',whole%167)
        assert p is None and q is None
        assert whole%167 == (73 if u==338 else 51)


if __name__=='__main__':
    main()
