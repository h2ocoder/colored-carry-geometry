"""Rational height certificates for a critical scalar word, using integer powers."""
import json


def digits():
    # r = 3^floor(i*log_3(2)), p = 2^i before the base digit at i.
    i = 0
    p = r = 1
    while True:
        if i and i & (i-1) == 0:
            yield 1
            yield 1
        p *= 2
        bit = int(3*r <= p)
        r *= 3**bit
        assert r <= p < 3*r
        yield bit
        i += 1


def certificate(bits, t):
    L = 2**(t-1)-1
    start = 2**t+2*(t+1)
    assert bits[start-2:start] == [1, 1]
    # Find equal length-L windows with different next digits if possible.
    code, seen, matches = 0, {}, []
    for bit in bits[start:start+L]:
        code = (code << 1) + bit
    mask = 2**L-1
    for j in range(start, start+L+2):
        if code in seen:
            i = seen[code]
            matches.append((i, j))
            if bits[i+L] != bits[j+L]:
                break
        seen[code] = j
        code = ((code << 1) & mask) + bits[j+L]
    assert matches
    i, j = matches[-1]
    depth = L
    while bits[i+depth] == bits[j+depth]:
        depth += 1
    assert bits[i:i+depth] == bits[j:j+depth]
    # Directly check the start multipliers M and affine numerators (q=1).
    A, carry, power = 1, 0, 1
    for pos, bit in enumerate(bits[:j+1]):
        if pos in (i, j):
            assert A*4**(t+1) <= power*9**(t+1) and carry < 13*A
        A, carry, power = A*3**bit, carry*3**bit + power*bit, 2*power
    # Use L, even if agreement continued across more inserted bits.
    exponent = L+2*(t+1)-(28*9**(t+1)-1).bit_length()
    assert 2**exponent * 28*9**(t+1) <= 2**L*4**(t+1)
    # Verify the modular obstruction on an actual integral representative.
    # Its initial residue is -carry/3^s mod 2^precision.
    precision = j+depth+1
    for bit in bits[j+1:precision]:
        A, carry, power = A*3**bit, carry*3**bit + power*bit, 2*power
    x = (-carry*pow(A, -1, power)) % power
    x = min((x, x-power), key=abs)
    assert abs(x) >= 2**exponent
    z = x
    for pos, bit in enumerate(bits[:precision]):
        if pos == i:
            first = z
        if pos == j:
            assert (first-z) % 2**(depth+1) == 2**depth
        assert z % 2 == bit
        z = (3*z+1)//2 if bit else z//2
    return dict(t=t, L=L, i=i, j=j, match=depth, precision=precision,
                lower_height_power_of_two=exponent, integral_height_bits=abs(x).bit_length())


if __name__ == '__main__':
    stream = digits()
    bits = [next(stream) for _ in range(50000)]
    print(json.dumps([certificate(bits, t) for t in range(6, 14)], indent=2))
