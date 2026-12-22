"""Compare literal four-symbol carries with the derived pair codec."""

import json
import numpy as np
from scipy.spatial import cKDTree
from cache import lattice, scalar_grid


from residues import words, residue_sites, cartesian


def normalized(seed, n):
    x = np.random.default_rng(seed).standard_normal((n, 64))
    return (x / np.sqrt(np.mean(x * x, axis=1, keepdims=True))).reshape(-1, 2)


def run():
    a, b, _ = words().T
    raw = cartesian(a, b)
    # Same single global multiplier tuning procedure, on separate vectors.
    train, test = normalized(101, 512), normalized(102, 8192)
    result = {}
    for mode, book in [
        ("literal", raw),
        ("residue", residue_sites()),
        ("uniform", lattice(False)),
        ("normal", scalar_grid()),
        ("carry", lattice()),
    ]:
        tree = cKDTree(book)

        def error(data, scale):
            distances = tree.query(data / scale)[0] * scale
            return float(np.mean(distances**2) / 2)

        scales = np.geomspace(1.8, 18.0, 101) / np.linalg.norm(book, axis=1).max()
        scale = min(scales, key=lambda z: error(train, z))
        result[mode] = dict(
            distinct=len(np.unique(book, axis=0)),
            scale=float(scale),
            test_mse=error(test, scale),
            default_mse=error(test, 1.0),
        )
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    run()
