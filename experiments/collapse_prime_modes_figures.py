#!/usr/bin/env python3
"""Figures for research/Collapse-and-prime-modes.md. Standard library only.

Reads experiments/collapse_prime_modes_results.json and writes

    media/collapse-candidate-shapes.svg   the eight candidate numerators for T^3(7) as Matula trees
    media/collapse-entropy-curve.svg      entropy between a number and its parity record, L = 12

    python3 experiments/collapse_prime_modes_figures.py
"""
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = json.loads((ROOT / "experiments" / "collapse_prime_modes_results.json").read_text())

FONT = "system-ui, -apple-system, 'Segoe UI', 'DejaVu Sans', sans-serif"
BG, INK, MUTED = "#fbfaf6", "#163645", "#48616a"
GRID, AXIS = "#e6e4dc", "#c3c9c5"
BLUE, ORANGE = "#257de0", "#f47230"       # categorical slots 1 and 2, validated on this surface
WASH = "#cce3fd"
NEUTRAL_EDGE, NEUTRAL_NODE = "#b5c9ca", "#8fa6a8"
SUP = str.maketrans("0123456789", "⁰¹²³⁴⁵⁶⁷⁸⁹")


def text(x, y, s, size=15, fill=INK, weight=400, anchor="start"):
    s = s.replace("&", "&amp;").replace("<", "&lt;")
    return (f'<text x="{x:.1f}" y="{y:.1f}" font-family="{FONT}" font-size="{size}" fill="{fill}" '
            f'font-weight="{weight}" text-anchor="{anchor}">{s}</text>')


def header(w, h, label):
    return [f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" '
            f'role="img" aria-label="{label}"><rect width="{w}" height="{h}" fill="{BG}"/>']


# ------------------------------------------------------------------ Matula trees
def primes_upto(n):
    sieve = [True] * (n + 1)
    out = []
    for p in range(2, n + 1):
        if sieve[p]:
            out.append(p)
            for m in range(p * p, n + 1, p):
                sieve[m] = False
    return out


PRIMES = primes_upto(1000)
INDEX = {p: i + 1 for i, p in enumerate(PRIMES)}


def tree(n):
    """Matula tree of n as nested lists: one child per prime factor, carrying the tree of its index."""
    kids, p = [], 2
    while n > 1:
        while n % p == 0:
            kids.append(tree(INDEX[p]))
            n //= p
        p += 1
    return sorted(kids, key=lambda t: (size(t), repr(t)))


def size(t):
    return 1 + sum(size(c) for c in t)


def place(t, depth, cursor, nodes, edges, at_root=False):
    """Leaves take consecutive slots. A parent sits over the middle of its children."""
    me = len(nodes)
    nodes.append(None)
    if not t:
        x = cursor[0]
        cursor[0] += 1
    else:
        xs = []
        for c in t:
            child = place(c, depth + 1, cursor, nodes, edges)
            xs.append(nodes[child][0])
            edges.append((me, child, depth == 0 and not c))
        x = (xs[0] + xs[-1]) / 2
    nodes[me] = (x, depth)
    return me


def factor_label(factors):
    if len(factors) == 1:
        return "prime"
    parts = []
    for p in sorted(set(factors)):
        e = factors.count(p)
        parts.append(str(p) + (str(e).translate(SUP) if e > 1 else ""))
    return " · ".join(parts)


def candidate_shapes():
    ex = DATA["A_selection"]["example"]
    rows = ex["branches"]
    W, H = 1080, 560
    out = header(W, H, "Eight candidate numerators for three Collatz steps from 7, drawn as Matula trees. "
                       "Only 208 has at least three leaves at its root, and 208 divided by 8 is 26.")
    out.append(text(28, 37, "Three steps from 7: eight candidate shapes, one with enough leaves", 25, INK, 650))
    out.append(text(28, 67, "Each history gives a numerator 3ˢ·7 + carry. A leaf at the root is one factor 2. "
                            "Halving three times needs three.", 17, MUTED))
    x0, pw = 28, 128
    top, dy = 168, 46
    for i, r in enumerate(rows):
        cx = x0 + pw * i + pw / 2
        if r["selected"]:
            out.append(f'<rect x="{x0 + pw * i + 4}" y="96" width="{pw - 8}" height="322" rx="10" '
                       f'fill="{WASH}" fill-opacity="0.5"/>')
        out.append(text(cx, 126, " ".join(r["word"]), 17, INK, 600, "middle"))
        nodes, edges, cursor = [], [], [0]
        place(tree(r["numerator"]), 0, cursor, nodes, edges)
        span = cursor[0] - 1
        dx = min(20.0, (pw - 28) / span) if span else 0.0
        px = lambda n: (cx + (n[0] - span / 2) * dx, top + n[1] * dy)
        for a, b, root_leaf in edges:
            (xa, ya), (xb, yb) = px(nodes[a]), px(nodes[b])
            out.append(f'<line x1="{xa:.1f}" y1="{ya:.1f}" x2="{xb:.1f}" y2="{yb:.1f}" '
                       f'stroke="{BLUE if root_leaf else NEUTRAL_EDGE}" stroke-width="{2.4 if root_leaf else 2}" '
                       f'stroke-linecap="round"/>')
        root_leaves = {b for a, b, flag in edges if flag}
        for j, n in enumerate(nodes):
            x, y = px(n)
            if j == 0:
                out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="6.5" fill="{INK}" stroke="{BG}" stroke-width="2"/>')
            else:
                fill = BLUE if j in root_leaves else NEUTRAL_NODE
                out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="5" fill="{fill}" stroke="{BG}" stroke-width="2"/>')
        out.append(text(cx, 384, str(r["numerator"]), 20, INK, 600, "middle"))
        out.append(text(cx, 407, factor_label(r["factors"]), 15, MUTED, 400, "middle"))
    groups = [(0, 4, "wrong at step 1", "no leaf at the root"), (4, 2, "wrong at step 2", "one leaf at the root"),
              (6, 1, "wrong at step 3", "two leaves"), (7, 1, "the true history", "208 / 8 = 26")]
    for start, count, line1, line2 in groups:
        xa, xb = x0 + pw * start + 10, x0 + pw * (start + count) - 10
        out.append(f'<line x1="{xa}" y1="436" x2="{xb}" y2="436" stroke="{AXIS}" stroke-width="1.5" '
                   f'stroke-linecap="round"/>')
        mid = (xa + xb) / 2
        out.append(text(mid, 460, line1, 15, INK, 600, "middle"))
        out.append(text(mid, 481, line2, 15, MUTED, 400, "middle"))
    out.append(f'<circle cx="35" cy="521" r="5" fill="{BLUE}" stroke="{BG}" stroke-width="2"/>')
    out.append(text(48, 526, "leaf at the root (a factor 2).  History digits, left to right: 1 = triple and add 2ʲ "
                             "at step j, 0 = keep.  The digits of the true history are the parities of 7, 11, 17.",
                    14, MUTED))
    out.append("</svg>")
    (ROOT / "media" / "collapse-candidate-shapes.svg").write_text("\n".join(out) + "\n")


# ------------------------------------------------------------------ entropy curve
def entropy_curve():
    curves = DATA["C_entanglement"]["control_L12"]
    S3, S5 = curves["3"]["S"], curves["5"]["S"]
    L, kmax, ymax = 12, len(S3) - 1, 12
    W, H = 1080, 600
    left, right, top, bottom = 76, 880, 128, 520
    X = lambda k: left + (right - left) * k / kmax
    Y = lambda s: bottom - (bottom - top) * s / ymax
    out = header(W, H, "Entanglement entropy between a number and its parity record for the uniform superposition "
                       "of 1 to 4096. For 3x+1 it rises to 9.07 bits at step 12 and drains to one bit. "
                       "For 5x+1 it stays near 10.7 bits.")
    out.append(text(28, 37, "The record fills in L steps. After that the number drains into it.", 25, INK, 650))
    out.append(text(28, 67, "Uniform superposition of 1 … 4096, so L = 12. Entanglement entropy between the number "
                            "and its parity record.", 17, MUTED))
    out.append(text(left - 48, top - 22, "bits", 15, MUTED))
    for s in range(0, ymax + 1, 2):
        out.append(f'<line x1="{left}" y1="{Y(s):.1f}" x2="{right}" y2="{Y(s):.1f}" '
                   f'stroke="{AXIS if s == 0 else GRID}" stroke-width="1"/>')
        out.append(text(left - 12, Y(s) + 5, str(s), 15, MUTED, 400, "end"))
    for k in range(0, kmax + 1, 25):
        out.append(f'<line x1="{X(k):.1f}" y1="{bottom}" x2="{X(k):.1f}" y2="{bottom + 6}" stroke="{AXIS}" stroke-width="1"/>')
        out.append(text(X(k), bottom + 26, str(k), 15, MUTED, 400, "middle"))
    out.append(text((left + right) / 2, bottom + 54, "step k", 15, MUTED, 400, "middle"))

    # reference lines: the time k = L and the leading-order triangle from log 2 and log 3
    up, down = 0.5 * math.log2(3), 1 - 0.5 * math.log2(3)
    dash = f'stroke="{MUTED}" stroke-width="1.5" stroke-dasharray="6 4" fill="none"'
    out.append(f'<line x1="{X(L):.1f}" y1="{Y(0):.1f}" x2="{X(L):.1f}" y2="{top - 6}" {dash}/>')
    out.append(text(X(L) + 8, top - 10, "k = L: the record holds all 12 bits", 15, MUTED))
    out.append(f'<polyline points="{X(0):.1f},{Y(0):.1f} {X(L):.1f},{Y(up * L):.1f} {X(L + up * L / down):.1f},{Y(0):.1f}" {dash}/>')
    kx, ky = X(62), Y(7.6)
    out.append(f'<line x1="{kx:.1f}" y1="{ky - 5:.1f}" x2="{kx + 34:.1f}" y2="{ky - 5:.1f}" {dash}/>')
    out.append(text(kx + 44, ky, "leading order: +0.79, then −0.21 bits per step", 15, MUTED))

    for S, color in ((S5, ORANGE), (S3, BLUE)):
        pts = " ".join(f"{X(k):.1f},{Y(v):.1f}" for k, v in enumerate(S))
        out.append(f'<polyline points="{pts}" fill="none" stroke="{color}" stroke-width="2" '
                   f'stroke-linejoin="round" stroke-linecap="round"/>')
        out.append(f'<circle cx="{X(kmax):.1f}" cy="{Y(S[-1]):.1f}" r="5" fill="{color}" stroke="{BG}" stroke-width="2"/>')
    out.append(f'<circle cx="{X(L):.1f}" cy="{Y(S3[L]):.1f}" r="5" fill="{BLUE}" stroke="{BG}" stroke-width="2"/>')
    out.append(text(X(L) + 34, Y(S3[L]) - 16, f"peak {S3[L]:.2f} bits", 15, INK, 600))

    out.append(text(right + 14, Y(S5[-1]) - 2, "5x + 1", 15, INK, 600))
    out.append(text(right + 14, Y(S5[-1]) + 18, f"{S5[-1]:.1f} bits, does not drain", 15, MUTED))
    out.append(text(right + 14, Y(S3[-1]) - 12, "3x + 1", 15, INK, 600))
    out.append(text(right + 14, Y(S3[-1]) + 8, "one bit left:", 15, MUTED))
    out.append(text(right + 14, Y(S3[-1]) + 28, "the phase of 1 → 2 → 1", 15, MUTED))
    out.append("</svg>")
    (ROOT / "media" / "collapse-entropy-curve.svg").write_text("\n".join(out) + "\n")


if __name__ == "__main__":
    candidate_shapes()
    entropy_curve()
    print("wrote media/collapse-candidate-shapes.svg and media/collapse-entropy-curve.svg")
