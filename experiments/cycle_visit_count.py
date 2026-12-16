"""Integer/rational certificate for research/Cycle-visit-count.md.

From the repository root run python3 experiments/cycle_visit_count.py.
No cycle search, floating-point tests or external libraries.
"""
from fractions import Fraction as F
from itertools import accumulate
from operator import add, mul
from math import comb

MINIMUM_BITS = 71
SUFFIX = 44
WEIGHTS = {0:210, 1:10, 3:17, 5:20, 8:15, 12:16, 16:16, 20:14, 24:11,
           28:13, 32:11, 36:22, 40:28, 44:70}  # units of 1/1000
GRID = 4096
CAP = 12*GRID
LAST = 640
SCALE = 10**15


def upper_log3(x):
    # For 1 <= x <= 2 the logarithm expansion has a geometric tail.
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    return 2*(z+z**3/3+z**5/5+z**7/(7*(1-z*z)))/F(1098,1000)


def shell_constants():
    # For fixed residue w modulo 2^L we have x/2^L = q+u, u=w/2^L.
    # One q mod 3 is excluded. Bound the largest possible sum of
    # f(q+u)/(q+u) on each subinterval of u via exact rational bounds.
    assert 2*sum(F(1,(2*j+1)*2**(2*j+1)) for j in range(5)) > F(1098,1000)
    assert 2**100000 < 3**63093  # log_3(2)<0.63093
    ans = {}
    grid = 256
    for length in [67,68,69,70]:
        best = F(0)
        for i in range(grid):
            bins = [F(0),F(0),F(0)]
            for q in range(max(3, 1 << (MINIMUM_BITS-length)),18):
                lo, hi = q+F(i,grid), q+F(i+1,grid)
                top = upper_log3(min(F(2), hi/3, 18/lo))
                bins[q%3] += top/lo
            best = max(best,sum(bins)-min(bins))
        ans[length] = F(1+int(best*10**6),10**6)
    return ans


def suffix_counts():
    # Read the final J decisions from right to left. Track count of
    # ones r and the penalty index q, rounded down and capped.
    a = [0]*(CAP+1)
    a[WEIGHTS[0]*GRID//1000] = 1
    rows = [a]
    for j in range(1,SUFFIX+1):
        rows.append([0]*(CAP+1))
        for r in range(j,-1,-1):
            row = rows[r]
            if r:
                row = list(map(add, row, rows[r-1]))
            shift = min(CAP, WEIGHTS.get(j,0)*GRID*3**r//(1000 << j))
            if shift:
                row = [0]*shift + row[:CAP-shift] + [sum(row[CAP-shift:])]
            rows[r] = row
        assert sum(map(sum,rows)) == 1 << j
    # Cumulative zeroth and first moments give the sum of the
    # positive part of a linear function at every threshold.
    return [(list(accumulate(row)),list(accumulate(map(mul,range(CAP+1),row))))
            for row in rows]


def pre_counts(length, powers):
    # Prefixes begin with a one. When the power of two is <=1 no
    # restriction is active, so start with the binomial counts.
    n = length-SUFFIX
    first = max(1,length-MINIMUM_BITS)
    counts = [0]+[comb(first-1,k-1) for k in range(1,first+1)]
    for j in range(first,n+1):
        if j > first:
            counts = list(map(add,counts+[0],[0]+counts))
        threshold = 1 << (MINIMUM_BITS+j-length)
        for s in range(j+1):
            if 19*powers[s] >= threshold:
                break
            counts[s] = 0
    return counts


def certify():
    H = shell_constants()
    print('Upper shell multipliers times 10^6:',*[int(h*10**6) for h in H.values()])
    suffix = suffix_counts()
    power = [3**s for s in range(LAST+1)]
    rounded = 0
    for length in range(67,LAST+1):
        prefixes = pre_counts(length,power)
        # For a total of s ones the surviving prefix count depends
        # only on s-r. Reject s incompatible with the final minimum.
        for s in range(length+1):
            if 19*power[s] < 1 << MINIMUM_BITS:
                continue
            den = GRID*power[s]
            cutoff = min(CAP,(den-1) >> length)
            if cutoff < WEIGHTS[0]*GRID//1000:
                continue
            val = 0
            for r in range(max(0,s-(length-SUFFIX)),min(s,SUFFIX)+1):
                count, moment = suffix[r]
                val += prefixes[s-r]*(den*count[cutoff] - (moment[cutoff]<<length))
            if val:
                h = H[min(length,70)]
                num = SCALE*h.numerator*val
                divisor = h.denominator*(den << length)
                rounded += (num+divisor-1)//divisor
    # (1+sqrt(3))/(2*sqrt(2)) < 967/1000 by squaring twice.
    assert (4*F(967,1000)**2-2)**2 > 3
    tail = 3*F(967,1000)**(LAST+1)/(1-F(967,1000))
    total = F(rounded,SCALE)+tail
    # Output coefficient 0.631 includes the perturbation of the log
    # and the correction to the ratio of consecutive values.
    eps = F(1,10**15)
    assert F(72,3 << MINIMUM_BITS) < eps/2
    assert (1+eps)*(F(63093,100000)+2*eps) < F(631,1000)
    factor = 3-F(473,1000)*F(631,1000)*(4+F(1,10**12))
    assert sum(WEIGHTS.values()) == 473
    print('Finite residual upper bound times 10^15:',rounded)
    bound = total/factor
    print('Drift upper bound times 10^6 (rounded up):',1+int(bound*10**6))
    assert bound < F(49835,10**6) < F(1,20)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    certify()
