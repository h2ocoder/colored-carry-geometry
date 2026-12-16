"""Finite phase-cell proof for research/Cycle-phase-pair.md."""
from fractions import Fraction as F
from functools import lru_cache
from math import gcd
from cycle_product_band import P, Q, log_bounds, one_sided


def preliminary():
    # Exact interval for beta and the rotation by -1/beta.
    a, b = log_bounds(5, 600)
    c, d = log_bounds(3, 600)
    assert P*d < Q*a < Q*b < (P+1)*c
    assert gcd(190537, 111457) == 1
    for den in (P, P+1):
        assert abs(F(Q,den)-F(190537,111457)) < F(4,10**12)
    err = F(2, 1 << 71)
    assert 111457*(F(4,10**12)+err) < F(1,10**6)
    assert F(1,111457)+F(2,10**6) < F(1,50000)
    assert 128*(F(Q,P*(P+1))+err) < F(10**6,P)
    # Reciprocal average from 665 consecutive phases.
    assert gcd(389,665) == 1 and 665*P > 389*Q
    assert 664*(F(P+1,Q)-F(389,665)+F(1,1<<72)) < F(1,10000)
    assert 693*(1 << 600) < 2000*c
    assert F(10001,10000)*(F(500,693)+F(1,1330))*F(1000,2079) < F(348,1000)
    # Control the conversion from phase width to integer height.
    assert 4*b*1000 < 812*(1 << 600)


@lru_cache(None)
def threshold(num, den, err):
    """First positive d with abs(num*d-den*k) <= err for some integer k."""
    x, y, e, f = num, den, 1, 0
    assert min(x,y) > err > 0
    while y > err:
        u = x//y
        x, y = y, x-u*y
        e, f = f, e+u*f
    assert 0 <= e < f and x > err >= y and e*y+f*x == den
    return f


def words(length, odd):
    # length is the number of blocks. Each has one or two odd decisions.
    assert length <= odd <= 2*length
    return 2**(2*length-odd)*3**(odd-length)


@lru_cache(None)
def templates(n, b, j):
    """Interior arcs with rational endpoints, in units 1/P."""
    a = n-b
    assert 0 < b < n <= 128 and 0 < b+j < n+j <= 128
    cuts = sorted([(i*Q) % P for i in range(-n-j,b+1)]+[P])
    out = []
    bounds = {}
    for start, end in zip(cuts, cuts[1:]):
        lo, hi = start+10**6, end-10**6
        width = hi-lo
        if 50000*width <= P:
            continue
        # S(i) = ceil(i/beta-theta) throughout the trimmed cell.
        def S(i):
            return -((lo-i*Q)//P)
        r, v, w = S(-a)-S(-n-j), -S(-a), S(b)
        counts = r, v, w
        if counts not in bounds:
            R, V, W = words(b+j,r), words(a,v), words(b,w)
            saving = 2**(15*(2*(b+j)-r))*3**(20*(r-b-j))
            # Integer threshold for the entropy comparison below.
            bounds[counts] = ((Q*50000)**84 * W**54 * V**60 * R**54) // saving
        out.append((width, hi, r, v, w, bounds[counts]))
    return out


def certified(cap, lower):
    """Look for one contradiction cell. All successful tests are exact."""
    pivot = cap.bit_length()*P//(P+Q)
    for n in range(max(6,pivot-4),min(127,pivot+4)):
        for b in range(n//2-1,min(n,n//2+6)):
            a = n-b
            for j in (0,-1,1,-2,2):
                if b+j <= 0:
                    continue
                for full, hi, r, v, w, rhs in templates(n,b,j):
                    # The largest width preserving separation.
                    error = (15*a << (a+v))//16
                    limit = threshold(1 << (n+v+w), 3**(v+r), error)
                    num = 812*cap*(2*P+hi)
                    den = 2000*P*P
                    width = min(full, ((limit << (b+w))*den-1)//num)
                    # Smaller widths can help if they lower either multiplicity.
                    for _ in range(4):
                        if width*50000 <= P:
                            break
                        height = lower*(50000*width-P)
                        if 84*height.bit_length() < rhs.bit_length():
                            break
                        diameter = width*num//den
                        D = diameter >> (b+w)
                        assert D < limit
                        T = 1+diameter//3**(v+r)
                        U = 1+(2*D)//3**v
                        # Height^84 > rhs*(TU)^30, including the omitted
                        # fractional part in rhs by rounding it up.
                        if height**84 > (rhs+1)*(T*U)**30:
                            return True
                        if T*U == 1:
                            break
                        next_t = (T-1)*3**(v+r)
                        next_u = (((U-1)*3**v+1)//2) << (b+w)
                        width = (max(next_t,next_u)*den-1)//num
    return False


def check():
    preliminary()
    candidates = []
    cases = passes = periods = 0
    next_b = 1
    for A, B, end, hi in one_sided():
        assert B == next_b and gcd(A,B) == 1
        next_b = end
        lo = B
        while lo < end and lo <= 1 << 130:
            top = min(end-1, 2*lo-1, 1 << 130)
            # Exclude all errors k above a small cutoff at once.
            for cutoff in (0, 1, 2, 4, 8, 16, 32, 64):
                cap = 1+int(F(348*B,1000*(A-B*hi+F(cutoff,top))))
                if cap <= 1 << 71 or certified(cap,lo):
                    break
            else:
                raise AssertionError("increase cutoff")
            cases += 1
            if cutoff:
                passes += 1
            for k in range(cutoff):
                first = lo+(-k*pow(A,-1,B)-lo) % B
                for s in range(first,top+1,B):
                    periods += 1
                    p = (A*s+k)//B
                    assert p*B == A*s+k
                    cap = 1+int(F(348*s,1000*(p-s*hi)))
                    if cap > 1 << 71 and not certified(cap,s):
                        candidates.append((s,p+s,cap))
            lo = top+1
    assert next_b > 1 << 130
    assert (cases, passes, periods) == (273, 26, 60)
    assert len(candidates) == len({s for s, _, _ in candidates}) == 31
    print('s,N,strict_upper_bound_on_m')
    for s, N, cap in sorted(candidates):
        assert s < 1 << 76
        print(s,N,cap,sep=',')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()

