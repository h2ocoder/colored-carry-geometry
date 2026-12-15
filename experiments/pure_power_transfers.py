"""Self-contained integer certificates. Uses only the Python standard library."""
from collections import deque
from math import gcd, isqrt, prod
import json

Q = [31, 127, 709, 5381, 52711, 648391, 9737333, 174440041, 3657500101]
WORD = [2, 14, 17, 6, 59, 35, 20, 3]
BASE = 23258719757273216790227908985719042329707956292901611778247428131861821242797428
PERIOD = 89065540513603019341416223367329540479309282052078779346960872156812356563763200


def v2(n):
    assert n
    return (n & -n).bit_length()-1


def prime_count(n):
    # Eratosthenes on the distinct floor quotients of n. Before pass p
    # the survivors >1 are earlier primes and numbers with no factor <p.
    small = isqrt(n)
    values = [n//i for i in range(1, n//(small+1)+1)] + list(range(small, 0, -1))
    count = {v: v-1 for v in values}
    for p in range(2, small+1):
        before = count[p-1]
        if count[p] == before:
            continue
        square = p*p
        for v in values:
            if v < square:
                break
            count[v] -= count[v//p]-before
    return count[n]


def odd(x, a=3, b=1):
    z = a*x+b
    return z >> v2(z), v2(z)


def prefix_witness(prime, targets, steps, m, period):
    # At time i the state is (3^i p^m+C_i)/2^E.
    # Never materialize p^m. Compute the numerators modulo small powers.
    assert len(steps)+1 == len(targets)
    E = sum(steps)
    assert pow(prime, period, 1 << (E+2)) == (1 << (E+1))+1
    z = pow(prime, m, 1 << (E+1))
    for e in steps:
        z, observed = odd(z)
        assert observed == e
    assert z % 2
    rows = []
    for i, q in enumerate(targets, 1):
        mod = q*q
        lift = pow(prime, period, mod)
        assert lift % q == 1 and lift != 1
        x = pow(prime, m, mod)
        seen = []
        for t in range(1, len(targets)+1):
            x = (3*x+1) % mod
            if t <= len(steps):
                x = x*pow(2, -steps[t-1], mod) % mod
            if x % q == 0:
                seen.append(t)
                assert x != 0
        assert seen == [i], (q, seen)
        rows.append([i, q, (lift-1)//q])
    return dict(prime=prime, exponent=str(m), period=str(period),
                halvings_before_last=steps, power_of_two_precision=E+1,
                slot_prime_lift=rows)


def realize(target_powers, tail):
    # Set x_i/q_i == 1 mod q_i^k by prescribing the numerator modulo
    # q_i^(k+1). A unit lift also permits any other nonzero last digit.
    # The first digit of tail counts halvings into the last target slot.
    assert len(target_powers) == len(Q) and min(target_powers) > 0 and tail
    factors = []
    for i, (q, k) in enumerate(zip(Q, target_powers), 1):
        used = (WORD+tail)[:i]
        def err(t):
            mod = q**(k+1)
            x = pow(11, BASE+PERIOD*t, mod)
            for e in used:
                x = (3*x+1) * pow(2, -e, mod) % mod
            return (x-q**k) % mod
        t, height = 0, 1
        for _ in range(k):
            old = err(t)
            assert old % (height*q) == 0
            slope = (err(t+height)-old)//(height*q) % q
            t = t - (old//(height*q)*pow(slope, -1, q) % q) * height
            height *= q
        assert err(t) == 0
        factors.append((t % height, height))
    E = sum(WORD + tail)
    C = H = 0
    for e in WORD + tail:
        C = 3*C + (1 << H)
        H += e
    # Solve 3^s X+C == 2^E mod 2^(E+1), one exponent bit at a time.
    t = 0
    B = sum(WORD)+1
    for j in range(B, E+1):
        if (3**(len(WORD)+len(tail))*pow(11, BASE+PERIOD*t, 2 << j)+C-(1 << E)) & (1 << j):
            t += 1 << (j-B)
    factors.append((t, 1 << sum(tail)))
    t, height = 0, 1
    for value, mod in factors:
        t += (value-t)*pow(height, -1, mod) % mod * height
        height *= mod
    m = BASE+PERIOD*t
    x = pow(11, m, 1 << (E+1))
    for e in WORD + tail:
        x, observed = odd(x)
        assert observed == e
    for i, (q, k) in enumerate(zip(Q, target_powers), 1):
        mod = q**(k+1)
        x = pow(11, m, mod)
        for e in (WORD+tail)[:i]:
            x = (3*x+1)*pow(2, -e, mod) % mod
        assert x == q**k
    # Independent replay using a single modulus for all odd targets
    # and the full binary word. After each exact division the modulus
    # loses only powers of two. No undesired cross-visits are allowed.
    joint = (1 << (E+1))*prod(q**(k+1) for q,k in zip(Q,target_powers))
    for exponent in (m, m+PERIOD*height):
        y = pow(11, exponent, joint)
        for pos, e in enumerate(WORD+tail, 1):
            y, observed = odd(y)
            assert observed == e
            if pos <= len(Q):
                for slot, (q,k) in enumerate(zip(Q,target_powers), 1):
                    if slot == pos:
                        assert y % (q**(k+1)) == q**k
                    else:
                        assert y % q
    return dict(exponent=str(m), period=str(PERIOD*height), powers=target_powers,
                halving_counts=WORD+tail)


def steering_example(p, a, b, M, target, tail, growing=False):
    # Shortened prefix length D. A fixed exponent residue determines
    # both the first D input parities and the odd modulus M.
    # Small demo moduli only. Use Euler's theorem.
    L = sum(gcd(j, M) == 1 for j in range(1, M))
    if L % 2:
        L *= 2
    D = v2(pow(p, L, 1 << (v2(p*p-1)+v2(L)+1))-1)
    def path(x, length):
        w = []
        for _ in range(length):
            w.append(x % 2)
            x = (a*x+b)//2 if x % 2 else x//2
        return w
    m0 = 0
    if growing:
        assert a == 3 and b == 1 and p % 4 == 3
        d = v2(p+1)
        wanted = [1]*d+[0]+[1]*(D-d-1)
        m0 = next(m for m in range(1, L, 2) if path(pow(p, m, 1 << D), D) == wanted)
    word = path(pow(p, m0, 1 << D), D)
    r = pow(p, m0 or L, M)
    for bit in word:
        r = ((a*r+b) if bit else r)*pow(2, -1, M) % M
    blocks = [(1,), (1, 2)] if growing else [(1,), (2,)]
    todo, seen = deque([(r, [])]), {r}
    while todo:
        x, connector = todo.popleft()
        if x == target:
            break
        for block in blocks:
            y = x
            for e in block:
                y = (a*y+b) * pow(2, -e, M) % M
            if y not in seen:
                todo.append((y, connector+list(block)))
                seen.add(y)
    else:
        raise AssertionError('Unreachable')
    steps = connector+tail
    for e in steps:
        word += [1]+[0]*(e-1)
    word.append(1)
    m = m0 or L
    for j in range(D, len(word)):
        if path(pow(p, m, 2 << j), j+1)[-1] != word[j]:
            m += L << (j-D)
    assert path(pow(p, m, 1 << len(word)), len(word)) == word
    r = pow(p, m, M)
    for bit in word[:len(word)-sum(tail)-1]:
        r = ((a*r+b) if bit else r)*pow(2, -1, M) % M
    assert r == target
    if growing:
        assert all(3**sum(word[:i]) > 2**i for i in range(1, len(word)))
    return dict(rule=[a,b], base=p, start_exponent=str(m), modulus=M,
                target=target, connector=connector, past_bits=word[:D],
                requested_halvings=tail, growing=growing)


def main():
    for k, q in zip([11]+Q, Q):
        assert all(q % j for j in range(2, isqrt(q)+1))
        assert prime_count(q) == k
    x = 11**388
    y, e = odd(x)
    z, f = odd(y)
    assert e == 2 and f == 4 and y % 31 == z % 127 == 0
    assert y % 31**2 and z % 127**2
    assert [i for i in range(630) if (3*pow(11,i,31)+1)%31 == 0 and
            (9*pow(11,i,127)+7)%127 == 0] == [388]
    assert all(11**j % 31 != 1 for j in range(1, 30)) and pow(11,30,31)==1
    assert all(11**j % 127 != 1 for j in range(1, 63)) and pow(11,63,127)==1
    p = 631
    assert all(p % j for j in range(2, isqrt(p)+1))
    other = [4663, 44879, 543967]
    for k, q in zip([p]+other, other):
        assert all(q % j for j in range(2, isqrt(q)+1)) and prime_count(q) == k
    return dict(small_example=[388, e, f, y%31**2, z%127**2],
                direct=prefix_witness(11, Q, WORD, BASE, PERIOD),
                different_chain=prefix_witness(631, other, [2,2], 145639946189984, 18968206476996),
                high=realize(list(range(2,11)), [3,1,2,5,1,4]),
                steering=[steering_example(13,a,b,11*17,43,[2,1,4]) for a,b in ((3,1),(3,-1),(5,1),(7,1))]+
                         [steering_example(7,3,1,13*17,23,[1,1,1],True)])


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(main(),indent=2))
