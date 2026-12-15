"""Reproduce the finite prime survey for infinite families of exponents.

From the repository root run with Python 3.9+ and assertions enabled:
    python3 experiments/sparse_prime_survey.py

The proof and recursion are in sparse_power_descent.py. Its signed weight
bound counts terms +/-2^b, with no bound on the nonnegative indices b.
Each individual witness is checked by independent one-step replay there.
All primes 3 mod 4 in a range are checked. The other prime bases drop in
one step (2) or two steps (1 mod 4), for every positive exponent.
"""
from hashlib import sha256
from math import isqrt
import json

if __package__:
    from . import sparse_power_descent as sparse
else:
    import sparse_power_descent as sparse


def primes_below(bound):
    return [p for p in range(2, bound)
            if all(p % j for j in range(2, isqrt(p)+1))]


def survey(bound, weight):
    primes = primes_below(bound)
    active = [p for p in primes if p % 4 == 3]
    assert primes[0] == 2
    assert 1+sum(p % 4 == 1 for p in primes)+len(active) == len(primes)
    counts = [0]*weight
    maxima = [0]*weight
    records = []
    digest = sha256()
    checked_small = 0
    for p in active:
        record = sparse.certificate(p, weight)
        records.append(record)
        checked_small += record['small_value_checks']
        counts = [a+b for a, b in zip(counts, record['nodes_by_weight'])]
        maxima = [max(a,b) for a, b in zip(maxima, record['max_crossing_by_weight'])]
        # Hash the complete ordered list, one compact sorted JSON object per line.
        line = json.dumps(record, sort_keys=True, separators=(',', ':'))
        digest.update((line+'\n').encode('ascii'))
    top = max(maxima)
    assert top == max(r['sharp_uniform_maximum'] for r in records)
    witnesses = [dict(base=r['base'], exponent=r['attaining_exponent'],
                      terms=r['signed_terms'])
                 for r in records if r['sharp_uniform_maximum'] == top]
    return dict(primes_below=bound, number_of_primes=len(primes),
                bases_3_mod_4=len(active), signed_weight_limit=weight,
                parity_precision=sparse.PRECISION,
                nodes_by_weight=counts, total_nodes=sum(counts),
                max_crossing_by_weight=maxima,
                small_value_checks=checked_small, sharp_uniform_maximum=top,
                maximizing_bases_and_witnesses=witnesses,
                individual_certificates_sha256=digest.hexdigest())


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    print(json.dumps(survey(10000, 4), indent=2))
