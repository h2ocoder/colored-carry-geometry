"""Independently replay the verbose output from sparse_primes.cpp.

Run from the repository root with Python 3.9+ and assertions enabled.
See research/Prime-classes.md for the complete reproduction commands.
This is a witness and consistency check. The uniform upper bound uses
the exhaustive C++ recursion, including its mathematically pruned tails.
"""
import hashlib
import json
from pathlib import Path
import sys

if __package__:
    from .sparse_prime_survey import primes_below
else:
    from sparse_prime_survey import primes_below


def parse(line):
    tokens = line.split()
    assert tokens[0:7:2] == ['base', 'maximum', 'exponent', 'signed_terms']
    p, t, m = map(int, tokens[1:6:2])
    a, b = tokens.index('nodes'), tokens.index('maxima')
    weight = b-a-1
    terms = tokens[7:a]
    nodes = list(map(int, tokens[a+1:b]))
    maxima = list(map(int, tokens[b+1:b+1+weight]))
    assert tokens[-2] == 'small' and len(tokens) == b+weight+3
    assert t == max(maxima) and 0 < len(terms) <= weight
    assert all(s.startswith(('+2^', '-2^')) for s in terms)
    bits = [int(s[3:]) for s in terms]
    assert all(b-a >= 2 for a, b in zip(bits, bits[1:]))
    assert m == sum((1 if s[0] == '+' else -1) << bit
                    for s, bit in zip(terms, bits))
    assert m > 0
    x, slope, const = pow(p, m, 1 << t), 1, 0
    for i in range(t):
        if x & 1:
            x = 3*x+1
            slope *= 3
            const = 3*const+(1 << i)
        x >>= 1
        assert (slope < (2 << i)) == (i == t-1)
    assert const < 3**t
    if m < t:
        assert const < ((1 << t)-slope)*p**m
    return dict(base=p, signed_weight_limit=weight, nodes_by_weight=nodes,
                max_crossing_by_weight=maxima, small_value_checks=int(tokens[-1]),
                sharp_uniform_maximum=t, attaining_exponent=str(m), signed_terms=terms)


def verify(filename):
    root = Path(__file__).resolve().parent
    survey = json.loads((root/'sparse_prime_survey_results.json').read_text())
    small = json.loads((root/'sparse_power_descent_results.json').read_text())
    lines = Path(filename).read_text().splitlines()
    primes = primes_below(10000)
    active = [p for p in primes if p % 4 == 3]
    rows = [parse(line) for line in lines[:len(active)]]
    assert [row['base'] for row in rows] == active
    weight = rows[0]['signed_weight_limit']
    assert weight in (4, 6) and all(r['signed_weight_limit'] == weight for r in rows)
    digest = hashlib.sha256()
    for record in rows:
        token = json.dumps(record, sort_keys=True, separators=(',', ':'))
        digest.update((token+'\n').encode('ascii'))
    if weight == 4:
        assert digest.hexdigest() == survey['individual_certificates_sha256']
    else:
        assert rows[:4] == small
    total = [sum(column) for column in zip(*(r['nodes_by_weight'] for r in rows))]
    maxima = [max(column) for column in zip(*(r['max_crossing_by_weight'] for r in rows))]
    checks = sum(r['small_value_checks'] for r in rows)
    tail = lines[len(active):]
    assert tail[0].split()[:8] == ['bound_exclusive', '10000', 'prime_bases',
                                   str(len(primes)), 'bases_3_mod_4', str(len(rows)),
                                   'signed_weight', str(weight)]
    assert list(map(int, tail[1].split()[1:])) == total
    assert list(map(int, tail[2].split()[1:])) == maxima
    assert list(map(int, tail[3].split()[1:4:2])) == [sum(total), checks]
    assert int(tail[4].split()[1]) == max(maxima)
    assert [parse(line) for line in tail[5:]] == [
        r for r in rows if r['sharp_uniform_maximum'] == max(maxima)]
    print(f'Verified {len(rows)} witnesses at weight {weight}. SHA-256 {digest.hexdigest()}')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    verify(sys.argv[1])
