"""Exact unsigned changes of positive shortened Collatz orbits. Python 3.10+."""
import argparse
from fractions import Fraction as F
from typing import NamedTuple


class Cycle(NamedTuple):
    fingerprint: F
    minimum: F
    word: str  # one traversal, starting at the minimum


def positive(value):
    """Parse exact integers, decimal strings or fractions. Never round a float."""
    if isinstance(value, float):
        raise ValueError('use an exact fraction or a string')
    x = F(value)
    if x <= 0 or x.denominator % 2 == 0:
        raise ValueError('expected a positive rational with odd reduced denominator')
    return x


def step(x, q):
    """Advance the numerator of x/q. The odd denominator remains unchanged."""
    return (3*x+q)//2 if x % 2 else x//2


def word(bits):
    """Compute the cyclic fingerprint. Strip both rotation and repeated laps."""
    if not bits or set(bits)-{'0', '1'} or '1' not in bits:
        raise ValueError('expected a binary word with at least one odd step')
    D = (1 << len(bits))-3**bits.count('1')
    if D <= 0:
        raise ValueError('this word has no positive return')
    carry = 0
    for i, bit in enumerate(bits):
        if bit == '1':
            carry = 3*carry+(1 << i)
    start = F(carry, D)
    x, q = start.as_integer_ratio()
    m, position, gap = x, 0, None
    for i, bit in enumerate(bits):
        if x % 2 != int(bit):
            raise ArithmeticError('inconsistent parity')
        if x < m:
            m, position = x, i
        y = step(x, q)
        gap = abs(y-x) if gap is None else min(gap, abs(y-x))
        x = y
        if x == start.numerator:
            root = bits[:i+1]
            if root*(len(bits)//len(root)) != bits:
                raise ArithmeticError('inconsistent repetition')
            return Cycle(F(gap, q), F(m, q), root[position:]+root[:position])
    raise ArithmeticError('missing return')


def recover(delta, limit=10000):
    """Reject impossible fingerprints. A timeout alone never rules one out."""
    d = positive(delta)
    if limit < 1:
        raise ValueError('the step limit must be positive')
    minimum = d if d <= 1 else 2*d-1
    m, q = minimum.as_integer_ratio()
    if m % 2 == 0:
        raise ValueError('the proposed minimum has an even numerator')
    x = anchor = m
    bits = []
    # Brent checkpoints detect a different eventual cycle without a visited set.
    span, width = 0, 1
    for _ in range(limit):
        bits.append(str(x % 2))
        x = step(x, q)
        span += 1
        if x == m:
            return Cycle(d, minimum, ''.join(bits))
        if x < m:
            raise ValueError('the orbit drops below the proposed minimum')
        if x == anchor:
            raise ValueError('the orbit enters a cycle missing the proposed minimum')
        if span == width:
            anchor, span, width = x, 0, 2*width
    raise TimeoutError(f'undetermined after {limit} steps')


def pair(first, second):
    """All positive starts giving these consecutive unsigned gaps, in order."""
    d, e = positive(first), positive(second)
    a, q = d.as_integer_ratio()
    # The first edge either halved its start or rose by (start+1)/2.
    starts = []
    for x in (2*a-q, 2*a):
        if x > 0:
            y = step(x, q)
            if abs(step(y, q)-y)*e.denominator == e.numerator*q:
                starts.append(F(x, q))
    return tuple(starts)


def selftest():
    if not __debug__:
        raise SystemExit('enable assertions for selftest')
    seen = {}
    rooted = repeated = above = 0
    for n in range(2, 16):
        for i in range(1, 1 << n):
            if 3**i.bit_count() >= 1 << n:
                continue
            bits = format(i, f'0{n}b')
            cycle = word(bits)
            d, m, w = cycle
            r = (bits+bits).find(bits, 1)
            root = bits[:r]
            necklace = min(root[j:]+root[:j] for j in range(r))
            assert len(w) == r and w in root+root
            assert seen.setdefault(d, necklace) == necklace
            assert recover(d, r) == cycle
            assert d.denominator == m.denominator
            # Check the two-gap rule at this particular rotation.
            x, q = m.as_integer_ratio()
            for _ in range((w+w).find(root)):
                x = step(x, q)
            y = step(x, q)
            choices = pair(F(abs(x-y), q), F(abs(y-step(y,q)), q))
            assert choices == ((F(1), F(2)) if m == 1 else (F(x, q),))
            rooted += 1
            repeated += r < n
            above += d > 1
    assert len(set(seen.values())) == len(seen)
    assert (rooted, len(seen), above) == (54242,3899,10447)
    assert word('00011') == word('11000'*3) == Cycle(F(5,23), F(5,23), '11000')
    assert word('10100').fingerprint == F(7,23)
    w65 = '10111011010111110101101100111110001010111001110100111100110111100'
    sample = word(w65)
    assert sample.minimum == F(332041202393751125,763142958708379)
    assert sample.word == w65[50:]+w65[:50]
    assert recover(sample.fingerprint,65) == sample
    assert pair(14,21) == (F(27),) and pair(14,7) == (F(28),)
    assert pair(14,8) == () and pair(1,1) == (F(1),F(2))
    for value in (F(1,3), F(2,3), F(1,2), 2):
        try:
            recover(value)
        except ValueError:
            continue
        raise AssertionError(value)
    try:
        recover(1,1)
    except TimeoutError:
        pass
    else:
        raise AssertionError('a timeout must remain unresolved')
    print(f'{rooted} rooted words, {repeated} proper powers, {len(seen)} cycles, '
          f'{above} rooted words with fingerprint above 1')
    print('65-bit fingerprint', sample.fingerprint)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='cmd', required=True)
    sub.add_parser('word', help='analyze a cyclic parity word').add_argument('bits')
    back = sub.add_parser('recover', help='reconstruct a cycle from its least unsigned gap')
    back.add_argument('delta')
    back.add_argument('--limit', type=int, default=10000)
    obs = sub.add_parser('pair', help='recover starts from two unsigned gaps in order')
    obs.add_argument('first')
    obs.add_argument('second')
    sub.add_parser('selftest', help='run exact checks')
    args = parser.parse_args()
    try:
        if args.cmd == 'selftest':
            return selftest()
        if args.cmd == 'pair':
            found = pair(args.first, args.second)
            print('possible starts', ', '.join(map(str, found)) or 'none')
            return
        cycle = word(args.bits) if args.cmd == 'word' else recover(args.delta, args.limit)
        print('fingerprint', cycle.fingerprint)
        print('minimum', cycle.minimum)
        print('least period', len(cycle.word))
        print('canonical word', cycle.word)
    except (ValueError, ZeroDivisionError) as err:
        parser.error(str(err))
    except TimeoutError as err:
        parser.exit(3, f'{err}\n')


if __name__ == '__main__':
    main()
