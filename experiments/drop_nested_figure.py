"""Render research/drop-nested-conflict.png using matplotlib (optional)."""
from math import gcd
from pathlib import Path
import matplotlib as mpl
mpl.use("Agg")
from matplotlib import pyplot as plt
from matplotlib.patches import FancyArrowPatch, FancyBboxPatch
from matplotlib.path import Path as Curve


def orbit(t):
    x = 2431 + 8192*t
    path = [x]
    for bit in "1111111000010":
        assert x % 2 == int(bit)
        x = (3*x+1)//2 if x % 2 else x//2
        path.append(x)
    assert min(path[1:-1]) > path[0] > path[-1]
    return path


def gap_gcd(t, j, pair):
    path = orbit(t)
    starts = [i for i in range(j)
              if path[i] % 2 and path[j] < path[i] == min(path[i:j])]
    assert starts == pair
    return gcd(*(path[i]-path[j] for i in starts))


def render():
    ink, gray, rule = "#102943", "#455E73", "#D5DFE6"
    teal, rust = "#007568", "#AE4319"
    fig = plt.figure(figsize=(10, 6.65), dpi=140)
    ax = fig.add_axes((0, 0, 1, 1), xlim=(0, 100), ylim=(0, 66.5))
    ax.axis("off")

    def label(x, y, txt, size, color=ink, bold=False, align="left"):
        ax.text(x, y, txt, ha=align, va="center", fontsize=size, color=color,
                fontweight="bold" if bold else "normal", fontfamily="DejaVu Sans")

    label(4, 62, "Two landings inside one first drop", 23, bold=True)
    label(4, 57.7, "Start at 2,431 + 8,192 t.  Each arrow ends at the first value below its start.", 13, gray)
    base = 40.9

    def pos(i):
        return 5.8 + 6.8*i

    groups = [(10, [2, 3], 1, "Inner", teal, 11.75),
              (13, [0, 11], -1, "Outer", rust, 5.4)]
    ax.plot([pos(0), pos(13)], [base, base], lw=2, color=rule)
    colors = [gray]*14
    for j, pair, sign, title, col, row in groups:
        for k, i in enumerate(pair):
            colors[i] = colors[j] = col
            h = (10.8 if k == 0 else (6.8 if sign > 0 else 5.4))*sign
            a, b = pos(i), pos(j)+(0.77 if not k else -0.77)
            pts = [(a, base+1.55*sign), (a, base+h),
                   (b, base+h), (b, base+1.95*sign)]
            ax.add_patch(FancyArrowPatch(path=Curve(pts, [1, 4, 4, 4]),
                         arrowstyle="-|>", color=col, lw=2.2, mutation_scale=15))
        label((pos(pair[0])+pos(j))/2, base+sign*10.9,
              f"{title}  ·  {pair[0]} and {pair[1]} land at {j}", 14, col, True, "center")
        for t in range(7):
            hit = gap_gcd(t, j, pair) % 7 == 0
            assert hit == (t == (2 if j == 10 else 3))
            cx = 31 + t*10
            ax.add_patch(FancyBboxPatch((cx-4.3, row-2.6), 8.6, 5.2,
                         boxstyle="round,pad=0,rounding_size=0.8",
                         facecolor=col if hit else "#F0F4F7", edgecolor="none"))
            label(cx, row, "YES" if hit else "–", 13,
                  "white" if hit else "#718395", True, "center")
        label(4, row, title+" pair", 14, col, True)
    for i, col in enumerate(colors):
        active = col != gray
        ax.scatter(pos(i), base, s=500 if active else 405,
                   facecolor=col if active else "#F0F4F7", edgecolor="none", zorder=3)
        label(pos(i), base, str(i), 12, "white" if active else gray, active, "center")
    label(50, 26.7, "The numbers mark positions after shortened Collatz steps.", 11.5, gray, align="center")
    ax.plot([4, 96], [24.1, 24.1], color=rule, lw=1)
    label(4, 21, "Are both start-to-landing differences divisible by 7?", 16, bold=True)
    label(4, 16.6, "t modulo 7", 12.5, gray, True)
    for t in range(7):
        label(31+10*t, 16.6, str(t), 13, gray, True, "center")
    fig.savefig(Path(__file__).resolve().parents[1]/"research"/"drop-nested-conflict.png",
                facecolor="white", metadata={"Software": "matplotlib"})
    plt.close(fig)


if __name__ == "__main__":
    render()
