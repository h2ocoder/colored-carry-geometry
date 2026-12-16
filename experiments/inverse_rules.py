"""Generate, compose and inspect inverse Collatz rules (Python 3.10+).

python inverse_rules.py inspect DODDDD DDDODD DDDDDO
python inverse_rules.py realize 2 7 --copies 3
python inverse_rules.py branches 8 5 2
python inverse_rules.py branches 10 4 2 --reveal 2
python inverse_rules.py design ABC ABD ACD BCD

D doubles and O undoes an odd SHORTENED step. Read words from the target.
A proper path has every earlier state strictly above the target. A unit
means an integer coprime to three. All commands emit JSON.
"""
import argparse
from dataclasses import dataclass
import json


@dataclass(frozen=True)
class Rule:
    r: int                    # number of O steps
    address: int              # forbidden lift modulo 3**(r+1)
    floor: int | None         # minimum for strict comparisons, None if impossible

    def accepts(self, m, proper=True):
        h = 3**self.r
        delta = m-self.address
        return (m > 0 and delta % h == 0 and delta % (3*h) != 0
                and (not proper or (self.floor is not None and m >= self.floor)))

    def summary(self):
        h = 3**self.r
        return dict(odd_steps=self.r, base=self.address % h, modulus=h,
                    forbidden=self.address, forbidden_modulus=3*h,
                    strict_floor=self.floor)


def compile_word(word):
    """The arithmetic state reads right to left. The floor reads left to right."""
    r, a, modulus = 0, 0, 3
    for c in reversed(word):
        if c == 'O':
            r += 1
            modulus *= 3
            a = 1+3*a
        elif c != 'D':
            raise ValueError('Use D or O in reverse traversal order')
        a = (a+(a % 2)*modulus)//2
    p, q, b, floor = 1, 1, 0, 1
    for c in word:
        p, b = p*2, b*2
        if c == 'O':
            b += q
            q *= 3
        if p <= q:
            floor = None
            break
        floor = max(floor, b//(p-q)+1)
    return Rule(r, a, floor)


def common_target(rules, cap=None):
    """Least common m = 3 mod 4 for strict paths, or None."""
    rules = list(rules)
    if any(rule.floor is None for rule in rules):
        return None
    floor = max([3] + [rule.floor for rule in rules])
    pivot = max(rules, key=lambda w: w.r, default=Rule(0, 0, 1))
    h = 3**pivot.r
    modulus = 3*h
    feasible = []
    for digit in range(3):
        m = pivot.address % h + h*digit
        m += modulus*((3-m)*pow(modulus, -1, 4) % 4)
        m += max(0, (floor-m+4*modulus-1)//(4*modulus))*4*modulus
        if (cap is None or m <= cap) and m % 3 and all(w.accepts(m) for w in rules):
            feasible.append(m)
    return min(feasible, default=None)


def inspect(words, cap=None):
    words = list(words)
    rules = list(map(compile_word, words))
    m = common_target(rules, cap)
    core = []
    if m is None:
        core = list(range(len(words)))
        for i in reversed(range(len(words))):
            rest = [j for j in core if j != i]
            if common_target([rules[j] for j in rest], cap) is None:
                core = rest
    return dict(rules=[dict(word=w, **rule.summary()) for w, rule in zip(words, rules)],
                target_cap=cap, least_common_target=m,
                minimal_conflict=[words[i] for i in core])


def copies(r, address, count, batches=None):
    """Different words for one address. All gaps >=2. Right-pad with D."""
    if r < 1 or address % 3 == 0 or count < 1:
        raise ValueError('Need positive r and count, and an address prime to 3')
    if batches is None:
        batches = 1
        while batches*(2*batches)**(r-1) < count:
            batches += 1
    if batches < 1 or batches*(2*batches)**(r-1) < count:
        raise ValueError('Too few exponent choices')
    limit = 6*batches+1
    for index in range(count):
        a = address % 3**(r+1)
        code, pieces = index, []
        for left in range(r, 0, -1):
            residues = (1,) if left == 1 else (4, 7)
            choices = [b for b in range(2, 8) if pow(2,b,9)*a % 9 in residues]
            code, digit = divmod(code, len(choices)*batches)
            b = choices[digit % len(choices)]+6*(digit//len(choices))
            pieces.append('D'*(b-1)+'O')
            a = ((a << b)-1)//3 % 3**left
        yield ''.join(pieces).ljust(limit*r, 'D')


def solve_scores(scores):
    """Invert one sibling triple. Output multiplicities by forbidden digit."""
    if len(scores) != 3 or min(scores) < 0 or any(type(x) is not int for x in scores):
        raise ValueError('Need three nonnegative integer scores')
    s = sum(scores)
    if s % 2 or 2*max(scores) > s:
        raise ValueError('Scores must sum to an even number and obey the triangle inequalities')
    return [s//2-x for x in scores]


def minimal_conflicts(masks):
    """All inclusion-minimal families with empty intersection. Elements are bits."""
    universe = 0
    for mask in masks.values():
        universe |= mask
    if not universe:
        return [[name] for name in sorted(masks)]
    # A conflict must hit the complement of the winners at every leaf.
    edges = set()
    while universe:
        bit = universe & -universe
        edges.add(frozenset(k for k, mask in masks.items() if not mask & bit))
        universe ^= bit
    minimal = {frozenset()}
    for edge in sorted(edges, key=len):
        choices = set()
        for c in minimal:
            if c & edge:
                choices.add(c)
            else:
                choices.update(c | {v} for v in edge)
        minimal = set()
        for c in sorted(choices, key=len):
            if not any(t <= c for t in minimal):
                minimal.add(c)
    return sorted((sorted(c) for c in minimal), key=lambda g: (len(g), g))


def design(facets):
    """Make disjoint selected groups whose feasible combinations are prescribed."""
    sets = {frozenset(s) for s in facets}
    if not sets or not all(sets):
        raise ValueError('Give at least one nonempty set of group letters')
    facets = sorted(''.join(sorted(s)) for s in sets if not any(s < t for t in sets))
    names = sorted(set(''.join(facets)))
    r = 1
    while 3**r < max(len(names), len(facets)):
        r += 1
    # Restrict only to m = 1 mod 3. Every leaf also has m = 3 mod 4 lifts.
    n = 3**r
    labels = [facets[i % len(facets)] for i in range(n)]
    groups = {key: [] for key in names}
    batches = 1
    while batches*(2*batches)**(r-1) < 2*len(names):
        batches += 1
    for i in range(n//3):
        siblings = [i+j*(n//3) for j in range(3)]
        need = {}
        for key in names:
            bit = [int(key in labels[u]) for u in siblings]
            scores = [1+b for b in bit] if sum(bit) == 1 else [2*b for b in bit]
            need[key] = solve_scores(scores)
        for digit, leaf in enumerate(siblings):
            quantity = sum(need[key][digit] for key in names)
            if quantity:
                stream = copies(r, 1+3*leaf, quantity, batches)
                for key in names:
                    groups[key].extend(next(stream) for _ in range(need[key][digit]))
    masks = {key: sum(1 << i for i,label in enumerate(labels) if key in label)
             for key in names}
    return dict(target_mod_three=1, leaf_modulus=3*n, odd_steps=r,
                word_length=r*(6*batches+1), maximum_per_group=2,
                winners_by_residue={1+3*i: v for i,v in enumerate(labels)},
                minimal_conflicts=minimal_conflicts(masks), groups=groups)



def branch_report(d, a, q, reveal=1):
    """All proper unit paths by first O, m=a+3**q*t. Exact for large m.

    Prefix comparisons reject bad slopes. A sparse ternary tree partitions
    the remaining paths by their address predicates. Columns give separate
    group maxima after fixing t modulo 3**reveal. Global maxima always use
    one common target, including its still unrevealed digits.
    """
    if d < 1 or q < 1 or a % 3 == 0 or reveal < 0:
        raise ValueError('Use positive depth and precision, a unit, and nonnegative reveal')
    M = 3**q
    a %= M
    const = [0]*(d+1)
    # Each child adds the counts that become known at its digit.
    def node():
        return [{}, {}]   # increments by group, child map
    root = node()
    max_floor = 3
    visited = 0
    def grow(i, Q, B, first, lower):
        nonlocal max_floor, visited
        P = 1 << i
        if i and P <= Q:
            return
        if i:
            lower = max(lower, B//(P-Q)+1)
        if i < d:
            grow(i+1, Q, 2*B, first, lower)
            new_Q, new_B = 3*Q, 2*B+Q
            delta = 2*P*a-new_B
            if delta % min(M,new_Q) == 0 and (new_Q >= M or delta % (3*new_Q)):
                grow(i+1, new_Q, new_B, first or i+1, lower)
            return
        visited += 1
        max_floor = max(max_floor, lower)
        if Q < M:
            const[first] += 1
            return
        v = B*pow(P, -1, 3*Q) % (3*Q)
        digit_source, place = (v-a)//M, Q//M
        u = root
        while place > 1:
            u = u[1].setdefault(digit_source % 3, node())
            digit_source //= 3
            place //= 3
        for digit in range(3):
            if digit != digit_source:
                inc = u[1].setdefault(digit, node())[0]
                inc[first] = inc.get(first, 0)+1
    grow(0, 1, 0, 0, 1)
    columns = 3**reveal
    cells = []
    def partition(u, t, stride, scores):
        scores = scores.copy()
        for first, gain in u[0].items():
            scores[first] += gain
        if u[1] or stride < columns:
            for digit in range(3):
                partition(u[1].get(digit, node()), t+stride*digit, stride*3, scores)
        else:
            cells.append((t, stride, scores))
    partition(root, 0, 1, const)
    maxima = [max(cell[2][i] for cell in cells) for i in range(d+1)]
    groups = [i for i in range(1, d+1) if maxima[i]]
    caps = {i: [0]*columns for i in groups}
    joint = [0]*columns
    winners = {i: bytearray((len(cells)+7)//8) for i in groups}
    best = -1
    for h, (t, stride, scores) in enumerate(cells):
        col = t % columns
        for i in groups:
            caps[i][col] = max(caps[i][col], scores[i])
            if scores[i] == maxima[i]:
                winners[i][h//8] |= 1 << (h % 8)
        total = sum(scores)
        joint[col] = max(joint[col], total)
        if total > best:
            best = total
            period = M*stride
            start = a+M*t
            start += period*((3-start)*pow(period, -1, 4) % 4)
            witness = start+max(0, (max_floor-start+4*period-1)//(4*period))*4*period
    masks = {i: int.from_bytes(bits, 'little') for i,bits in winners.items()}
    partial = [1+sum(caps[i][col] for i in groups) for col in range(columns)]
    return dict(depth=d, target_residue=a, modulus=M, columns_modulo=columns,
                path_predicates=visited, first_O_by_column=caps, all_D=1,
                joint_by_column=joint, independent=sum(maxima),
                shared_column_only=max(partial), exact_joint=best,
                witness=witness, minimal_conflicts=minimal_conflicts(masks))


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    subs = p.add_subparsers(dest='mode', required=True)
    inspect_p = subs.add_parser('inspect', help='intersect proper paths at one target m = 3 mod 4')
    inspect_p.add_argument('words', nargs='+')
    inspect_p.add_argument('--cap', type=int)
    real = subs.add_parser('realize', help='construct words from a forbidden ternary lift')
    real.add_argument('r', type=int)
    real.add_argument('address', type=int)
    real.add_argument('--copies', type=int, default=1)
    br = subs.add_parser('branches', help='complete first-O groups for m = a + 3**q * t')
    for key in ('depth', 'a', 'q'):
        br.add_argument(key, type=int)
    br.add_argument('--reveal', type=int, default=1, help='number of additional ternary digits to display')
    ds = subs.add_parser('design', help='synthesize selected groups from maximal allowed sets of letters')
    ds.add_argument('facets', nargs='+')
    args = p.parse_args()
    try:
        if args.mode == 'inspect':
            out = inspect(args.words, args.cap)
        elif args.mode == 'realize':
            out = [dict(word=w, **compile_word(w).summary())
                   for w in copies(args.r, args.address, args.copies)]
        elif args.mode == 'branches':
            out = branch_report(args.depth, args.a, args.q, args.reveal)
        else:
            out = design(args.facets)
    except ValueError as exc:
        p.error(str(exc))
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
