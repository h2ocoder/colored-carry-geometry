"""Two-sided tests for a strip of odd Collatz words. Standard library, Python 3."""
import json

S, N = 181, 287
D = 2**N - 3**S
P = 30567337


def levels(i):
    if i == 0 or i == S:
        return [i*N//S]
    f = i*N//S
    return range(max(i, f-1), min(N-S+i, f+1)+1)


def count_paths(modulus):
    # Keep the endpoint sum and the running additive constant modulo modulus.
    states = {(0, 1 % modulus): 1}
    for i in range(1, S+1):
        nxt = {}
        for (k, c), count in states.items():
            for j in levels(i):
                if j > k:
                    v = (3*c+2**j) % modulus if i < S else c
                    nxt[j, v] = nxt.get((j, v), 0)+count
        states = nxt
    return {v: n for (_, v), n in states.items()}


def ternary_residues(digits):
    m = 3**digits
    states = {N: {0}}
    inv = pow(D, -1, m)
    for i in range(S-1, S-digits-1, -1):
        c = 3**(S-1-i)*inv % m
        states = {j: {(v+c*2**j) % m for k, vs in states.items() if k > j
                      for v in vs} for j in levels(i)}
    return set.union(*states.values())


def prefix_fit(u, q, bits):
    # Targeted evaluation of the affine sum. All later terms vanish
    # modulo twice the power at the latest chosen position.
    def visit(i, k, residual):
        for j in levels(i):
            if j <= k:
                continue
            if j >= bits:
                return residual % (1 << bits) == 0
            r = residual - q*3**(S-1-i)*2**j
            if r % (2 << j) == 0 and visit(i+1, j, r):
                return True
        return False
    return visit(0, -1, u*D)


def binary_fit(u, q, bits):
    # Independent check by direct iteration with only the known bits.
    j = 0
    for i in range(1, S+1):
        if j >= bits:
            return True
        if not u % 2:
            return False
        y = 3*u+q
        e = (y & -y).bit_length()-1
        if j+e >= bits:
            return max(levels(i)) >= bits
        j += e
        if j not in levels(i):
            return False
        u = y >> e
    raise AssertionError


def ternary_fit(u, q, digits):
    # Work backwards from u, checking integrality at every odd predecessor.
    states = {(N, u)}
    for i in range(S-1, S-digits-1, -1):
        states = {(j, (2**(k-j)*x-q)//3) for k, x in states for j in levels(i)
                  if j < k and (2**(k-j)*x-q) % 3 == 0}
        if not states:
            return False
    return True


def constant(fn):
    return sum(3**(S-1-i)*2**fn(levels(i)) for i in range(S))


def test(q, a, b):
    lo, hi = (q*constant(min)+D-1)//D, q*constant(max)//D
    us = set(range(lo, hi+1))  # include unreduced numerators as a stronger check
    def fit(p, n):
        if p == 2:
            return {u for u in us if prefix_fit(u, q, n)}
        residues = {(q*r) % p**n for r in ternary_residues(n)}
        return {u for u in us if u % p**n in residues}
    x, y = fit(2, a), fit(3, b)
    assert x == {u for u in us if binary_fit(u, q, a)}
    assert y == {u for u in us if ternary_fit(u, q, b)}
    assert x and y and not x & y
    less2, less3 = fit(2, a-1) & y, x & fit(3, b-1)
    assert less2 and less3
    return dict(q=q, interval=[lo, hi], a=a, b=b, binary=len(x), ternary=len(y),
                joint=len(x & y), one_less_bit=sorted(less2), one_less_trit=sorted(less3))


def block_bound():
    # Enumerate all length-96 floor increments at slope log_2(3).
    # Lower endpoint of each phase interval occurs at -j*log_2(3) mod 1.
    length = 96
    def floor_product(i):
        if i < 0:
            return -(3**(-i)).bit_length()
        return (3**i).bit_length()-1
    words = set()
    for j in range(length+1):
        words.add(tuple(floor_product(i-j+1)-floor_product(i-j)
                        for i in range(length)))
    assert len(words) == length+1
    def paths(word):
        counts = [1, 1, 1]
        for d in reversed(word):
            counts = [sum(counts[max(0, k+1-d):]) for k in range(3)]
        return max(counts)
    bound = max(map(paths, words))
    assert bound**7 < 3**(5*length)
    return dict(length=length, words=len(words), maximum=bound)


def main():
    assert D > 0 and D % 25 == 0 and D % 125 and D % P == 0
    large = D//25
    assert large % 2
    for j in range(3, P, 2):
        assert large % j
    counts = count_paths(25)
    assert len(counts) == 25
    tests = [test(1, 14, 9), test(5, 16, 14), test(25, 32, 13)]
    # Original 75 switches, modulo 64 and 27.
    c = sum(3**(S-1-i)*2**(i*N//S) for i in range(S))
    e = [(i+1)*N//S-i*N//S for i in range(S)]
    w = [3**(S-2-i)*2**(i*N//S+1) for i in range(S-1) if e[i:i+2] == [1, 2]]
    assert len(w) == 75
    m = 64*27
    r = {c*pow(D, -1, m) % m}
    for x in w:
        r |= {(y+x*pow(D, -1, m)) % m for y in r}
    lo, hi = (c+D-1)//D, (c+sum(w))//D
    survivors = {v: [u for u in range(lo, hi+1) if any((u-t) % v == 0 for t in r)]
                 for v in (64, 27, m)}
    assert survivors[64] and survivors[27] and not survivors[m]
    return dict(s=S, N=N, D=D, least_factor_after_25=P, block=block_bound(), strip_words=sum(counts.values()),
                strip_cancelling_25=counts[0], tests=tests,
                original=dict(interval=[lo, hi], residues=sorted(r), survivors=survivors))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(main(), indent=2))
