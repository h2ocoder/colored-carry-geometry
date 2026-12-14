"""Finite audits for the two clocks, parity barriers and capped windows."""
from collections import Counter
from math import comb
import json
from residue_operator import T

if not __debug__:
    raise RuntimeError("Assertions must be enabled")


def barrier(i,d,t):
    """d=J-i, ceiling of 4 log2(1+min(t,i-t)) by bit length."""
    extra = (d+3)//4
    if t == i:
        return 1+extra
    return 6+extra+((1+min(t,i-t))**4-1).bit_length()


def survives(t,s,b,D=None):
    return 3**s << (b+1) > 2**t and (D is None or 3**s < 2**(t+D))


def count_words(i,d,D=None):
    """Exact integer count. If D is supplied, replace the moving lower
    barrier by the lower edge of a constant-width strip and add its top."""
    row = {0:1}
    for t in range(1,i+1):
        b = barrier(i,d,t) if D is None else D
        new = Counter()
        for s,n in row.items():
            for j in (s,s+1):
                if survives(t,j,b,D):
                    new[j] += n
        row = new
    return sum(row.values())


def direct_words():
    comparisons = 0
    for i in range(1,14):
        for d,D in ((0,None),(3,None),(0,1),(0,3)):
            n = 0
            for mask in range(2**i):
                if all(survives(t,(mask%(2**t)).bit_count(),
                                barrier(i,d,t) if D is None else D,D)
                       for t in range(1,i+1)):
                    n += 1
            comparisons += 2**i
            assert count_words(i,d,D) == n
    return comparisons


def witness(n,H,K,returns):
    x, values, stamps = n, [n], [0]
    for _ in range(K):
        x = T(x)
        values.append(x)
        while returns and x>H:
            assert len(values)<2000
            x = T(x)
            values.append(x)
        stamps.append(len(values)-1)
    return values,stamps


def packing(J,K,returns):
    """For each distinct endpoint pick one witness. Check the charging map
    at every small level, both clocks, and with a tighter test barrier."""
    H = 2**J
    chosen = {}
    for x in range(1,H+1):
        a,b = witness(x,H,K,returns)
        chosen[a[-1]] = a,b
    paths = list(chosen.values())
    for v in range(K+1):
        assert len({a[b[v]] for a,b in paths}) == len(paths)
    events = Counter()
    waiting = 0
    for i in range(1,J+1):
        for tight in (False,True):
            r = K-i
            tagged = [set() for t in range(i+1)]
            heavy = set()
            total = 0
            for p,(a,b) in enumerate(paths):
                inverse = {n:k for k,n in enumerate(b)}
                for v in range(r+1):
                    u = b[v]
                    if a[u]>2**i:
                        continue
                    total += 1
                    shifts = [i]+list(range(1,i))
                    for t in shifts:
                        j = 1 if tight else barrier(i,J-i,t)
                        if a[u+t]<<j <= 2**i:
                            w = inverse[u+t]
                            assert v < w <= v+t <= r+i
                            assert (p,w) not in tagged[t]
                            tagged[t].add((p,w))
                            waiting += int(w < v+t)
                            events['terminal' if t==i else 'intermediate'] += 1
                            break
                    else:
                        word = 0
                        for t in range(1,i+1):
                            word += (a[u+t-1]%2) << (t-1)
                            j = 1 if tight else barrier(i,J-i,t)
                            assert survives(t,word.bit_count(),j)
                        assert (v,word) not in heavy
                        heavy.add((v,word))
                        events['word'] += 1
            assert total == sum(map(len,tagged)) + len(heavy)
            if not tight:
                assert len(heavy)<=(r+1)*count_words(i,J-i)
    return dict(J=J,K=K,returns=returns,rank=len(paths),charged=dict(events),
                shorter_visit_shifts=waiting)


def confined():
    """Realize different binary cylinders in several odd progression classes."""
    rows = []
    for J,B,q in ((144,32,9),(256,48,27),(512,64,81),(1024,96,729)):
        a = (q-1).bit_length()
        assert B >= 32 and 8*a <= B and J >= 4*B
        L = J-B-a
        # At each step impose 2^(-B/4) <= 3^s/2^t <= 2^(B/4).
        paths = {0: (1,[])}
        for t in range(1,L+1):
            out = {}
            for count,(mass,bits) in paths.items():
                for bit in (0,1):
                    u = count+bit
                    if (3**u << (B//4)) < (1<<t) or 3**u > (1<<(t+B//4)):
                        continue
                    n,seq = out.get(u,(0,bits+[bit]))
                    out[u] = (n+mass,seq)
            paths = out
        examples = 0
        for _,bits in paths.values():
            # Build the required dyadic class by lifting one digit at a time.
            seed = z = 0
            p = 1
            for i,b in enumerate(bits):
                if z%2 != b:
                    seed += 2**i
                    z += p
                assert z%2 == b
                z = T(z)
                if b:
                    p *= 3
            for r in (0,1,q//2,q-1):
                lo = 2**(J-B)
                y = seed + 2**L*((r-seed)*pow(2**L,-1,q)%q)
                x = lo + (y-lo)%(2**L*q)
                assert lo <= x < 2*lo and x%q == r
                for i in range(J+1):
                    assert 2**(J-3*B)<x<=2**J
                    if i<L:
                        assert x%2 == bits[i]
                    x = T(x)
                examples += 1
        rows.append(dict(J=J,B=B,q=q,length=L,
                         legal_words=sum(n for n,_ in paths.values()),traces=examples))
    return rows


def bands():
    out = []
    for i in [32,128,512,2048]:
        n = count_words(i,0)
        terminal = sum(comb(i,s) for s in range(i+1) if survives(i,s,1))
        assert n <= terminal
        # Store exact integer ratios rounded down, not fitted exponents.
        out.append(dict(length=i, terminal_bits=terminal.bit_length(),
                        moving_per_million=10**6*n//terminal,
                        strip_bits={D:count_words(i,0,D).bit_length() for D in (2,4,8)}))
    return out


if __name__ == '__main__':
    print(json.dumps(dict(exhaustive=direct_words(),bands=bands(),confined=confined(),
        packs=[packing(j,k,returns) for j,k in [(8,8),(12,12),(12,24),(14,32)]
               for returns in (False,True)]),indent=2))
