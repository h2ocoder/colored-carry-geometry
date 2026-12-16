"""Independent exact checks. Run python test_inverse_rules.py with Python 3.10+.

Only inverse_rules.py is required. The reference paths below use integer
doubling and division, without the compiler, ternary trie or floor formulas.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product

import inverse_rules as ir


def allowed(m, word, proper=True):
    if m <= 0 or m % 3 == 0:
        return False
    x = m
    for c in word:
        if c == 'D':
            x *= 2
        else:
            x, rem = divmod(2*x-1, 3)
            if rem or x % 3 == 0:
                return False
        if proper and x <= m:
            return False
    return True


def direct(m, d):
    paths, stack = set(), [(m, '')]
    while stack:
        x, w = stack.pop()
        if len(w) == d:
            paths.add(w)
            continue
        stack.append((2*x, w+'D'))
        a, rem = divmod(2*x-1, 3)
        if not rem and a % 3 and a > m:
            stack.append((a, w+'O'))
    return paths


def words(d):
    return [''.join(w) for i in range(d+1) for w in product('DO', repeat=i)]


def check_compiler():
    n = 0
    for w in words(8):
        rule = ir.compile_word(w)
        assert rule.r == w.count('O')
        for m in range(-1, 3**(rule.r+1)+3):
            for proper in (False, True):
                assert rule.accepts(m, proper) == allowed(m, w, proper), (m, w)
                n += 1
    print('Predicate comparisons', n)
    count = 0
    for r in range(1, 6):
        for a in range(3**(r+1)):
            if not a % 3:
                continue
            got = list(ir.copies(r, a, 5))
            assert len(set(got)) == len(got) == 5
            for w in got:
                rule = ir.compile_word(w)
                assert rule.r == r and rule.address == a
                # Test the three lifts by actual inverse arithmetic above 1.
                for m in range(a % 3**r + 3**(r+1), 2*3**(r+1), 3**r):
                    assert allowed(m, w) == (m % 3**(r+1) != a)
                count += 1
    print('Constructed words', count)


def check_intersections():
    # For length <= 5 strict comparisons stabilize above 3^5. One joint
    # period 4*3^6 beyond that suffices, even for impossible collections.
    domain = range(3, 3**5+4*3**6+4, 4)
    pool = words(5)
    hits = {w: {m for m in domain if allowed(m, w)} for w in pool}
    count = 0
    for size in range(4):
        for chosen in combinations_with_replacement(pool, size):
            rules = [ir.compile_word(w) for w in chosen]
            candidates = set.intersection(*(hits[w] for w in chosen)) if chosen else (
                {m for m in domain if m % 3})
            least = min(candidates, default=None)
            assert ir.common_target(rules) == least, chosen
            cap = least if least is not None else 43
            assert ir.common_target(rules, cap) == least
            assert ir.common_target(rules, cap-1) is None
            count += 1
    family = ['DODDDD', 'DDDODD', 'DDDDDO']
    assert ir.inspect(family+['DDDDDD'])['minimal_conflict'] == family
    assert all(ir.inspect(pair)['least_common_target'] for pair in combinations(family, 2))
    print('Common-target families, each with two cap checks', count)


def check_scores():
    oracle = {(b+c, a+c, a+b): [a,b,c] for a,b,c in product(range(9), repeat=3)}
    count = 0
    for scores in product(range(9), repeat=3):
        try:
            got = ir.solve_scores(scores)
        except ValueError:
            assert scores not in oracle
        else:
            assert got == oracle[scores]
            count += 1
    print('Realizable triples out of 729', count)


def brute_conflicts(names, winners):
    out = []
    for n in range(1, len(names)+1):
        for c in combinations(names, n):
            s = frozenset(c)
            if not any(s <= f for f in winners) and not any(f <= s for f in out):
                out.append(s)
    return set(out)


def check_design():
    alphabet = 'ABCD'
    faces = [frozenset(c) for n in range(1,5) for c in combinations(alphabet, n)]
    examples = []
    for n in range(1,7):
        for family in combinations(faces, n):
            if all(not (a < b or b < a) for a,b in combinations(family, 2)):
                examples.append(family)
    assert len(examples) == 166
    examples += [['ABC', 'ABD', 'ACD', 'BCD', 'AB', 'ABC'],
                 ['BCDE', 'ACDE', 'ABDE', 'ABCE', 'ABCD']]
    count = 0
    for family in examples:
        requested = set(map(frozenset, family))
        maximal = {s for s in requested if not any(s < t for t in requested)}
        result = ir.design([''.join(sorted(f)) for f in family])
        groups = result['groups']
        paths = [w for group in groups.values() for w in group]
        assert len(set(paths)) == len(paths)
        assert set(groups) == set.union(*(set(s) for s in maximal))
        assert all(len(w) == result['word_length'] and
                   w.count('O') == result['odd_steps'] for w in paths)
        h = result['leaf_modulus']
        labels = result['winners_by_residue']
        assert set(labels) == set(range(1,h,3))
        assert set(map(frozenset, labels.values())) == maximal
        for a, label in labels.items():
            m = next(y for y in range(a, a+4*h, h) if y % 4 == 3)
            scores = {g: sum(allowed(m,w) for w in group) for g,group in groups.items()}
            assert max(scores.values()) == result['maximum_per_group'] == 2
            assert {g for g,v in scores.items() if v == 2} == set(label)
            count += 1
        assert set(map(frozenset, result['minimal_conflicts'])) == brute_conflicts(
            sorted(groups), maximal)
    print('Selected families and leaf checks', len(examples), count)


def check_report(d, a, q, reveal, rows):
    # Each row is a large integer target and its actual set of paths.
    report = ir.branch_report(d, a, q, reveal)
    cols = 3**reveal
    joint = [0]*cols
    counts = []
    paths = set()
    for m, ws in rows:
        paths.update(ws)
        col = ((m-a)//3**q) % cols
        counts.append((col, Counter(w.find('O')+1 for w in ws)))
        joint[col] = max(joint[col], len(ws))
    assert len(paths) == report['path_predicates']
    groups = sorted({w.index('O')+1 for w in paths if 'O' in w})
    caps = {i: [max(z[i] for c,z in counts if c==j) for j in range(cols)] for i in groups}
    assert caps == report['first_O_by_column']
    assert joint == report['joint_by_column']
    assert report['independent'] == 1+sum(max(row) for row in caps.values())
    assert report['shared_column_only'] == 1+max(
        sum(caps[i][j] for i in groups) for j in range(cols))
    witness = report['witness']
    assert witness % 4 == 3 and witness % 3**q == a
    assert len(direct(witness, d)) == report['exact_joint'] == max(joint)
    winners = [{i for i in groups if z[i] == max(caps[i])} for _,z in counts]
    expected = brute_conflicts(groups, winners)
    assert set(map(frozenset,report['minimal_conflicts'])) == expected
    return Counter(map(len, expected))


def check_branches():
    # Every prefix carry at length i is <= 3^i-2^i. Above 3^d all
    # strict decisions hence stabilize for each word. The denominator
    # 3^r must be < 2^d, so one extra ternary digit handles unit tests.
    census = [0,0,0,0,1,5,7,12,22,35,62]
    tested, totals = 0, Counter()
    for d, pairs in enumerate(census, 1):
        h = 3
        while h < 2**d:
            h *= 3
        start = 4*(3**d//4+1)+3
        rows = [(m, direct(m,d)) for m in range(start, start+4*h, 4) if m%3]
        # Use one representative per unit class with m = 3 mod 4.
        assert len(rows) == 2*h//3 and all(m%4 == 3 for m,_ in rows)
        assert len({m%h for m,_ in rows}) == len(rows)
        aggregate = Counter()
        q = 1
        while 3**q < h:
            boxes = {}
            for m, ws in rows:
                boxes.setdefault(m % 3**q, []).append((m,ws))
            for a, bucket in boxes.items():
                aggregate += check_report(d, a, q, 1, bucket)
                tested += 1
            q += 1
        assert aggregate == Counter({2:pairs,3:int(d==10)}), (d, aggregate)
        totals += aggregate
    print('Natural group reports through d=11, pairs, triples', tested,totals[2],totals[3])
    for d, a, q in [(8,5,2),(10,4,2),(17,4,6)]:
        h = 3**q
        start = a+4*h*3**d
        rows = [(m,direct(m,d)) for m in range(start, start+4*h*243,h) if m%4==3]
        for reveal in (0,1,2,3):
            check_report(d, a, q, reveal, rows)
    print('Additional reports at depths 8, 10, 17', 12)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    check_compiler()
    check_intersections()
    check_scores()
    check_design()
    check_branches()
