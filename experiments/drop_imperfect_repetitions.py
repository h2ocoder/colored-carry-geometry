"""Exact tests for Drop-imperfect-repetitions.md. Python 3.10+, no packages."""
from fractions import Fraction as F
from itertools import product
from math import comb, gcd, isqrt, lcm


def affine(word):
    v, c = 1, 0
    for i, bit in enumerate(word):
        if bit == '1':
            v *= 3
            c = 3*c + (1 << i)
    return 1 << len(word), v, c


def length(r):
    """Largest L with (L+1)(L+2)/2 <= r."""
    L = (isqrt(8*r + 1)-3)//2
    assert comb(L+2, 2) <= r < comb(L+3, 2)
    return L


def insert(basis, row):
    """Add one row of a rational matrix, using exact integer elimination."""
    row = list(row)
    for i in range(len(row)):
        pivot = row[i]
        if pivot == 0:
            continue
        if i not in basis:
            basis[i] = row
            return True
        q = basis[i]
        row = [q[i]*a-pivot*b for a, b in zip(row, q)]
        g = gcd(*row)
        if g:
            row = [a//g for a in row]
    return False


def annihilator(signal, L, values):
    """Find a small primitive integer combination by a nonzero minor."""
    basis = {}
    chosen = []
    # Echelonize the rows with appended standard basis coordinates.
    # The extra data track the integer operations on the chosen rows.
    for i in range(len(signal)-L+1):
        coeff = [F(0)]*len(chosen)+[F(1)]
        row = [F(1)] + [F(z) for z in signal[i:i+L]]
        for j in sorted(basis):
            prior, weights = basis[j]
            t = row[j]
            row = [x-t*y for x, y in zip(row, prior)]
            for k, weight in enumerate(weights):
                coeff[k] -= t*weight
        j = next((j for j, x in enumerate(row) if x), None)
        if j is not None:
            t = row[j]
            basis[j] = ([x/t for x in row], [x/t for x in coeff])
            chosen.append(i)
            continue
        den = lcm(*(z.denominator for z in coeff))
        w = [int(z*den) for z in coeff]
        g = gcd(*w)
        w = [z//g for z in w]
        indices = chosen+[i]
        if sum(c*values[j] for c, j in zip(w, indices)):
            return indices, w
    raise AssertionError("No nonzero minor")


def verify_minor(signal, L, values, U, V, H=1):
    indices, weights = annihilator(signal, L, values)
    q = len(indices)-1
    assert 1 <= q <= L+1 and sum(weights) == 0
    assert all(w*w*4**(q-1) <= q**q*H**(2*q-2) for w in weights)
    assert all(sum(w*signal[i+j] for i, w in zip(indices, weights)) == 0
               for j in range(L))
    z = [sum(w*values[i+j] for i, w in zip(indices, weights))
         for j in range(L+1)]
    assert z[0] and all(U*y == V*x for x, y in zip(z, z[1:]))
    assert z[0] % U**L == 0 and z[-1] % V**L == 0
    width = values[-1]-values[0]
    assert width**2*(q+1)**2*q**q*H**(2*q-2) >= V**(2*L)*4**q
    return q


def finite_signals():
    """Every two-symbol list through length 12, then all ternary lists of length 10."""
    checked = 0
    for m, first, last in [(2, 3, 12), (3, 10, 10)]:
        for r in range(first, last+1):
            L = 1
            while comb(L+1+m, m) <= r:
                L += 1
            U, V = 8, 9
            h = U**r
            for seq in product(range(m), repeat=r):
                values = [h]
                for e in seq:
                    num = V*values[-1]+h*(5+2*e)
                    assert num % U == 0
                    values.append(num//U)
                # Rank increase on appending the vector of boundary values.
                base, augmented = {}, {}
                for i in range(r-L+1):
                    row = (1,)+seq[i:i+L]
                    insert(base, row)
                    insert(augmented, row+(values[i],))
                assert len(augmented) == len(base)+1
                if checked % 1013 == 0:
                    verify_minor(seq, L, values, U, V, m-1)
                checked += 1
    assert checked == 67233
    print(f"Finite signal tests: {checked:,}")


def return_path(words):
    """Boundaries scaled by T. One common denominator suffices."""
    r = len(words)
    d = words[0].count("1")
    k = len(words[0])
    U, V = 2**k, 3**d
    assert all(len(w) == k and w.count("1") == d for w in words)
    assert U < V and V**r < 2*U**r
    word = "11"+"".join(words)+"11000"
    u, v, c = affine(word)
    T = u-v
    assert T > 0
    h = T//gcd(c, T)
    v0 = 9*c+5*T
    assert v0 % 4 == 0
    states = [v0//4]
    offsets = [affine(w)[2] for w in words]
    for b in offsets:
        num = V*states[-1]+b*T
        assert num % U == 0 and num//U > states[-1]
        states.append(num//U)
    assert 9*states[-1]+5*T == 32*c
    assert states[-1]-states[0] < states[0]
    assert all(gcd(x, T) == T//h for x in states)
    return [x//(T//h) for x in states], offsets, h


def schedule(r):
    """A segment of an order-eight binary de Bruijn sequence."""
    word = '0'*8
    seen = {word}
    while len(word) < r:
        trial = word[-7:]+'1'
        if trial in seen:
            trial = word[-7:]+'0'
        assert trial not in seen
        seen.add(trial)
        word += trial[-1]
    return tuple(int(b) for b in word)


def switched_example():
    A = "11"+("11"+"110"*4+"11000")*34+"11000"
    assert len(A) == 653 and A.count("1") == 412
    p = A.index("10")
    B = A[:p]+"01"+A[p+2:]
    signal = schedule(145)
    assert len(set(signal[i:i+8] for i in range(138))) == 138
    states, _, h = return_path([(A, B)[j] for j in signal])
    L = length(len(signal))
    assert L == 15
    q = verify_minor(signal, L, states, 2**653, 3**412)
    assert h == (2**94692-3**59744)//5 and h.bit_length() == 94678
    print(f"Two choices: L={L}, minor rank={q}, denominator bits={h.bit_length()}")


def sliding_example():
    r, d, k = 145, 412, 653
    base = "110"*r+"1"*122+"0"*96
    words = []
    for j in range(r):
        i = 3*j+1
        assert base[i:i+2] == "10"
        words.append(base[:i]+"01"+base[i+2:])
    assert len(set(words)) == r
    states, offsets, h = return_path(words)
    C = affine(base)[2]
    assert all(9*(b-C) == 8*(a-C) for a, b in zip(offsets, offsets[1:]))
    delta = [b-a for a, b in zip(states, states[1:])]
    z = [9*b-8*a for a, b in zip(delta, delta[1:])]
    assert min(z) > 0
    assert all((1 << k)*b == 3**d*a for a, b in zip(z, z[1:]))
    assert z[0] % 2**((r-2)*k) == 0
    assert z[-1] % 3**((r-2)*d) == 0
    assert 9*(states[-1]-states[0]) > z[-1]
    assert h**5 > 2**(4*(7+r*k))
    print(f"Moving swap: distinct blocks={r}, denominator bits={h.bit_length()}")


def size_checks():
    assert 3**2 > 2**3 and 3 < 2**2
    assert comb(9, 2) < 2**6  # r < binom(L+3,2) < 2^L from L=6.
    # Growth in d of 20 log2 d is below 1 at d>=64.
    assert 65**20 < 2*64**20
    assert 64*(2*6-3) > 2*(1+20*(6+6))
    # The sliding bound at d=64,r=33, and the two monotone increments.
    assert 4+64*33 < 2**12
    assert (3*33-55)*64 > 10*(7+20*12)
    assert 34**20 < 2*33**20 and 3*64 > 10
    # For s=400,N=634, ln(2^N/3^s) >= 1-3^s/2^N.
    assert 400*2**634 < 3*(2**634-3**400)*2**14
    assert 12*(2*6-3) > 2*(1+14)
    assert 5*(30*12*3//2-12-1-14) > 4*634


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    size_checks()
    finite_signals()
    switched_example()
    sliding_example()
