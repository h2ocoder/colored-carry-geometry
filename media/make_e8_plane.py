"""Project the same 240 E8 roots in the two carry models.

Run from any directory with Python 3.9+. The reflection orbits, change of
basis, sections and edges use exact arithmetic. Trigonometry is used only
for the two-dimensional drawing.
"""

from cmath import exp
from itertools import combinations
from math import pi
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "experiments"))
from check_e8_carries import BINARY, TERNARY, W, binary_roots, ternary_roots
from e8_carries import TRIPLES, matvec, root


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def coxeter(x):
    for r in BINARY:
        k, rem = divmod(dot(x, r), 2)
        if rem:
            raise ArithmeticError("nonintegral root pairing")
        x = tuple(a-k*b for a, b in zip(x, r))
    return x


def ternary_signature(x):
    linear = tuple(2*x[i]-x[i ^ 1] for i in range(8))
    return tuple(2*dot(linear, r) for r in TERNARY)


def plane():
    """Coordinates in the frequency-one eigenplane of the Coxeter element."""
    targets = {ternary_signature(x): x for x in ternary_roots()}
    labels = {root(c) + (0, 0): c for c in TRIPLES}
    roots = []
    for x in sorted(binary_roots()):
        # Six times each inner product with the corresponding simple root.
        t = targets.pop(tuple(3*dot(x, r) for r in BINARY))
        w = matvec(W, x)
        z = 0j
        y = x
        for j in range(30):
            if j == 15:
                assert y == tuple(-a for a in x)
            z += y[0] * exp(2j*pi*j/30)
            y = coxeter(y)
        assert y == x
        roots.append(dict(binary=x, ternary=t, plane=z,
                          d7=w[7] == 0, d6=w[7] == w[1] == 0,
                          e6=t[6:] == (0, 0), label=labels.get(t)))
    scale = max(abs(v["plane"]) for v in roots)
    for v in roots:
        v["plane"] /= scale
    assert len(roots) == 240 and not targets
    assert all(abs(a["plane"]-b["plane"]) > 1e-5 for a, b in combinations(roots, 2))
    assert len({round(abs(r["plane"]), 8) for r in roots}) == 8
    assert [sum(bool(r[k]) for r in roots) for k in ("d7", "d6", "e6", "label")] == [
        84, 60, 72, 27]
    return roots


def edges(roots, part):
    sub = [r for r in roots if r[part]]
    return [(a, b) for a, b in combinations(sub, 2) if dot(a["binary"], b["binary"]) == 2]


def svg():
    roots = plane()
    ink, muted, teal, purple, copper = "#142D3C", "#49606F", "#006F69", "#615091", "#B34710"
    out = ['<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="618" '
           'viewBox="0 0 1200 618" role="img" aria-labelledby="title desc">',
           '<title id="title">Two sections of the E8 root lattice</title>',
           '<desc id="desc">Two Coxeter projections of the same 240 roots. '
           'The left highlights the 60 roots left by the two Walsh zeros. '
           'The right highlights the 72 roots of the equal-charge color section, '
           'including the 27 simultaneous color triples.</desc>',
           '<rect width="1200" height="618" rx="12" fill="#F8FAF9"/>',
           '<path d="M600 36V582" stroke="#D5DFE1"/>']

    def label(x, y, s, size, color, weight=400):
        out.append(f'<text x="{x}" y="{y}" text-anchor="middle" font-size="{size}" '
                   f'font-weight="{weight}" fill="{color}" '
                   f'font-family="DejaVu Sans,Arial,sans-serif">{s}</text>')

    for center, name, subhead, part, emphasis, base, dark, caption in [
        (300, "A cube of scalar states", "Binary parity code", "d7", "d6", "#6CAFA9", teal,
         "84 roots in D₇   ·   60 in D₆ after a second zero"),
        (900, "Three synchronized colorings", "Ternary charge code", "e6", "label", purple, copper,
         "72 roots in E₆   ·   27 active color triples")]:
        label(center, 38, subhead.upper(), 15, muted, 600)
        label(center, 73, name, 27, ink, 700)
        x0, y0, radius = center, 331, 218

        def coord(r):
            z = r["plane"] * radius
            return f'{x0+z.real:.2f}', f'{y0-z.imag:.2f}'

        for distance in sorted({round(abs(v["plane"]), 8) for v in roots}):
            out.append(f'<circle cx="{x0}" cy="{y0}" r="{radius*distance:.2f}" '
                       'stroke="#D9E1E3" stroke-width=".65" fill="none"/>')
        for subset, color, opacity, weight in [(part, base, .11, .8), (emphasis, dark, .27, 1)]:
            lines = []
            for a, b in edges(roots, subset):
                x, y = coord(a)
                u, v = coord(b)
                lines.append(f"M{x} {y}L{u} {v}")
            out.append(f'<path stroke="{color}" stroke-width="{weight}" stroke-opacity="{opacity}" '
                       f'fill="none" d="{"".join(lines)}"/>')
        for r in sorted(roots, key=lambda r: bool(r[part])+bool(r[emphasis])):
            color, size = ((dark, 5.6) if r[emphasis] else
                           (base, 4.1) if r[part] else ("#B7C6CB", 2.7))
            x, y = coord(r)
            out.append(f'<circle cx="{x}" cy="{y}" r="{size}" fill="{color}" '
                       'stroke="white" stroke-width="1.05"/>')
        label(center, 592, caption, 18, ink, 600)
    return "\n".join(out+["</svg>", ""])


if __name__ == "__main__":
    Path(__file__).with_name("e8-sections.svg").write_text(svg(), encoding="utf-8")
