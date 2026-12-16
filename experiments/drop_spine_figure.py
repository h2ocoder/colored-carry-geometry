"""Render the finite witness in Drop-spine-spacing.md (optional matplotlib)."""
from math import log2
from pathlib import Path

import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.ticker import StrMethodFormatter
from drop_spine_spacing import example, states, longest_match


def render():
    w = example()
    x, den = states(w)
    lengths = longest_match(x, den)
    height = [log2(v)-log2(x[0]) for v in x]+[0]
    n = len(w)
    peak = x.index(max(x))
    ink, text, rule = '#172E42', '#425A70', '#D9E2E7'
    high, low, accent = '#007869', '#C44E1D', '#624097'
    fig = plt.figure(figsize=(11.6, 7.35), dpi=144, facecolor='white')
    def label(x, y, s, size, color=ink, wt='normal', align='left'):
        fig.text(x, y, s, fontsize=size, weight=wt, ha=align, va='center', color=color)
    label(.049, .941, 'Where the longest match occurs matters', 23, wt='bold')
    label(.05, .883, 'One rational return  /  23,673 shortened steps  /  14,936 odd inputs', 13, text)

    ax = fig.add_axes([.095, .465, .854, .335])
    ax.set(xlim=(0, n), ylim=(0, 1960), yticks=[0, 500, 1000, 1500],
           xticks=[0, 4000, 8000, 12000, 16000, 20000, n])
    ax.spines[['top', 'right', 'left']].set_visible(False)
    ax.spines['bottom'].set_color(rule)
    ax.tick_params(axis='both', length=0, pad=7, colors=text, labelsize=10.5)
    ax.xaxis.set_major_formatter(StrMethodFormatter('{x:,.0f}'))
    ax.yaxis.set_major_formatter(StrMethodFormatter('{x:,.0f}'))
    ax.grid(axis='y', lw=.8, color=rule)
    ax.set_axisbelow(True)
    ax.fill_between(range(n+1), height, color='#E3F3F0', alpha=.8)
    ax.plot(height, lw=2, color=high)
    i, j = 12620, 13682
    for k in (i, j, 8, 32):
        ax.scatter([k], [height[k]], s=62, c=low if k < 100 else accent,
                   edgecolors='white', linewidth=1, zorder=4, clip_on=False)
    ax.scatter([peak], [height[peak]], s=38, color=high)
    ax.text(peak+460, 1810, 'Peak above $2^{1816}$ times the minimum', fontsize=12, va='center', color=high)
    ax.annotate('237 bits in common', xy=(j, height[j]), xytext=(15820, 1370),
                arrowprops=dict(arrowstyle='-', color=accent, shrinkB=6), ha='left',
                fontsize=12, color=accent, weight='bold')
    ax.annotate('21 bits in common', xy=(32, height[32]), xytext=(2300, 150),
                arrowprops=dict(arrowstyle='-', color=low, shrinkB=6),
                ha='left', fontsize=12, color=low, weight='bold')
    label(.05, .822, 'Doublings above the minimum', 11, text, 'bold')
    label(.95, .391, 'Shortened step', 11, text, align='right')

    def line(y):
        fig.add_artist(plt.Line2D([.05,.95], [y,y], transform=fig.transFigure, color=rule, lw=1))
    cols = [.05, .295, .51, .74]
    for pos, s in zip(cols, ['Pair of starts', 'Positions', 'Required gap', 'Actual gap']):
        label(pos, .331, s, 11, text, 'bold')
    line(.300)
    for y, color, cells in [
        (.252, accent, ['Longest match', '12,620 and 13,682', r'$3\,\cdot\,2^{237}$', r'Above $2^{1336}$']),
        (.168, low, ['Closest to failing', '8 and 32', '2,097,152', '≈ 2,159,210'])]:
        for col, (pos, s) in enumerate(zip(cols, cells)):
            label(pos, y, s, 12.6, color if col == 0 else ink, 'bold' if col == 0 else 'normal')
    line(.12)
    label(.05, .067, 'All 280,193,628 pairs clear the spacing test. The tightest pair clears it by 2.96%.', 12.4, ink)
    fig.savefig(Path(__file__).resolve().parents[1]/'research'/'drop-spine-spacing.png')
    plt.close(fig)


if __name__ == '__main__':
    render()
