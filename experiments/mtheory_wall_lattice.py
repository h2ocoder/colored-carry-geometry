#!/usr/bin/env python3
"""Exact checks for research/M-theory-wall-lattice.md; standard library only.

Compares the A2 / Eisenstein structure of the colored carry map with the wall
gauge bundle of arXiv:2612.30255 (Sec. 2.4, App. A, App. F).  Every number is an
integer or a Fraction.  No physics is computed here: only lattice facts.

An Eisenstein integer a+b*omega is the pair (a,b).  As in SU3-weight-lattice.md
it is read as the A2 weight (2a-b, 2b-a, -a-b)/3, so the invariant form is
    B(z,w) = (2ac - ad - bc + 2bd)/3,   B(z,z) = 2N(z)/3.
"""
from fractions import Fraction as Fr
from itertools import product
import json

ONE, W, W2 = (1, 0), (0, 1), (-1, -1)          # the three correction colours
COLOURS = (ONE, W, W2)

def mul(z, w):
    (a, b), (c, d) = z, w
    return (a*c - b*d, a*d + b*c - b*d)        # omega^2 = -1-omega

def norm(z): return z[0]*z[0] - z[0]*z[1] + z[1]*z[1]
def charge(z): return (z[0] + z[1]) % 3        # weight lattice mod root lattice
def weight(z): return tuple(Fr(x, 3) for x in (2*z[0]-z[1], 2*z[1]-z[0], -z[0]-z[1]))
def B(z, w): return Fr(2*z[0]*w[0] - z[0]*w[1] - z[1]*w[0] + 2*z[1]*w[1], 3)
def Bv(x, y): return sum(B(z, w) for z, w in zip(x, y))

def step(a, b):
    """The colored map F in pair coordinates (same rule as su3_weights.py)."""
    if not (a % 2 or b % 2): return a//2, b//2
    x, y = {(1, 0): ONE, (0, 1): W, (1, 1): W2}[a % 2, b % 2]
    return (3*a + x)//2, (3*b + y)//2

BOX = [z for z in product(range(-3, 4), repeat=2)]
BY_CHARGE_NORM = {(c, n): [z for z in BOX if charge(z) == c and norm(z) == n]
                  for c in range(3) for n in range(4)}

def short_vectors(code, total_norm):
    """Vectors of E^n with charge word in `code` and sum of norms `total_norm`."""
    n = len(code[0]); out = []
    for word in code:
        for norms in product(range(total_norm + 1), repeat=n):
            if sum(norms) != total_norm: continue
            pools = [BY_CHARGE_NORM[c, m] for c, m in zip(word, norms)]
            out.extend(product(*pools))
    return out

def span(gens, n):
    words = {tuple([0]*n)}
    for g in gens:
        words = {tuple((x + k*y) % 3 for x, y in zip(w, g)) for w in words for k in range(3)}
    return sorted(words)

def rank(vectors):
    rows = [[Fr(x) for z in v for x in z] for v in vectors]; r = 0
    for col in range(len(rows[0])):
        piv = next((i for i in range(r, len(rows)) if rows[i][col]), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][col]:
                f = rows[i][col] / rows[r][col]
                rows[i] = [x - f*y for x, y in zip(rows[i], rows[r])]
        r += 1
    return r

def connected(roots):
    seen = {0}; todo = [0]
    while todo:
        i = todo.pop()
        for j in range(len(roots)):
            if j not in seen and Bv(roots[i], roots[j]) != 0:
                seen.add(j); todo.append(j)
    return len(seen) == len(roots)

def det(M):
    M = [[Fr(x) for x in row] for row in M]; d = Fr(1)
    for c in range(len(M)):
        piv = next((i for i in range(c, len(M)) if M[i][c]), None)
        if piv is None: return Fr(0)
        if piv != c: M[c], M[piv] = M[piv], M[c]; d = -d
        d *= M[c][c]
        for i in range(c + 1, len(M)):
            f = M[i][c] / M[c][c]
            M[i] = [x - f*y for x, y in zip(M[i], M[c])]
    return d

def simple_roots(roots):
    """Indecomposable positive roots, for a functional vanishing on no root."""
    def f(x): return sum(5**i * c for i, c in enumerate(c for z in x for c in z))
    assert all(f(x) for x in roots)
    pos = {x for x in roots if f(x) > 0}
    def sub(x, y): return tuple((z[0]-w[0], z[1]-w[1]) for z, w in zip(x, y))
    return sorted(x for x in pos if not any(sub(x, p) in pos for p in pos))

def root_system(code):
    roots = short_vectors(code, 3)             # B(x,x) = 2
    prods = {Bv(x, y) for x in roots for y in roots}
    assert prods <= {Fr(k) for k in range(-2, 3)}
    assert all(Bv(x, x) == 2 for x in roots)
    simple = simple_roots(roots)
    gram = det([[Bv(x, y) for y in simple] for x in simple])
    # E^n has determinant 3^-n and the charge-code lattice has index 3^n/|code| in it.
    # Equality with the Gram determinant of the simple roots means the roots generate it.
    n = len(code[0])
    assert gram == Fr(1, 3)**n * Fr(3**n, len(code))**2
    return roots, {'roots': len(roots), 'rank': rank(roots), 'irreducible': connected(roots),
                   'simple_roots': len(simple), 'determinant': str(gram)}

# ---------------------------------------------------------------- 1. dictionary
def test_dictionary():
    assert [weight(u) for u in COLOURS] == [
        (Fr(2, 3), Fr(-1, 3), Fr(-1, 3)), (Fr(-1, 3), Fr(2, 3), Fr(-1, 3)),
        (Fr(-1, 3), Fr(-1, 3), Fr(2, 3))]
    assert all(charge(u) == 1 and norm(u) == 1 for u in COLOURS)
    # Paper (2.31),(2.32): V_m = Q = diag(1,1,-2)/3 is the weight of 1+omega = -omega^2.
    Q = (1, 1)
    assert weight(Q) == (Fr(1, 3), Fr(1, 3), Fr(-2, 3)) and Q == tuple(-x for x in W2)
    assert sum(x*x for x in weight(Q)) == B(Q, Q) == Fr(2, 3)      # Tr_3(Q^2), (A.29)
    # Clock and shift over Z[omega]: D e_j = omega^j e_j, S e_j = e_{j+1}.
    zero = (0, 0)
    D = [[COLOURS[i] if i == j else zero for j in range(3)] for i in range(3)]
    Dinv = [[COLOURS[-i % 3] if i == j else zero for j in range(3)] for i in range(3)]
    S = [[ONE if i == (j+1) % 3 else zero for j in range(3)] for i in range(3)]
    Sinv = [list(r) for r in zip(*S)]
    def mm(X, Y):
        return [[tuple(map(sum, zip(*[mul(X[i][k], Y[k][j]) for k in range(3)])))
                 for j in range(3)] for i in range(3)]
    comm = mm(mm(D, S), mm(Dinv, Sinv))
    assert comm == [[W if i == j else zero for j in range(3)] for i in range(3)]
    # ... which is exp(2 pi i Q): every eigenvalue of Q is 1/3 modulo one.  (A.27)
    assert all((x - Fr(1, 3)) % 1 == 0 for x in weight(Q))
    # The shift conjugates the clock by a cyclic permutation of the three colours.
    assert mm(mm(S, D), Sinv) == [[COLOURS[(i-1) % 3] if i == j else zero
                                   for j in range(3)] for i in range(3)]
    # B is the Euclidean form on weights, with B(z,z) = 2N/3.  B modulo one is the
    # discriminant pairing 2xy/3 on charges; B(z,z) is 2c^2/3 mod 2.  Multiplication by
    # omega permutes the three weight coordinates cyclically.  Charge 0 = multiples of 1-omega.
    assert det([[B(ONE, ONE), B(ONE, W)], [B(W, ONE), B(W, W)]]) == Fr(1, 3)
    multiples = {mul((1, -1), y) for y in product(range(-8, 9), repeat=2)}
    # Z/3 carries exactly two nondegenerate forms q(x) = k x^2/3 mod 2: k = 2 (A2), k = 4 (E6).
    forms = [Fr(k, 3) for k in range(6) if Fr(k, 3) % 1 != 0 and all(
        (Fr(k*x*x, 3) - Fr(k*(x % 3)**2, 3)) % 2 == 0 for x in range(-6, 7))]
    assert forms == [Fr(2, 3), Fr(4, 3)]
    tests = 0
    for z in product(range(-6, 7), repeat=2):
        a, b = z
        assert norm(z) == (a + b)**2 - 3*a*b
        assert B(z, z) == Fr(2*norm(z), 3)
        assert (B(z, z) - Fr(2*charge(z)**2, 3)) % 2 == 0
        assert charge(mul(z, W)) == charge(z) and norm(mul(z, W)) == norm(z)
        assert weight(mul(z, W)) == weight(z)[2:] + weight(z)[:2]
        assert (z in multiples) == (charge(z) == 0)
        for w in product(range(-6, 7), repeat=2):
            assert B(z, w) == sum(x*y for x, y in zip(weight(z), weight(w)))
            assert (B(z, w) - Fr(2*charge(z)*charge(w), 3)) % 1 == 0
            assert (3*B(z, w) + (a + b)*(w[0] + w[1])) % 3 == 0
            tests += 1
    return {'wilson_generator_Q': list(Q), 'Tr3_Q_squared': str(B(Q, Q)),
            'clock_shift_commutator_as_pair': list(comm[0][0]),
            'discriminant_pairing_checks': tests}

# ------------------------------------------------------------ 2. triality of F
def test_triality(R=60, steps=400):
    points = odd_steps = cut_off = 0; periodic = set()
    for a, b in product(range(-R, R+1), repeat=2):
        z = (a, b); orbit = [z]; had_odd = False; points += 1
        for _ in range(steps):
            odd = bool(z[0] % 2 or z[1] % 2); c = charge(z)
            z = step(*z)
            assert charge(z) == (2 if odd else 2*c % 3)
            had_odd |= odd
            if odd: odd_steps += 1
            if had_odd:
                assert charge(z) and norm(z) % 3 == 1 and B(z, z) % 2 == Fr(2, 3)
            if z == (a, b) and (a, b) != (0, 0): periodic.add((a, b))
            if z in orbit: break
            orbit.append(z)
        else: cut_off += 1                      # no repeat within `steps`
    residues = sorted({str(B(z, z) % 2) for z in periodic})
    assert residues == ['2/3'] and all(norm(z) % 3 == 1 for z in periodic)
    return {'box_radius': R, 'max_steps': steps, 'start_points': points,
            'starts_cut_off_at_max_steps': cut_off, 'odd_steps_checked': odd_steps,
            'nonzero_periodic_points_found': len(periodic),
            'periodic_weight_norm_mod_2': residues}

# ------------------------------------------------- 3. E6 and E8 from the charge
def test_lattices():
    c6 = span([(1, 1, 1)], 3)
    # Coordinate 0 is the magnetic SU(3)_m; coordinates 1..3 are SU(3)^3 in E6.
    tetra = span([(0, 1, 1, 1), (1, 1, 2, 0)], 4)
    assert len(tetra) == 9 and len(c6) == 3
    for code in (c6, tetra):                   # self-orthogonal, weights divisible by 3
        assert all(sum(1 for x in w if x) in (0, 3) for w in code)
        assert all(sum(x*y for x, y in zip(u, v)) % 3 == 0 for u in code for v in code)
    r6, e6 = root_system(c6); r8, e8 = root_system(tetra)
    assert e6 == {'roots': 72, 'rank': 6, 'irreducible': True, 'simple_roots': 6, 'determinant': '3'}
    assert e8 == {'roots': 240, 'rank': 8, 'irreducible': True, 'simple_roots': 8, 'determinant': '1'}
    # 4N - 3a^2 = (a-2b)^2 and 4N - 3b^2 = (2a-b)^2, so N >= (3/4) max(|a|,|b|)^2 and
    # every element of norm <= 3 has |a|,|b| <= 2: BOX (radius 3) misses none of them.
    assert all(4*norm((a, b)) - 3*a*a == (a - 2*b)**2 and 4*norm((a, b)) - 3*b*b == (2*a - b)**2
               for a, b in product(range(-12, 13), repeat=2))
    assert 3*3*3 > 4*3 and max(max(map(abs, z)) for z in BOX) == 3
    # The 27: shortest vectors of the dual coset with charges (1,2,0),(2,0,1),(0,1,2),
    # i.e. the pieces (3,3bar,1),(3bar,1,3),(1,3,3bar) of the paper's (A.8).
    coset = [(1, 2, 0), (2, 0, 1), (0, 1, 2)]
    w27 = short_vectors(coset, 2)
    assert not short_vectors(coset, 0) and not short_vectors(coset, 1)
    norms27 = sorted({str(Bv(x, x)) for x in w27})
    assert len(w27) == 27 and norms27 == ['4/3']
    assert all(Bv(x, r) % 1 == 0 for x in w27 for r in r6)
    # Branching 248 = (8,1)+(1,78)+(3,27)+(3bar,27bar) on the nonzero weights.
    zero = (0, 0); parts = {}
    for r in r8:
        key = (charge(r[0]), r[0] == zero, all(z == zero for z in r[1:]))
        parts[key] = parts.get(key, 0) + 1
    assert parts == {(0, False, True): 6, (0, True, False): 72,
                     (1, False, False): 81, (2, False, False): 81}
    assert {r[1:] for r in r8 if charge(r[0]) == 1} == set(w27)
    # A root with nonzero magnetic charge: a unit there, two units and a zero in E6.
    assert all(norm(r[0]) == 1 and sorted(norm(z) for z in r[1:]) == [0, 1, 1]
               for r in r8 if charge(r[0]))
    assert {r[1:] for r in r8 if r[0] == zero} == set(r6)
    # Trace identity (F.7) on the E6 Cartan: Tr_248/30 = Tr_27/3 (= 2B) for a 6x6 table.
    basis = [tuple(u if i == j else zero for i in range(3)) for j in range(3) for u in (ONE, W)]
    table = []
    for X in basis:
        row = []
        for Y in basis:
            t248 = sum(Bv(r[1:], X) * Bv(r[1:], Y) for r in r8)
            t27 = sum(Bv(w, X) * Bv(w, Y) for w in w27)
            assert t248 / 30 == t27 / 3 == 2 * Bv(X, Y)
            row.append(str(t27 / 3))
        table.append(row)
    return {'E6': e6, 'E8': e8, 'tetracode_words': len(tetra),
            'weights_of_27': len(w27), 'weight_norm_of_27': norms27,
            'E8_roots_by_branch': {name: parts[key] for name, key in (
                ('(8,1)', (0, False, True)), ('(1,78)', (0, True, False)),
                ('(3,27)', (1, False, False)), ('(3bar,27bar)', (2, False, False)))},
            'trace_entries_checked': sum(len(row) for row in table),
            'normalized_trace_table': table}

# ------------------------------------------------------- 4. flux quantisation
def test_flux(c0=-8, span_thirds=300):
    Q = (1, 1); generic = B(Q, Q) % 1          # wall period 2/3 = -1/3 mod 1, (2.38),(A.29)
    assert generic == Fr(2, 3)
    small = [h for h in (Fr(k, 6) for k in range(6))
             if (2*h - generic) % 1 == 0 and (3*h - Fr(1, 2)) % 1 == 0]
    assert small == [Fr(5, 6)]                  # -1/6 mod 1, App. A.4
    first, both = [], []
    for k in range(-span_thirds, span_thirds + 1):
        p3 = Fr(k, 3)
        if (Fr(c0 + p3, 4) - generic) % 1 == 0:
            first.append(p3)
            if (Fr(c0 + p3, 8) - small[0]) % 1 == 0: both.append(p3)
    assert all((p - Fr(20, 3)) % 4 == 0 for p in first) and len(first) == 2*span_thirds//12
    assert all((p - Fr(20, 3)) % 8 == 0 for p in both) and len(both) == 2*span_thirds//24
    assert Fr(20, 3) in both
    spacing = sorted({str(q - p) for p, q in zip(both, both[1:])})
    assert spacing == ['8']
    return {'generic_wall_period_mod_1': str(generic - 1), 'small_cycle_period_mod_1': str(small[0] - 1),
            'p3_range_scanned': [str(Fr(-span_thirds, 3)), str(Fr(span_thirds, 3))],
            'solutions_first_condition': len(first), 'solutions_both_conditions': len(both),
            'p3_smallest_positive_solution': str(min(p for p in both if p > 0)),
            'p3_solution_spacing': spacing}

if __name__ == '__main__':
    print(json.dumps({'dictionary': test_dictionary(), 'triality_of_F': test_triality(),
                      'lattices': test_lattices(), 'flux': test_flux()}, indent=2))
