"""Proof checks and optional figure for the first-drop phase recovery theorem.

Python 3.10+. The default run uses only exact integer and rational arithmetic.
Pass --plot OUTPUT.png to render the finite data (requires matplotlib).
"""
import argparse
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb
from drop_gap_phases import levels, log_bounds

# lo/scale < A=log_2(3)-1 < hi/scale. The width is one unit.
scale = 10**30
l2, u2 = log_bounds(2)
l3, u3 = log_bounds(3)
lo = (scale * l3) // u2 - scale
hi = lo + 1
assert F(lo, scale) < l3/u2 - 1 < u3/l2 - 1 < F(hi, scale)
assert F(lo, scale).denominator > 10000
assert 58*scale < 100*lo and 100*hi < 59*scale


def endpoint_rows(N, x, right=False):
    """x is a scaled approximation to the starting height. No equality except exact zero.
    For a cut h_s the uncertainty before rounding is at most s+N units.
    All nonzero height decisions below have margin >10000 units.
    """
    row = [(1, 0, 0, 0)]
    for n in range(1, N + 1):
        m, rem = divmod(x+n*scale, scale+lo)
        assert rem == 0 or min(rem, scale+lo-rem) > 10000
        if rem == 0 and not right:
            m -= 1
        assert 0 <= m <= len(row)
        row.append((0, 0, 0, 0))
        out = [(1, n % 2, 1, int(n >= 2))]
        for k in range(1, m+1):
            a, b, c, d = row[k-1]
            e, f, g, h = row[k]
            out.append((a+e, b+f, c+g, d+h))
        row = out
    return row


def determinants(row, k):
    u, v, w, z = row[k]
    r, s, t, l = row[k+1]
    return v*r-s*u, w*r-t*u, z*r-l*u


def check_pascal():
    # The seven cells, evaluated immediately to the right of their left endpoints.
    order = [1, 3, 5, 7, 2, 4, 6]
    cuts = sorted({lo} | {k*(scale+lo) - n*scale
                          for k in range(1, 11) for n in range(k, 11)
                          if lo < k*(scale+lo)-n*scale < lo+scale})
    assert cuts == [lo + ((k-1)*lo) % scale for k in order]
    for x in cuts:
        row = endpoint_rows(10, x, True)
        ds = []
        for k in range(2, len(row)-1):
            v, w, z = determinants(row, k)
            assert 0 < v <= min(w,z) and max(w,z) <= 200*v
            ds.append(v)
        print('N=10 odd-count minors', ds)
    for a, b, parity in product((0, 1), repeat=3):
        if b > a:
            continue
        # All seven polynomials have degree at most 5. Nonnegative forward
        # differences at t=5 certify nonnegativity on every integer t >= 5.
        polys = []
        for t in range(5, 11):
            n = 2*t+parity
            c2 = comb(n, 2)-a
            o2 = t*(t-1+parity)
            c3 = comb(n, 3)-a*(n-2)-(1-a)-2*b
            o3 = F(t*(t-1)*(4*t-5+6*parity), 6)-b
            row = [None, None, (c2, o2, comb(n-1,2), comb(n-2,2)),
                   (c3, o3, comb(n-1,3)-b, comb(n-2,3))]
            v, w, z = determinants(row, 2)
            polys.append([3*v-comb(n,3), t*c3-n*o3, c3-2*o3,
                          w-v, z-v, 200*v-w, 200*v-z])
        for col in zip(*polys):
            while col:
                assert col[0] >= 0
                col = [b-a for a, b in zip(col, col[1:])]
    print('Pascal propagation checks passed for all N >= 10.')


@lru_cache(None)
def powers(N):
    """Outward bounds on scale**8 times A**k, for k up to N."""
    r = [scale**8]
    s = r.copy()
    for _ in range(N):
        r.append(r[-1]*lo//scale)
        s.append((s[-1]*hi+scale-1)//scale)
    return r, s


def sign_test(s, n, right, N, target):
    """Return an interval enclosing a positive multiple of T(h_s ±)-target."""
    x = s*(scale+lo) - n*scale
    row = endpoint_rows(N, x, right)
    low, high = powers(N)
    # Scale by A to the power len(row)-1-k after removing a common factor.
    # Wald bounds: y <= mu H(y) <= y+A. Include one-sided values.
    left = upper = 0
    for k, (count, odd, _, _) in enumerate(row):
        i = len(row)-1-k
        yl = x + N*scale - k*(scale+lo)
        assert yl >= 0
        c = max(0, yl - abs(s-k)) * low[i]
        d = (yl + abs(s-k) + hi) * high[i]
        f = target.denominator
        # With no down step yet either eventual parity is possible.
        v = (odd if k else 0)*f - count*target.numerator
        w = (odd if k else 1)*f - count*target.numerator
        left += min(v*c, v*d)
        upper += max(w*c, w*d)
    return left, upper


def check_sides(rows):
    # Endpoints are rationals in units of 10^-5.
    enclosure = {
        1: ((61942,61946),(43450,43453)),
        2: ((56146,56149),(61446,61450)),
        3: ((43420,43423),(43921,43924)),
        4: ((61510,61517),(61756,61765)),
        5: ((43910,43914),(43872,43876)),
        6: ((61803,61809),(61930,61936)),
    }
    for s, pairs in enclosure.items():
        for right, (a, b) in enumerate(pairs):
            assert sign_test(s, rows[s-1].n, right, 384, F(a,100000))[0] > 0
            assert sign_test(s, rows[s-1].n, right, 384, F(b,100000))[1] < 0
        t = rows[s-1].t
        upward = s in (2,3,4,6)
        assert (t*100000 > pairs[0][1] if upward else t*100000 < pairs[0][0])
        print('Cut', s, 'left/right T brackets, in units of 1e-5', pairs)
    assert enclosure[2][0][1]+enclosure[1][1][1] < 100000
    assert enclosure[3][0][0]+enclosure[2][1][0] > 100000
    print('Certified separation of the four ordered phase intervals.')


def check_orbits(rows):
    for a in rows:
        x = a.s*(scale+lo) - a.n*scale
        row = endpoint_rows(a.n, x, True)
        assert len(row) == a.s+1
        c, o, _, v = row[-1]
        assert (c, o, v) == (a.size, a.odd, a.long_tail)
    print('Forward and reversed counts agree through level', len(rows))


def verify_decoder(rows):
    """Induction base for decoding two preceding ordinary-length spacings."""
    m = 20
    # x is in (A, alpha). The cuts partition all height decisions through
    # time 20. Also include the three branch boundaries and the seam at 1.
    cuts = sorted({lo, scale, 2*lo, 3*lo-scale}
                  | {k*(scale+lo)-n*scale for k in range(1,m+1)
                     for n in range(k,m+1)
                     if lo <= k*(scale+lo)-n*scale < lo+scale})
    assert min(y-x for x,y in zip(cuts,cuts[1:]+[lo+scale])) > 10000
    bounds = [0,0,0]
    for x in cuts:
        group = 0 if 3*lo-scale <= x < 2*lo else (1 if x < 3*lo-scale else 2)
        row = endpoint_rows(m,x,True)
        bounds[group] = max(bounds[group], max(F(w-o,w) for w,o,_,_ in row[1:]))
    assert bounds[:2] == [F(2822,4995),F(2471,4320)]
    print('Maximum 1-r at time 20 by phase group:', *bounds)
    # Named bounds on the majority imply the two cuts on the collision rate.
    collision = lambda u: (u**2 + (1-u)**2)/3
    cut1, cut2 = F(16951, 100000), F(172,1000)
    assert collision(F(2822,4995)) < cut1 < collision(1-F(43453,100000))
    assert collision(F(2471,4320)) < cut2 < collision(F(61446,100000))
    assert rows[13].n-1 > m
    lengths = [r.s+r.n+1 for r in rows]
    for i,a in enumerate(rows[7:],7):
        actual = lengths[i-2]-lengths[i-3], lengths[i-1]-lengths[i-2]
        value = a.collision
        assert value != cut1 and value != cut2
        decoded = (2,3) if value < cut1 else ((3,3) if value < cut2 else (3,2))
        assert decoded == actual
        if a.s <= 13:
            print('Level',a.s,'length',lengths[i],'collision',value,'previous spacings',decoded)
    print('Verified decoder through level',len(rows))


def figure(path):
    """The exact finite probabilities, plotted with floating-point coordinates."""
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    from matplotlib.ticker import FuncFormatter
    from math import log2
    from matplotlib.patches import Rectangle

    ink = '#112d44'
    gray = '#486074'
    colors = ['#335caa', '#008471', '#a35c09', '#913984']
    a = log2(3)
    cuts = [0, 2*a-3, a-1, 3*a-4, 1]
    order = [2,4,3,1]
    points = list(levels(4096))[2047:]
    groups = [[(r.h, 100*float(r.collision)) for r in points
               if cuts[i] < r.h < cuts[i+1]] for i in range(4)]
    fig = plt.figure(figsize=(9.6,8.1),facecolor='white')
    def label(x,y,t,size=11,c=ink,**kw):
        fig.text(x,y,t,fontsize=size,color=c,**kw)
    label(.037,.945,'A shared factor of 3 reveals the preceding spacings',18,weight='bold')
    label(.038,.903,'Both drops have the same number of odd inputs. Each dot gives the exact fraction of',11,gray)
    label(.038,.877,'starts in the limiting sample for which both drop distances are divisible by 3.',11,gray)
    left, width = .126, .835
    for i,(x,y) in enumerate(zip(cuts,cuts[1:])):
        color = colors[order[i]-1]
        X = left + width*x
        Y = width*(y-x)
        fig.add_artist(Rectangle((X+.001,.792),Y-.002,.047,transform=fig.transFigure,
                                 linewidth=0,facecolor=color))
        label(X+Y/2,.815,['2 then 3','3 then 2','3 then 3','2 then 3'][i],10.5,'white',ha='center',va='center',weight='bold')
    for x,txt in zip(cuts,('0','0.169925','0.584963','0.754888','1')):
        label(left+width*x,.758,txt,10,gray,ha='center')
    label(.025,.814,'Spacings',10,weight='bold',va='center')

    def panel(y0,y1,b,h,yt,decimals):
        ax=fig.add_axes([left,b,width,h])
        for i,group in enumerate(groups):
            color = colors[order[i]-1]
            ax.axvspan(cuts[i],cuts[i+1],facecolor=color,alpha=.045,linewidth=0)
            xx,yy=zip(*group)
            ax.scatter(xx,yy,color=color,s=6,linewidth=0,zorder=3)
        ax.spines[:].set_visible(False)
        ax.set_xlim(0,1)
        ax.set_ylim(y0,y1)
        ax.set_xticks(cuts[1:4],labels=['','',''])
        ax.set_yticks(yt)
        ax.yaxis.set_major_formatter(FuncFormatter(lambda y, pos: f'{y:.{decimals}f}%'))
        ax.tick_params(length=0,pad=8,labelcolor=gray,labelsize=10)
        ax.grid(axis='y',color='#d9e1e5',linewidth=.65)
        ax.grid(axis='x',color='#9aaab8',linewidth=.8,ls='--')
        return ax

    top=panel(16.872,17.68,.510,.223,[16.9,17.1,17.3,17.5],1)
    top.text(.383,17.33,'3 then 2',color=colors[3],fontsize=13,weight='bold',ha='center')
    top.text(.383,17.165,'Highest probability',color=colors[3],fontsize=10,ha='center')
    label(.038,.448,'A closer look at the three lower ranges',13,weight='bold')
    low=panel(16.906,16.961,.195,.225,[16.91,16.92,16.93,16.94,16.95,16.96],2)
    low.text(.37,16.932,'Above this scale',color=gray,fontsize=10,ha='center')
    for x,t,y in [(.080,2,16.924),(.66,3,16.946),(.875,1,16.921)]:
        low.text(x,y,'3 then 3' if t==3 else '2 then 3',fontsize=10,color=colors[t-1],ha='center',weight='bold')
    low.set_xticks(cuts,labels=['0','0.169925','0.584963','0.754888','1'])
    low.grid(axis='x',visible=False)
    for x in cuts[1:4]:
        low.axvline(x,color='#9aaab8',ls='--',lw=.8)
    low.set_xlabel(r'Phase $h_s$   ·   fractional part of $s\,\log_2 3$',labelpad=10,color=ink,fontsize=11)
    label(.038,.050,'Each dot represents a level with 2,048 to 4,096 odd inputs per drop. The colored labels give the two gaps',9.8,gray)
    label(.038,.026,'between the preceding three dropping lengths, counted in ordinary Collatz operations.',9.8,gray)
    fig.savefig(path,dpi=175)
    plt.close(fig)


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--plot')
    args = ap.parse_args()
    rows = list(levels(192))
    check_pascal()
    check_sides(rows)
    check_orbits(rows)
    verify_decoder(list(levels(4096)))
    if args.plot:
        figure(args.plot)


if __name__ == '__main__':
    main()
