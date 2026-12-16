"""Universal paired survival using affine sets modulo powers of two."""


def good(length, factor):
    # At start, factor=4 asks for final slope >4 and every prefix >1.
    # Later, factor=1 asks for final slope >1 and every prefix >=1/4.
    U = 1 << length
    power = 1
    while power <= factor*U:
        power *= 3
    out = []
    for x in range(U):
        y, v = x, 1
        for i in range(1, length+1):
            if y & 1:
                v *= 3
                y = 3*y+1
            y //= 2
            if (v <= 1<<i if factor == 4 else 4*v < 1<<i):
                break
        else:
            if v == power:
                out.append(x)
    return out


def check():
    V, bad = 4, {1}
    for length in (7,9,12,15,17):
        U = 1<<length
        A = good(length,4)
        S = set(A)
        bad = {u for r in bad for u in range(r,U,V)
               if not any((u*x)%U in S for x in A)}
        V = U
        print('initial',length,len(A),len(bad))
    assert not bad
    V, bad = 2, {(1,0),(1,1)}
    for length in (9,11,12):
        U = 1<<length
        A = good(length,1)
        S = set(A)
        bad = {(u,d) for r,c in bad
               for u in range(r,U,V) for d in range(c,U,V)
               if not any((u*x+d)%U in S for x in A)}
        V = U
        print('continuation',length,len(A),len(bad))
    assert not bad


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    check()
