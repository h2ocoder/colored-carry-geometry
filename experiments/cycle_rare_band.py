"""Arithmetic certificate for research/Cycle-rare-band.md. Python 3.10+."""
from cycle_four_band import P, Q, L, W, o, params, upper


def cube_bound(num, den):
    """Return an integer U with U**3 > num/den."""
    lo, hi = 0, 1 << (((num//den).bit_length()+2)//3)
    while hi-lo > 1:
        u = (lo+hi)//2
        if den*u**3 > num:
            hi = u
        else:
            lo = u
    assert den*hi**3 > num
    return hi


def bound(cap, n):
    b, _ = params(n)   # verifies the separation witnesses
    h = (4*cap + (1 << L(n))-1) >> L(n)
    assert 0 < b < n and n+b <= 20000
    assert 1 <= h <= 10**6 and 123*cap <= 31*h*(1 << L(n))
    j = o(b)+1-b
    i = b-j
    assert i >= 0 and j >= 0
    size = cube_bound(W(n)**2 * 8**i * 27**j, 3**i * 7**j)
    z = 5849-10*(n+b+1)
    assert z > 0
    return (h+n+b)*size*10000//z, n, b, h


def main():
    assert 10000*P > 5849*Q
    cap = 1 << 813
    for k in range(1, 101):
        bits = cap.bit_length()
        n0 = (bits-bits.bit_length()+4)*10000//27095
        s, n, b, h = min(bound(cap, n) for n in range(n0-3, n0+4))
        if k == 1 or s < 1 << 105:
            print('Iteration', k, 'n,b,H', n,b,h,'odd period upper bound', s)
        if s < 1 << 105:
            return
        assert s < 1 << 400
        new = upper(s)
        assert 0 < new < cap
        cap = new
    raise AssertionError("insufficient decrease")


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    main()
