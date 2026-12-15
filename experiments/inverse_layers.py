"""Construct exact inverse Collatz layers and test cycle-minimum restrictions.

Examples (Python 3.10+)
  python inverse_layers.py 3 7 9
  python inverse_layers.py 5 7 9 --ordinary
  python inverse_layers.py 695 9 --minimum --odds 5
  python inverse_layers.py 47 --word DDOOODO
  python inverse_layers.py --check
"""
import argparse
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb


def step(x, ordinary=False):
    return (3*x+1)//(1 if ordinary else 2) if x & 1 else x//2


def children(y, ordinary=False):
    yield 2*y, "D"
    v = (1 if ordinary else 2)*y
    if v % 6 == 4:
        yield (v-1)//3, "O"


def layer(y, d, ordinary=False, minimum=False, odds=None):
    """Yield (ancestor, reverse word) for each exact path. No global visited set."""
    if minimum and y % 3 == 0:
        return
    stack = [(y, "", 0)]
    while stack:
        v, word, used = stack.pop()
        remaining = d-len(word)
        if odds is not None and not used <= odds <= used+remaining:
            continue
        if not remaining:
            yield v, word
            continue
        for x, symbol in children(v, ordinary):
            if minimum and (x <= y or x % 3 == 0):
                continue
            stack.append((x, word+symbol, used+(symbol == "O")))


def affine(word):
    """Shortened inverse composition y -> (P*y-B)/Q. D doubles, O undoes odd."""
    P, Q, B = 1, 1, 0
    for symbol in word:
        if symbol not in "DO":
            raise ValueError("Use D or O in reverse reading order")
        P *= 2
        B *= 2
        if symbol == "O":
            B += Q
            Q *= 3
    return P, Q, B


def analyze(y, word):
    P, Q, B = affine(word)
    ans, rem = divmod(P*y-B, Q)
    fixed = Fraction(B, P-Q) if P > Q and B else None
    return dict(word=word, target_residue=B*pow(P, -1, Q) % Q, modulus=Q,
                ancestor=None if rem else ans, closes=(P-Q)*y == B,
                positive_fixed_point=str(fixed) if fixed else None)


def carry_limits(d, r):
    """Extremes for strict partial paths staying above the target."""
    if d < 1 or r < 0 or 3**r >= 2**d:
        raise ValueError("Impossible length and odd count for a proper incoming arc")
    lower = 3**r-2**r
    upper = sum(3**(j-1) << (d-(3**j).bit_length()) for j in range(1, r+1))
    assert lower <= upper
    return lower, upper


def endpoints(y, d, r):
    lo, hi = carry_limits(d, r)
    Q = 3**r
    return max(y+1, ((y << d)-hi+Q-1)//Q), ((y << d)-lo)//Q


def prefix_residues(d, r, q):
    """Necessary forward residues for a possible ancestor at the far end."""
    assert 0 <= q < d
    mod = 3*(1 << q)
    allowed = set()
    for u in range(mod):
        if u % 3 == 0:
            continue
        x, s = u, 0
        for i in range(1, q+1):
            s += x % 2
            if s > r or 3**(r-s) >= 1 << (d-i):
                break
            x = step(x)
        else:
            allowed.add(u)
    return mod, allowed


def bound(d, r, q):
    lo, hi = carry_limits(d, r)
    width = (hi-lo)//(3**r)+1
    mod, allowed = prefix_residues(d, r, q)
    full, tail = divmod(width, mod)
    # The first allowed residue can be placed at the left end of a maximizing window.
    most = full*len(allowed)+max((sum((u+i) % mod in allowed for i in range(tail))
                                for u in allowed), default=0)
    return width, len(allowed), most


def near_minimum(y, d, r):
    """Construct a small list algebraically, then verify instead of growing the tree."""
    if y % 3 == 0 or 3**r >= 2**d:
        return
    lo, hi = endpoints(y, d, r)
    mod, allowed = prefix_residues(d, r, min(8, d-1))
    for u in sorted(allowed):
        for x in range(lo+(u-lo) % mod, hi+1, mod):
            bits, t = [], x
            for _ in range(d):
                if t <= y:
                    break
                bits.append("O" if t % 2 else "D")
                t = step(t)
            else:
                if t == y and bits.count("O") == r:
                    yield x, "".join(reversed(bits))


def unit_tree_bound(depth, digits=7):
    """Bound every unit-only inverse layer via residues modulo 3**digits."""
    assert digits >= 2
    m = 3**digits
    smaller = m//3
    doubles = {i: 2*i % m for i in range(m) if i % 3}
    lifts = {}
    for i in doubles:
        if i % 9 in (2, 8):
            a = ((2*i-1)//3) % smaller
            lifts[i] = (a, a+smaller, a+2*smaller)
    counts = dict.fromkeys(doubles, 1)
    for _ in range(depth):
        counts = {i: counts[doubles[i]] + (max(counts[j] for j in lifts[i])
                                          if i in lifts else 0) for i in doubles}
    return counts


def check():
    checked = paths = bins = repetitions = 0
    for ordinary, y in product((False, True), (1, 2, 3, 5, 7, 11, 27)):
        for d in range(10):
            inverse = dict(layer(y, d, ordinary))
            starts = set()
            for x in range(1, (y << d)+1):
                z = x
                for _ in range(d):
                    z = step(z, ordinary)
                if z == y:
                    starts.add(x)
            assert set(inverse) == starts
            checked += 1
    for d in range(1, 10):
        by_odds = Counter()
        for bits in product("DO", repeat=d):
            word = "".join(bits)
            P, Q, B = affine(word)
            y = (B*pow(P, -1, Q)) % Q or Q
            for t in (y, y+Q, y+2*Q):
                x = t
                for c in word:
                    x = dict((s, a) for a, s in children(x))[c]
                assert x == (P*t-B)//Q and x > 0
                assert (x % 3 == 0) == ((P*t-B) % (3*Q) == 0)
                paths += 1
            by_odds[word.count("O")] += 3**d//Q
            if Q > 1:
                for t in (1, 5, 47, 523):
                    defect = (P-Q)*t-B
                    for repeats in range(1, 5):
                        p, q, b = affine(word*repeats)
                        assert ((p*t-b) % q == 0) == (defect % (Q**repeats) == 0)
                        repetitions += 1
        assert sum(by_odds.values()) == 4**d
        assert all(by_odds[r] == comb(d, r)*3**(d-r) for r in range(d+1))
    for y in list(range(1, 101))+[604, 695, 2**100+1]:
        for d in range(1, 14):
            direct = list(layer(y, d, minimum=True))
            for r in range(d+1):
                actual = [(x, w) for x, w in direct if w.count("O") == r]
                assert sorted(actual) == sorted(near_minimum(y, d, r))
                bins += 1
    assert list(layer(47, 7, minimum=True, odds=4)) == [(73, "DDOOODO")]
    assert sorted(x for x, _ in layer(695, 9, minimum=True, odds=5)) == [1462,1463]
    assert [step(step(step(step(step(x))))) for x in (695, 523)] == [587,442]
    assert analyze(523, "DODOO")["ancestor"] == 619
    assert analyze(523, "DODOO")["positive_fixed_point"] == "23/5"
    print("forward comparisons, lifted paths, endpoint bins, repetition tests",
          checked, paths, bins, repetitions)
    for d, r, q, expected in [(7,4,6,(1,14,1)), (9,5,8,(2,60,2)),
                               (27,17,8,(4,38,1)), (46,29,8,(7,38,2)),
                               (65,41,8,(9,38,2)), (512,323,8,(80,38,6))]:
        result = bound(d, r, q)
        assert result == expected
        print("depth, odds, prefix, width, allowed, bound", d, r, q, *result)
    # Independent count with the inequalities 2^j > 3^r at every reverse prefix.
    rows = [1]
    for j in range(1, 513):
        rows = [((rows[i] if i < j else 0)+(rows[i-1] if i else 0))
                if 3**i < 1 << j else 0 for i in range(j+1)]
    assert rows[323] >= comb(512,323)//512 and rows[323] > 10**142
    print("512-step words satisfying all leading-power inequalities", rows[323])
    # Cross-check the 38-digit period example using the two companion scripts.
    from reverse_anchor import cap_for_example
    from reverse_addresses import slope_words
    u = (cap_for_example()+2**243-1)//2**243
    minima = 2**20+(u-u//3)*slope_words(243, 2**20)
    survivors = bound(512, 323, 8)[2]*minima
    assert 10**75*survivors < 115*rows[323]
    print("upper bound on surviving words for the example period", survivors)
    # The three lifts are alternatives for one parent, not three new paths.
    for digits in range(2, 5):
        for depth in range(9):
            counts = unit_tree_bound(depth, digits)
            for y in range(1, 3**(digits+1)):
                if y % 3:
                    actual = sum(x % 3 != 0 for x, w in layer(y, depth))
                    assert actual <= counts[y % (3**digits)]
    unit_cap = max(unit_tree_bound(512).values())
    assert unit_cap < 102*10**63
    assert 10**20 * minima * unit_cap < sum(rows)
    print("all odd counts, unit cap, words before, words after at most",
          unit_cap, sum(rows), minima*unit_cap)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("target", type=int, nargs="?")
    p.add_argument("depths", type=int, nargs="*")
    p.add_argument("--ordinary", action="store_true", help="count 3x+1 separately")
    p.add_argument("--minimum", action="store_true", help="require unit ancestors strictly above target")
    p.add_argument("--odds", type=int, help="fix the number of odd forward steps")
    p.add_argument("--word", help="D/O pattern in reverse order, shortened only")
    p.add_argument("--check", action="store_true")
    args = p.parse_args()
    if args.check:
        if not __debug__:
            raise SystemExit("Enable assertions")
        check()
    if args.target is None and not args.check:
        p.error("supply a target or --check")
    if args.target is not None:
        if args.target < 1 or any(d < 0 for d in args.depths):
            p.error("positive target and nonnegative depths required")
        if args.odds is not None and args.odds < 0:
            p.error("nonnegative odd count required")
        if not args.depths and not args.word:
            p.error("supply depths or a pattern")
        if args.word:
            if args.ordinary or not set(args.word) <= set("DO"):
                p.error("--word accepts D and O in the shortened convention only")
            print(analyze(args.target, args.word))
        for d in args.depths:
            if (d and args.minimum and args.odds is not None and not args.ordinary
                    and args.odds <= d and 2**d <= 16*3**args.odds):
                pairs = near_minimum(args.target, d, args.odds)
            else:
                pairs = layer(args.target, d, args.ordinary, args.minimum, args.odds)
            out = sorted(pairs)
            print("depth", d, "count", len(out))
            for x, word in out:
                print(x, word or "(empty)")
