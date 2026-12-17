"""Replay the 16 December inventory. Python 3.10+. No network or saved outputs.

Default: small independent examples. --full also runs the pinned program list
with assertions enabled. C++17 and GMP development libraries required for full.
"""
import argparse
from collections import Counter
from fractions import Fraction
from functools import cache
import json
from math import isqrt
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
# Programs in acef2744..55292a6f. Keep explicit so new files don't change scope.
BRANCH = """
decode_collisions decode_density decode_entropy decode_excursions
decode_neighbors decode_ternary denominator_83 denominator_phase
denominator_switch drop_branch_budget drop_branch_weight
drop_convergent_branch drop_factor_ladder drop_factor_mergers
drop_factor_pairs drop_factor_prefix drop_factor_swaps drop_factor_triangle
drop_first_appearances drop_first_gap drop_index_square drop_joint_rank
drop_local_survival drop_middle_interval drop_offset_support drop_phase_lock
drop_phase_moduli drop_polynomial_line drop_polynomial_primes
drop_prime_common_landing drop_prime_phase drop_prime_returns
drop_prime_switches drop_prime_tree drop_pruned_lifts drop_rank_sieve
drop_reset_height drop_reset_transfer drop_reset_witness drop_stride_chains
drop_switch_lifts drop_uncapped_lifts drop_weighted_rank
drop_weighted_windows four_witness gaps_combinatorial gaps_dense gaps_many
gaps_obstruction gaps_signed prime_tree_edges prime_tree_geometry
rank_cyclotomic_converse rank_cyclotomic_mask rank_exterior_checks
rank_loss_spacing rank_packet rank_rational_bridges successor_balanced
successor_cancellation successor_edits successor_lattice successor_phase
successor_rank_loss successor_ranks successor_steps successor_width
""".split()
SUPPORT = """
colored_carry_experiments drop_elementary_period drop_landing_tree
drop_overlap_avoidance drop_prime_indices drop_spine_crt drop_spine_primes
drop_spine_spacing matula_orbits prime_index_carries prime_index_meetings
prime_parent_modes
""".split()
CPP = ('drop_index_returns', 'successor_prime_steps', 'successor_unrestricted',
       'denominator_full')


def trace(x, threshold):
    """Shortened steps through the first value at most threshold."""
    s = k = 0
    while x > threshold:
        if k >= 10000:
            raise RuntimeError("sample trace did not reach its threshold")
        if x % 2:
            x = 3*x+1
            s += 1
        x //= 2
        k += 1
    return x, k, s


def drop(x):
    y, k, s = trace(x, x-1)
    return y, k+s


def iterate(x, n):
    for _ in range(n):
        x = (3*x+1)//2 if x % 2 else x//2
    return x


def product(a, b):
    result = Counter()
    for (i,j), c in a.items():
        for (k,l), d in b.items():
            result[i+k,j+l] += c*d
    return result


def examples():
    # One-based indexing. Compute polynomials coefficient by coefficient.
    limit = 50000
    flags = bytearray([1])*(limit+1)
    for v in range(2,isqrt(limit)+1):
        if flags[v]:
            for m in range(v*v,limit+1,v):
                flags[m] = 0
    primes = [0]+[n for n in range(2,limit+1) if flags[n]]
    index = {v:i for i,v in enumerate(primes) if i}
    X, Y = Counter({(1,0):1}), Counter({(0,1):1})

    @cache
    def shape(n):
        if n == 1:
            return 0, 0, Counter({(0,0):1})
        if n in index:
            e, d, f = shape(index[n])
            return e+1, d+1, X if n == 2 else f+Y
        p = next(p for p in primes[1:] if n%p == 0)
        e, d, f = shape(p)
        u, v, g = shape(n//p)
        return e+u, max(d,v), product(f,g)

    assert primes[23] == 83 and 2**12-3**7 == 23*83
    assert iterate(23,5) == 20
    assert iterate(83,5) == primes[20] == iterate(27,5) == 71
    assert iterate(27,14) == primes[27] == 103
    assert iterate(345,10) == 83
    assert [(n,primes[n]) for n in range(2,607)
            if trace(primes[n],n) == (n,59,36)] == [(20,71),(23,83)]
    assert 2**59 < 4*3**36 and 48*4*607+52*210 < 210*607
    print('Index square and (59,36) returns verified at 20 and 23')

    # One full binary period of the (k,s)=(12,7) families.
    starts = []
    for x in range(3,4097,2):
        y, k, s = trace(x,x-1)
        if (k,s) == (12,7):
            starts.append((x,y,x-y))
    assert len(starts) == 30
    assert [(i,x,y,g) for i,(x,y,g) in enumerate(starts,1) if g%23 == 0] == [
        (8,1087,581,506)]
    assert not any(g%83 == 0 for _,_,g in starts)
    print('Length 19: gap divisible by 23 in slot 8 only, by 83 in no slot')

    base = shape(345)[2]
    assert shape(1245)[2] == base + product(Y,shape(15)[2])
    for x, edges, height, y, h in [(345,10,3,259,3),(575,11,3,410,16),
                                   (759,11,4,641,8),(1245,11,4,934,3)]:
        assert shape(x)[:2] == (edges,height) and drop(x) == (y,h)
    q = 9
    for j in range(1,5):
        q = primes[q]
        assert shape(q)[2] == product(X+Y,X+Y)+Counter({(0,1):j})
        assert shape(15*q)[:2] == (9+j,2+j)
        assert drop(15*q)[1] == (3,3,3,8)[j-1]
    assert q == 3001
    assert 345-drop(345)[0] == 555-drop(555)[0] == 86
    print('Factor swaps, four polynomial increments and equal gap 86 verified')

    for c in (501439237,548014405,598346053):
        a = -c * pow(3**21,-1,2**34) % 2**34
        b, r = divmod(3**21*a+c,2**34)
        assert not r and b < a
        for p in (23,83):
            assert trace(p*a,p*a-1) == (p*b,34,21)
    # For each odd residue the indicated prefix forces a first drop. Check
    # all proper prefix slopes, so larger representatives cannot drop early.
    for a in range(1,32,2):
        p = 23 if a%4 == 3 or a%16 == 5 else (83 if a%16 == 1 or a == 9 else 431)
        x = p*a
        y,k,s = trace(x,x-1)
        assert k <= 5 and s+k <= 8 and y%p and 2**k > 3**s
        for t in range(1,k):
            u = sum(iterate(x,j)%2 for j in range(t))
            assert 3**u > 2**t
    print('Three 55-operation offsets and 16 odd cofactor obstructions verified')

    for n, hits in [(22,True),(166,False),(15766,True)]:
        delta = shape(n+1)[2].copy()
        delta.subtract(shape(n)[2])
        assert delta == Counter({(0,1):1,(0,2):1,(1,1):-1})
        assert (drop(n+1)[0] == 2*drop(n//2)[0]) == hits
    print('Same polynomial displacement, doubled landing True / False / True')

    w = (1,)*17+(2,)*24
    x = m = 2*(1-Fraction(3,4)**24)/(1-Fraction(3**41,2**65))-1
    assert 1 < m < 175 and m.denominator > 1
    for a in w:
        x = (3*x+1)/2**a
        assert x >= m and x.numerator%2 and x.denominator%2
    assert x == m
    assert max(max(Counter(sum((w+w)[i:i+r]) for i in range(41)).values())
               for r in range(1,41)) == 24
    print('Dense rational control verified, minimum', m)


def run_full():
    assert len(set(BRANCH)) == 67 and len(set(SUPPORT)) == 12
    assert set(BRANCH).isdisjoint(SUPPORT)
    cmd = [sys.executable,'-B']
    for name in BRANCH+SUPPORT:
        print('Running', name, flush=True)
        args = ['--large'] if name == 'drop_first_gap' else []
        result = subprocess.run(cmd+[str(HERE/(name+'.py'))]+args,
                                cwd=HERE.parent, check=True, stdout=subprocess.PIPE)
        if name in ('colored_carry_experiments','prime_index_meetings',
                    'prime_index_carries','prime_parent_modes','matula_orbits'):
            ref = name.removesuffix('_experiments')+'_results.json'
            got, expected = json.loads(result.stdout), json.loads((HERE/ref).read_bytes())
            if name == 'matula_orbits':
                # Floating-point phase samples can differ across libm versions.
                assert got.pop('samples')['prime_start_edge_counts'] == (
                    expected.pop('samples')['prime_start_edge_counts'])
            assert got == expected, name
        else:
            sys.stdout.buffer.write(result.stdout)
            sys.stdout.flush()
    with tempfile.TemporaryDirectory() as tmp:
        for name in CPP:
            print('Compiling and running', name, flush=True)
            binary = str(Path(tmp)/name)
            extra, data = [], None
            if name == 'denominator_full':
                extra = ['-lgmpxx','-lgmp']
                data = subprocess.check_output(cmd+[str(HERE/'denominator_switch.py'),
                                                    '--gmp-input'],cwd=HERE.parent)
            subprocess.run(['g++','-std=c++17','-O3',str(HERE/(name+'.cpp')),
                            '-o',binary]+extra, check=True)
            subprocess.run([binary], input=data, cwd=HERE.parent, check=True)
    print('Full replay passed for 67 branch Python programs, 12 earlier ones and 4 C++ programs')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--full', action='store_true', help='also run the full preset')
    options = parser.parse_args()
    examples()
    if options.full:
        run_full()
