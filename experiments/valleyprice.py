"""Integer checks for cyclic copy penalties. Run Python 3 with assertions on."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import gcd


def rational_cycle(w):
    n = len(w)
    s = sum(w)
    D = 2**n - 3**s
    assert D > 0
    C = sum(2**i * 3**sum(w[i+1:]) for i, a in enumerate(w) if a)
    factor = gcd(C, D)
    Q, x = D//factor, C//factor
    states = []
    for bit in w:
        assert x % 2 == bit
        states.append(x)
        x = (3**bit * x + Q*bit)//2
    assert x == states[0] and len(set(states)) == n
    return D, Q, states


def power_price(bits):
    """2^P = minimum 3^(ones left) times 2^(zeros right - ones left)."""
    r = len(bits)
    value = 2**r
    p3 = 1
    for i, bit in enumerate(bits, 1):
        p3 *= 3**bit
        value = min(value, p3 * 2**(r-i))
    return F(value, 2**sum(bits))


def suffix_carry(bits):
    c = 0
    for i, bit in enumerate(bits):
        if bit:
            c = 3*c + 2**i
    return c


def match_suffixes(intervals, residue, modulus):
    """Earliest deadline first, in a single congruence class."""
    taken = set()
    for lo, hi in sorted(intervals, key=lambda pair: pair[1]):
        candidate = lo + (residue-lo) % modulus
        while candidate in taken:
            candidate += modulus
        if candidate > hi:
            return False
        taken.add(candidate)
    return True


def prime_powers_small(d):
    """Trial division only for the small finite census."""
    factors = []
    p = 2
    while p*p <= d:
        if d % p == 0:
            q = 1
            while d % p == 0:
                d //= p
                q *= p
            factors.append(q)
        p += 1
    if d > 1:
        factors.append(d)
    return factors


def check_intervals(w, R, starts, D, Q, stats, old_fails, new_fails):
    n, length = len(w), len(R)
    covered = {(i+j) % n for i in starts for j in range(length)}
    unknown = [w[j] for j in range(n) if j not in covered]
    t = sum(unknown)
    f = len(unknown)-t
    # A suffix carry must equal rho modulo every tested divisor of D.
    rho = -3**(sum(w)-sum(R))*suffix_carry(R)*pow(2**length, -1, D) % D
    known_shape = []
    fixed_slots = []
    previous = -1
    for i in starts:
        positions = [(i+j) % n for j in range(length, n)]
        core = [w[j] for j in positions if j in covered]
        lo = suffix_carry([1]*t + core + [0]*f)
        hi = suffix_carry([0]*f + core + [1]*t)
        early, late = iter([1]*t+[0]*f), iter([0]*f+[1]*t)
        a = suffix_carry(w[j] if j in covered else next(early) for j in positions)
        b = suffix_carry(w[j] if j in covered else next(late) for j in positions)
        value = suffix_carry(w[j] for j in positions)
        assert lo <= a <= value <= b <= hi
        assert previous < value and (value-rho) % (D//Q) == 0
        previous = value
        known_shape.append((lo, hi))
        fixed_slots.append((a, b))
    assert match_suffixes(fixed_slots, rho, D//Q)
    relaxed = match_suffixes(known_shape, rho, D)
    exact = match_suffixes(fixed_slots, rho, D)
    assert not exact or relaxed
    if not relaxed:
        stats['subsequence_exclusions'] += 1
    if not exact:
        assert Q > 1
        stats['fixed_slot_exclusions'] += 1
        if not old_fails and not new_fails:
            stats['fixed_slot_beyond_both'] += 1
        if all(match_suffixes([interval], rho, D) for interval in fixed_slots):
            stats['fixed_slot_matching_only'] += 1
        if D <= 2**20:
            factors = prime_powers_small(D)
            if len(factors) >= 2 and all(match_suffixes(fixed_slots, rho, m)
                                          for m in factors):
                stats['prime_powers_pass_separately'] += 1


def check(w, stats):
    n = len(w)
    s = sum(w)
    D, Q, x = rational_cycle(w)
    M = min(x)
    bottom = x.index(M)
    stats['cycles'] += 1
    for length in range(1, n):
        groups = defaultdict(list)
        for i in range(n):
            groups[(w+w)[i:i+length]].append(i)
        for R, starts in groups.items():
            h = len(starts)
            if h < 2:
                continue
            stats['repeated_groups'] += 1
            starts.sort(key=x.__getitem__)
            k = sum(R)
            e = length-k
            covered = {(i+t) % n for i in starts for t in range(length)}
            disjoint = len(covered) == h*length
            stats['disjoint' if disjoint else 'overlapping'] += 1
            if h > 2:
                stats['three_or_more'] += 1
            # At all positions of a copy pair, the same integral multiplier
            # accounts for all the factors of two and three.
            base = starts[0]
            capacities = []
            for j, i in enumerate(starts):
                complement = [(i+t) % n for t in range(length, n)]
                C = tuple(w[t] for t in complement if t in covered)
                p = power_price(C)
                if disjoint:
                    assert C == R*(h-1)
                    assert p == power_price(R)*min(F(3**k, 2**k), 2**e)**(h-2)
                T = 2**(n-s-e)
                assert (M+j*3**k)*p <= M*T
                capacities.append(F(M, 3**k)*(T/p-1))
                stats['occurrences'] += 1
                if p > 1 and j:
                    stats['positive_penalties'] += 1
                if not j:
                    continue
                t, rem = divmod(x[i] - x[base], 2**length)
                assert rem == 0 and t >= j
                odd = 0
                for r in range(length+1):
                    gap = x[(i+r) % n]-x[(base+r) % n]
                    assert gap == t*2**(length-r)*3**odd
                    if r < length:
                        odd += R[r]
                    stats['interior_gaps'] += 1
                assert bottom in complement
                pos = complement.index(bottom)
                before = tuple(w[u] for u in complement[:pos])
                after = tuple(w[u] for u in complement[pos:])
                actual = F(3**sum(before), 2**sum(before))*2**after.count(0)
                assert p <= actual
                assert (M+j*3**k)*p <= x[(i+length) % n]*actual <= M*T
            assert all(j <= cap for j, cap in enumerate(sorted(capacities)))
            old_bound = 2**(n-s-e)*3**(s-k)
            assert (h-1)*D < Q*old_bound
            # Label-order-free exclusion for Q=1 via M < s 2^n/(3D).
            # This is a test of conditions, not a count of distinct clocks.
            Mu = F(s*2**n, 3*D)
            old_fails = (h-1)*D >= old_bound
            new_fails = any(F(j) >= cap*Mu/M for j, cap in enumerate(sorted(capacities)) if j)
            check_intervals(w, R, starts, D, Q, stats, old_fails, new_fails)
            if new_fails:
                assert Q != 1
                stats['integer_exclusions'] += 1
                if not old_fails:
                    stats['new_only'] += 1


def logs(q, terms=100):
    lo = sum(F(2, k*q**k) for k in range(1, 2*terms, 2))
    return lo, lo + F(2, (2*terms+1)*q**(2*terms-1)*(q*q-1))


def interval_example():
    R = (0,1)
    D = 2**8 - 3**4
    rho = -3**3*suffix_carry(R)*pow(4, -1, D) % D
    X = [V for V in product((0,1), repeat=4) if sum(V)==2]
    left = [suffix_carry(R+V) for V in X]
    right = [suffix_carry(V+R) for V in X]
    boxes = [(min(v),max(v)) for v in (left,right)]
    assert (D, rho, boxes) == (175, 74, [(38,98),(47,92)])
    assert all(match_suffixes(boxes, rho, p) for p in (7,25))
    assert all(match_suffixes([box], rho, D) for box in boxes)
    assert not match_suffixes(boxes, rho, D)
    assert [(u,v) for u,v in zip(left,right) if u%D == v%D == rho] == [(74,74)]
    assert suffix_carry(R*3) == 74


def worked_example():
    n = 58747876685935641174643852319853461199
    s = 37065783360303743706198517700062797662
    length = n//4
    # log 2 = log(4/3) + log(3/2), log 3 = log(4/3) + 2 log(3/2).
    lo43, hi43 = logs(7)
    lo32, hi32 = logs(5)
    assert n > s and n < 2*s
    lo = (n-s)*lo43+(n-2*s)*hi32
    hi = (n-s)*hi43+(n-2*s)*lo32
    assert F(8653,10**42) < lo < hi < F(8654,10**42)
    assert s < 3*lo*2**250
    assert gcd(n,s) == 1
    # tau = log_2 3, g = tau - 1.
    assert 2**1584 < 3**1000 < 2**1585
    # k/length <= 0.64, max_j(j-tau S_j) <= length/5.
    # w_R+P(R) >= (2-1/5-(2-1.584)*0.64)*length.
    kmax = F(16,25)*length
    new_floor = F(9,5)*length-F(416,1000)*kmax
    old_ceiling = length+F(585,1000)*kmax
    assert new_floor > n-s+250
    assert old_ceiling < n-s
    # Since lo < delta < hi < log(2), 3^s>D and W-log2 D > n-s.
    assert hi < lo43+lo32
    # A concrete nonempty family: every concatenation of 11010 or 10110,
    # truncated at length, has running deficit <= length/5. Complete blocks
    # have deficit < 1/4 each, incomplete prefixes at most 4 more.
    assert 5-3*F(1584,1000) < F(1,4)
    assert F(length//5, 4)+4 <= F(length,5)
    assert 3*(length//5)+4 <= kmax
    assert 2*(3*(length//5)+4) <= s
    assert 2*(length-3*(length//5)) <= n-s
    print("length",length,"old ceiling",old_ceiling,"new floor",new_floor)
    print("clock n-s",n-s,"integer minimum < 2^250")


def interval_benchmarks():
    # Two prescribed copies separated by a gap of ten, plus varying slots.
    from math import comb
    for n, s, bits, count, rho, intervals in [
        (46, 29, "111111011111", 170544, 606462137479,
         [(557875145, 698728457216), (1137263561, 1965850923008)]),
        (38, 16, "11110", 3108105, 128827761240,
         [(577265, 211997393920), (17550065, 323355934720)])]:
        R = list(map(int, bits))
        ell, k = len(R), sum(R)
        r, t = n-2*ell, s-2*k
        f = r-t
        D = 2**n-3**s
        assert comb(r, t) == count
        assert (2**ell * rho + 3**(s-k)*suffix_carry(R)) % D == 0
        early, late = [1]*t+[0]*f, [0]*f+[1]*t
        for gap, (lo, hi) in zip([10, r-10], intervals):
            assert suffix_carry(early[:gap]+R+early[gap:]) == lo
            assert suffix_carry(late[:gap]+R+late[gap:]) == hi
            assert rho-D < lo <= rho <= hi < rho+D
        assert not match_suffixes(intervals, rho, D)
        assert all(match_suffixes(intervals, rho, q) for q in prime_powers_small(D))
        assert D < 2**(n-s-(ell-k))*3**(s-k)
        upper = F(s*2**n, 3*D)
        assert (upper+3**k)*power_price(R) < upper*2**(n-s-(ell-k))
        print("interval test", n, s, bits, "completions", count)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Enable assertions")
    stats = Counter()
    for n in range(2,14):
        for w in product((0,1), repeat=n):
            if not 0 < sum(w) or 2**n <= 3**sum(w):
                continue
            if all(w < w[r:]+w[:r] for r in range(1,n)):
                check(w,stats)
    print(dict(sorted(stats.items())))
    interval_example()
    interval_benchmarks()
    worked_example()
