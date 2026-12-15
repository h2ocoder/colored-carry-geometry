"""Exact finite certificates for infinitely many exponents of p^m.

Run with Python 3.9+ and assertions enabled, from the repository root:
    python3 experiments/sparse_power_descent.py

A decision uses T(x) = x/2 for even x, (3x+1)/2 for odd x.
Signed weight <= w allows sums of <= w terms +/-2^b, b >= 0. Collect
repetitions, then replace the lowest adjacent pair by one term if the
signs differ, or by -s*2^b + s*2^(b+2) if both signs are s. Collect any
new repetitions upward. The lowest adjacency moves up, the weight never
increases, and the largest bit is bounded by floor(log2(m))+w-1 because
even maximal cancellation of w-1 distinct lower terms leaves 2^(top-w+1).
Hence it suffices to enumerate nonadjacent signed representations.

An exponent need not fit in a machine word. The fixed precision below
bounds the number of parity decisions checked at a node, not the size of
the exponents covered. A failed check raises instead of pruning a branch.
"""
import json

PRECISION = 560
MODULUS = 1 << PRECISION
BLOCK = 10
MASK = (1 << BLOCK) - 1


def thresholds():
    # need[j] is the least s with 3^s >= 2^j. Exact integer comparisons.
    need = [0]
    s = 0
    for j in range(1, PRECISION+1):
        if 3**s < 1 << j:
            s += 1
        need.append(s)
    return need


NEED = thresholds()


def block_tables():
    # For x = 2^BLOCK*q+r the parities within one block depend only
    # on r, and its output is 3^s*q + T^BLOCK(r). Test for an interior
    # crossing by precomputing how many earlier ones each residue needs.
    assert PRECISION % BLOCK == 0
    data = []
    for r in range(1 << BLOCK):
        x, s, cumulative = r, 0, []
        for _ in range(BLOCK):
            if x & 1:
                x = 3*x + 1
                s += 1
            x >>= 1
            cumulative.append(s)
        data.append((s, 3**s, x, cumulative))
    requirements = []
    for j in range(0, PRECISION, BLOCK):
        minima = [max(NEED[j+i]-ones for i, ones in enumerate(row[3], 1))
                  for row in data]
        requirements.append((j, minima))
    return data, requirements


TABLE, REQUIREMENTS = block_tables()


def crossing(x):
    # First j with 3^(number of odd inputs) < 2^j.
    s = 0
    for j, required in REQUIREMENTS:
        r = x & MASK
        count, scale, tail, cumulative = TABLE[r]
        if s < required[r]:
            for i, ones in enumerate(cumulative, 1):
                if s+ones < NEED[j+i]:
                    return j+i
            raise AssertionError('block table error')
        x = scale*(x >> BLOCK) + tail
        s += count
    raise AssertionError('raise PRECISION to resolve this prefix')


def check_witness(p, digits, t):
    # Independent replay of a maximizing positive exponent. A signed
    # entry +/-k means +/-2^(k-1), avoiding the ambiguity of signed zero.
    assert all(abs(b)-abs(a) >= 2 for a, b in zip(digits, digits[1:]))
    m = sum((1 if k > 0 else -1) << (abs(k)-1) for k in digits)
    assert m > 0
    x = pow(p, m, 1 << t)
    multiplier, constant = 1, 0
    for j in range(t):
        if x & 1:
            multiplier *= 3
            constant = 3*constant + (1 << j)
            x = 3*x+1
        x >>= 1
        assert (multiplier < (2 << j)) == (j+1 == t)
    assert constant < 3**t
    if m < t:
        assert constant < ((1 << t)-multiplier)*p**m
    return str(m)


def certificate(p, limit):
    assert p >= 3 and p % 4 == 3 and limit >= 2
    d = ((p*p-1) & -(p*p-1)).bit_length()-1
    pos = [p % MODULUS]
    neg = [pow(p, -1, MODULUS)]
    for _ in range(1, PRECISION):
        pos.append(pos[-1]**2 % MODULUS)
        neg.append(neg[-1]**2 % MODULUS)

    # The top sign gives the sign of each nonzero partial exponent r.
    # Its value p^r modulo 2^PRECISION is meaningful for either sign.
    nodes = [0]*limit
    longest = [0]*limit
    witness = []
    small_checks = 0

    def visit(digits, r, x):
        nonlocal small_checks
        w = len(digits)
        b0 = abs(digits[-1])-1
        t = crossing(x)
        nodes[w-1] += 1
        longest[w-1] = max(longest[w-1], t)
        # A positive partial exponent is itself one of the starts.
        # The affine constant at t is <3^t. If r>=t the slope crossing
        # forces a strict drop. Otherwise verify the value directly.
        if 0 < r < t:
            small_checks += 1
            y = start = p**r
            for _ in range(t):
                y = (3*y+1)//2 if y & 1 else y//2
            assert y < start
        if r > 0 and (not witness or t > witness[0]):
            witness[:] = [t, digits]
        if w == limit:
            assert r > 0
            return

        # If the next occupied bit is b then v2(m-r)=b and the exact
        # shared decision count is d+b-1. Every positive completion has
        # m >= 2^(b-1) by nonadjacency. For b above the cutoff, both
        # d+b-1 >= t and m >= t hold, hence the drop occurs at time t.
        cutoff = max(t-d, (t-1).bit_length())
        if t > witness[0]:
            # A negative node can realize its bound by a single final
            # positive digit in the skipped range.
            assert r < 0
            witness[:] = [t, digits + (max(b0+2, cutoff+1)+1,)]
        for b in range(b0+2, cutoff+1):
            visit(digits + (b+1,), r+(1 << b), (x*pos[b]) % MODULUS)
            if w+1 < limit:
                visit(digits + (-b-1,), r-(1 << b), (x*neg[b]) % MODULUS)

    # Even m always drop by step 2, since p^m = 1 mod 4.
    visit((1,), 1, pos[0])
    visit((-1,), -1, neg[0])
    t, digits = witness
    assert t == max(longest) and len(digits) <= limit
    winner = check_witness(p, digits, t)
    return dict(base=p, signed_weight_limit=limit, nodes_by_weight=nodes,
                max_crossing_by_weight=longest, small_value_checks=small_checks,
                sharp_uniform_maximum=t, attaining_exponent=winner,
                signed_terms=[('+' if k > 0 else '-')+'2^'+str(abs(k)-1)
                              for k in digits])


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    tests = [(3, 6), (7, 6), (11, 6), (19, 6)]
    print(json.dumps([certificate(p,w) for p,w in tests], indent=2))
