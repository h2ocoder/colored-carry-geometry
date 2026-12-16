"""Exact certificate for research/Cycle-expanded-difference.md. Python 3.10+."""
from bisect import bisect_right
from fractions import Fraction as F
from functools import cache
from math import prod
from pathlib import Path
import subprocess
import tempfile

import cycle_height_improve as height
from cycle_phase_pair import P, Q, preliminary, words

FUTURE = 680
K = 100000
U = 10**7
E = (1441*Q+9999)//10000
LIMIT = 29*P//100
ODD = {2:1, 3:2, 5:3}
CHOICES = {2:2, 3:3, 5:8}


@cache
def spans(n):
    """Shortest spans of j+1 points among the possible outlier shifts."""
    m = n+FUTURE+2
    shifts = sorted(i*Q % P for i in range(m))
    doubled = shifts + [x+P for x in shifts]
    result = [min(doubled[i+j]-doubled[i] for i in range(m)) for j in range(m)]
    assert result == sorted(result)
    return result


@cache
def arcs(n):
    """Propose arcs with unmarked endpoints of the past."""
    start = -n*Q % P
    cuts = sorted(-i*Q % P for i in range(n+1)) + [P]
    result = []
    for a in cuts:
        lo = a+E+U
        if lo >= P-U or a < start <= lo+U:
            continue
        first = bisect_right(cuts, a)
        last = bisect_right(cuts, a+LIMIT)
        o = (lo+n*Q)//P
        total = words(n,o)
        for j in range(bisect_right(cuts, lo+U), min(last+1,len(cuts))):
            width = min(cuts[j]-U-lo, LIMIT-E-2*U)
            if width*50000 <= P:
                continue
            if start in cuts[first:j]:
                break
            g = j-first
            if g > min(o-n, 2*n-o):
                continue
            distinct = total*4**g//3**g
            losses = bisect_right(spans(n), width+2*U)
            volume = K*(width*50000-P)-losses*50000*Q
            if volume > 0:
                need = (50000*Q*K*distinct+volume-1)//volume
                result.append((need,lo,width,distinct,o,losses))
    return sorted(result)


def choose(lower,cap):
    """Shrink a proposed arc to require just one collision of pasts."""
    bits = lower.bit_length()
    best = None
    for n in range(max(5,bits*6//10-12),bits*7//10+1):
        for need,lo,span,distinct,o,losses in arcs(n):
            if need > lower:
                break
            num = P*K*lower+50000*Q*(distinct*K+losses*lower)
            den = 50000*K*lower
            width = (num+den-1)//den
            assert width <= span
            top = 812*cap*(2*P+lo+width)*width//(2000*P*P*3**o)
            proposal = top,n,lo,lo+width
            if best is None or proposal < best:
                best = proposal
    assert best is not None
    return best


def schedule(lo,hi,start,end):
    """Make one list of units covering all references in this arc."""
    def marked(i):
        return lo-E-U < i*Q % P < hi+U

    def count(i):
        assert not marked(i)
        return -((lo-i*Q)//P)

    units = []
    i = start
    while i < end:
        jump = 2 if marked(i+1) else 1
        odd = count(i+jump)-count(i)
        assert odd == 3 if jump == 2 else odd in (1,2)
        units.append(jump+odd)
        i += jump
    assert i == end or (start == 0 and i == end+1)
    return tuple(units)


def verify(lower,cap):
    """Verify every property of the selected arc independently of the search."""
    top,n,lo,hi = choose(lower,cap)
    width = hi-lo
    assert 1 <= n <= FUTURE and E+U <= lo < hi <= P-U
    assert P < 50000*width and width+E+2*U <= LIMIT
    past = schedule(lo,hi,-n,0)
    o = sum(ODD[t] for t in past)
    distinct = prod(CHOICES[t] for t in past)
    losses = bisect_right(spans(n), width+2*U)
    volume = K*(50000*width-P)-50000*Q*losses
    assert lower*volume >= 50000*Q*K*distinct
    assert top == 812*cap*(2*P+hi)*width//(2000*P*P*3**o)
    assert 0 <= top < 1 << 63
    return (o,schedule(lo,hi,0,FUTURE)),top


def serialize(o,future,top):
    """Group successive units for lookup. Send the updated slope after each group."""
    packets = []
    block = []
    for length in future:
        if sum(block)+length > 13:
            packets.append(block)
            block = []
        block.append(length)
    packets.append(block)
    mask = (1 << 64)-1
    line = [top, 3**o & mask, len(packets)]
    elapsed = 0
    for group in packets:
        elapsed += sum(group)
        o += sum(ODD[t] for t in group)
        slope = (3**o << 64) >> elapsed
        line.extend((''.join(map(str,group)), (slope >> 64) & mask, slope & mask))
    return ' '.join(map(str,line))


def check():
    preliminary()
    height.BITS = 111
    assert 221**10000 < (200**10000 << 1441) and E*10000 >= 1441*Q
    assert (FUTURE+1)*(F(Q,P*(P+1))+F(2,1 << 71)) < F(U,P)
    assert LIMIT < min(Q % P,P-Q % P)
    jobs = {}
    for number,(lower,cap) in enumerate(height.ranges(),1):
        key,top = verify(lower,cap)
        jobs[key] = max(jobs.get(key,0),top)
    data = '\n'.join(serialize(o,w,t) for (o,w),t in jobs.items())
    print('Ranges',number,'distinct schedules with stride',len(jobs),
          'differences',sum(jobs.values()),'largest list',max(jobs.values()),flush=True)
    src = Path(__file__).with_suffix('.cpp')
    with tempfile.TemporaryDirectory() as temp:
        exe = Path(temp)/'forward'
        subprocess.run(['c++','-O3','-std=c++17',src,'-o',exe],check=True)
        result = subprocess.run([exe],input=data,text=True,capture_output=True)
        if result.returncode:
            raise RuntimeError(result.stderr)
        count,total,peak = map(int,result.stdout.split())
        assert (count,total) == (len(jobs),sum(jobs.values()))
        print('Last packet tested ends at or before block',peak)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    check()
