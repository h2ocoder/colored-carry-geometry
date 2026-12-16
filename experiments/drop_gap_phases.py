"""Exact checks for first-drop phases. Python 3.10+, no third-party dependencies.

Run from the repository root with assertions enabled. Optionally use
--plot FILE.png to draw the figure (requires matplotlib). Decimal numbers
are for display only. No logarithm computed in floating point enters a test.
"""
from collections import Counter
from dataclasses import dataclass
from fractions import Fraction as F
from math import log2
from itertools import product
import argparse


@dataclass(frozen=True)
class Level:
    s: int
    n: int  # omit the compulsory last zero
    size: int
    odd: int  # J odd, hence destination 2 modulo 3
    long_tail: int  # J >= 2

    @property
    def h(self):
        return self.s * log2(3) - self.n  # only for plotting or printing

    @property
    def t(self):
        return F(self.odd, self.size)

    @property
    def collision(self):
        return (self.t ** 2 + (1 - self.t) ** 2) / 3


def levels(limit):
    # row[i] counts positive words with s ones and i zeros.
    prev = [1]
    power = 1
    for s in range(1, limit + 1):
        power *= 3
        n = power.bit_length() - 1
        row = []
        even = odd = 0
        for i in range(n - s + 1):
            # Appending 1 resets J. Appending 0 reverses its parity.
            even, odd = odd + (prev[i] if i < len(prev) else 0), even
            row.append(even + odd)
        yield Level(s, n, row[-1], odd, row[-3] if len(row) >= 3 else 0)
        prev = row


def drop(x, limit=12):
    y, s, bits = x, 0, ''
    for _ in range(limit):
        b = y % 2
        s += b
        bits += str(b)
        y = (3 * y + 1) // 2 if b else y // 2
        if y < x:
            return y, s, bits
    return None


def check_orbits(rows):
    # Directly iterate every residue for levels 1..7 at a high lift.
    for a in rows[:7]:
        k = a.n + 1
        observed = Counter()
        for r in range(1 << k):
            first = drop((1 << (k + 6)) + r, k)
            if first and first[1] == a.s and len(first[2]) == k:
                y, _, w = first
                j = len(w) - len(w.rstrip('0')) - 1
                assert y % 3 == 1 + j % 2
                observed[j] += 1
        assert sum(observed.values()) == a.size
        assert sum(c for j, c in observed.items() if j % 2) == a.odd
        assert a.size - observed[0] - observed[1] == a.long_tail
    # A complete period of the two parity words and the initial residue mod 3.
    for a, b in product(rows[:4], repeat=2):
        k, l = a.n + 1, b.n + 1
        total = hits = 0
        for r in range(3 << (k + l)):
            x = (1 << (k + l + 6)) + r
            first = drop(x, k)
            if not first or first[1] != a.s or len(first[2]) != k:
                continue
            y = first[0]
            second = drop(y, l)
            if not second or second[1] != b.s or len(second[2]) != l:
                continue
            total += 1
            hits += (x % 3 == y % 3 == second[0] % 3)
        assert total == 3 * a.size * b.size
        assert F(hits, total) == (a.t*b.t + (1-a.t)*(1-b.t))/3


def log_bounds(x):
    # ln(x) = 2 atanh(z), with a geometric majorant on the omitted terms.
    z = F(x-1, x+1)
    m = 48
    lo = 2 * sum(z**i/i for i in range(1, 2*m, 2))
    return lo, lo + 2*z**(2*m+1)/((2*m+1)*(1-z*z))


def certify(rows, at):
    """Enclose the limits on either side of h_at, including ALL omitted mass."""
    l2, u2 = log_bounds(2)
    l3, u3 = log_bounds(3)
    unit = 10**24
    lo = (unit*l2)//u3
    assert F(lo, unit) < l2/u3 < u2/l3 < F(lo+1, unit)
    qlo, qhi = F(unit-lo-1, unit), F(unit-lo, unit)
    # Compute lower bounds on w_s in units of 1/unit by updating
    # w_s = w_(s-1) * (size_s/size_(s-1)) * p * q^(n_s-n_(s-1)-1).
    mass = unit
    prev_size, prev_n = 1, 0
    partial = odd_all = below = odd_below = 0
    cut = rows[at-1]
    for a in rows:
        b = a.n-prev_n-1
        assert b in (0, 1)
        mass = mass * a.size * lo * (unit-lo-1)**b // (prev_size * unit**(1+b))
        # Round DOWN separately for both types. Missing mass is unconstrained.
        v = mass * a.odd // a.size
        u = mass * (a.size-a.odd) // a.size
        partial += u+v
        odd_all += v
        # Compare fractional parts without computing a logarithm.
        if (3**a.s << cut.n) < (3**at << a.n):
            below += u+v
            odd_below += v
        if a.s == at:
            jump, odd_jump = u+v, v
        prev_size, prev_n = a.size, a.n
    remaining = 1/qlo - 1 - F(partial, unit)
    assert 0 < remaining < F(4, 100)
    for right in (0, 1):
        denom = 1 + F(below+right*jump, unit)
        numer = F(odd_below+right*odd_jump, unit)
        values = []
        # Unaccounted mass <= remaining. Extremize a linear-fractional
        # expression on the simplex: all of the budget in one category,
        # or none (outside and even has the same effect as none).
        # The base decreases in q, so its extrema are at the two endpoints.
        for q in (qlo, qhi):
            for inside, odd in product((0, 1), repeat=2):
                base = (1-q*(F(odd_all, unit)+odd*remaining))/(1+q)
                values.append((base+numer+inside*odd*remaining)/(denom+inside*remaining))
        yield min(values), max(values)


def check_moduli(rows, mod):
    # Independent DP for the full affine offset, reducing after each step.
    prev = {0: [1]+[0]*(mod-1)}
    for a in rows:
        row = {}
        for zeros in range(a.n-a.s+1):
            counts = list(row[zeros-1]) if zeros else [0]*mod
            if zeros in prev:
                shift = pow(2, a.s+zeros-1, mod)
                for c, count in enumerate(prev[zeros]):
                    counts[(3*c+shift) % mod] += count
            row[zeros] = counts
        assert sum(counts) == a.size
        if mod == 3:
            assert counts[2*pow(2, a.n+1, mod) % mod] == a.odd
        prev = row
    # For equal levels the two offsets must agree. If mod divides D
    # then both must vanish. The listed moduli are primes.
    d = (pow(2, a.n+1, mod)-pow(3, a.s, mod)) % mod
    if not d:
        return F(counts[0], a.size)**2
    return F(sum(c*c for c in counts), mod*a.size*a.size)


def check_other_maps():
    """Advance all positive prefixes by their actual affine offset mod a."""
    for a, sign in ((3, 1), (3, -1), (5, 1), (7, 1), (9, 1), (15, -1)):
        prev = {0: Counter({0: 1})}
        n_prev = 0
        for s in range(1, 65):
            n = (a**s).bit_length()-1
            row = {}
            for zeros in range(n-s+1):
                counts = row[zeros-1].copy() if zeros else Counter()
                for c, size in prev.get(zeros, {}).items():
                    counts[(a*c + sign*pow(2, s+zeros-1, a)) % a] += size
                row[zeros] = counts
            for d in range(2, a+1):
                if a % d:
                    continue
                order = next(i for i in range(1, d) if pow(2, i, d) == 1)
                destination = Counter()
                for c, size in counts.items():
                    destination[c*pow(2, -n-1, d) % d] += size
                first = n - n_prev - 1
                labels = [sign*pow(2, -first-2-i, d) % d for i in range(order)]
                assert set(destination).issubset(labels)
                freq = [destination[x] for x in labels]
                assert freq == sorted(freq, reverse=True)
                if any(b % order == 0 for b in range(a.bit_length()-1, n_prev-s+2)):
                    assert freq[0] > freq[1]
            prev, n_prev = row, n


def figure(rows, path):
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    from matplotlib.ticker import PercentFormatter

    rows = rows[511:]
    x = [a.h for a in rows]
    plots = [
        ('Destinations congruent to 2 modulo 3', [float(a.t) for a in rows], '#007565'),
        ('Pairs of gaps both divisible by 3', [float(a.collision) for a in rows], '#b64925'),
        ('Drops ending in at least four halvings', [a.long_tail/a.size for a in rows], '#2951a4')]
    fig, axes = plt.subplots(3, 1, figsize=(9, 8.3), sharex=True)
    fig.subplots_adjust(left=.105, right=.964, top=.815, bottom=.116, hspace=.55)
    ink = '#142942'
    fig.text(.035,.948,'First drops ordered by fractional part',color=ink,fontsize=20,weight='bold')
    fig.text(.037,.905,'Each dot is one level, from 512 to 2,048 odd inputs. The two guides mark the phases',fontsize=10.5,color=ink)
    fig.text(.037,.880,'of the 6-step and 3-step drops. The middle panel uses two consecutive drops at the same level.',fontsize=10.5,color=ink)
    for ax, (title, y, color) in zip(axes, plots):
        ax.set_title(title, loc='left', fontsize=12, color=ink, weight='bold', pad=9)
        ax.spines[:].set_visible(False)
        ax.tick_params(length=0, pad=6, colors=ink)
        ax.yaxis.set_major_formatter(PercentFormatter(1,decimals=1 if ax==axes[1] else 0))
        ax.grid(axis='y',color='#dce4e9',linewidth=.7)
        ax.set_axisbelow(True)
        for t in (2*log2(3)-3,log2(3)-1):
            ax.axvline(t,color='#8292a4',linewidth=1,ls='--')
        ax.scatter(x,y,color=color,s=6,alpha=.7,linewidths=0)
        ax.margins(y=.16)
        ax.set_xlim(0,1)
    axes[-1].set_xticks([0,2*log2(3)-3,log2(3)-1,1], ['0','0.169925','0.584963','1'])
    axes[-1].set_xlabel(r'Fractional part of $s\,\log_2 3$ for $s$ odd inputs',fontsize=11,color=ink,labelpad=11)
    fig.savefig(path,dpi=170)
    plt.close(fig)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--plot')
    args = ap.parse_args()
    if not __debug__:
        raise RuntimeError('Run without -O to enable the checks.')
    rows = list(levels(2048))
    check_orbits(rows)
    check_other_maps()
    previous = 0
    for a in rows:
        assert a.n - previous in (1, 2)
        if a.s == 3:
            assert 2*a.odd == a.size
        else:
            assert (2*a.odd-a.size)*(2*(a.n-previous)-3) > 0
        previous = a.n
    print('Direct orbits, all 2048 majority tests and 6 maps through level 64 passed.')
    print('s        phase       Pr(y=2 mod 3)     Pr(3 divides both)')
    for i in (1,2,3,4,5,6,7,8,307,666,308,667):
        a = rows[i-1]
        print(f'{i:3}   {a.h:11.8f}    {float(a.t):12.9f}       {float(a.collision):12.9f}')
    for i in (1, 2):
        for side, (low, high) in zip(('left','right'), certify(rows,i)):
            floor = (10000*low)//1
            ceil = -((-10000*high)//1)
            print(f'cut {i} {side:5}  T inside [{floor/10000:.4f}, {ceil/10000:.4f}]')
            expected = {(1, 'left'): (6093, 6249), (1, 'right'): (4290, 4399),
                        (2, 'left'): (5491, 5704), (2, 'right'): (6024, 6211)}
            assert (floor, ceil) == expected[i, side]
            if i == 1 and side == 'left':
                assert F(609,1000) < low < high < F(626,1000)
            if i == 1 and side == 'right':
                assert F(428,1000) < low < high < F(441,1000)
    for p in (3,5,11,19,23,31,83):
        value = check_moduli(rows[:128], p)
        if p == 3:
            assert value == rows[127].collision
        else:
            assert abs(p*p*value-1) < F(1, 10**10)
        print(f'p={p:2}, level 128, p^2 Pr(p divides both) = {float(p*p*value):.10f}')
    if args.plot:
        figure(rows, args.plot)


if __name__ == '__main__':
    main()
