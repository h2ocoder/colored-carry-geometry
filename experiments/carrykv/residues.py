import numpy as np


def words(bits=4):
    # Row = (A-G, B-G, s); append 0, 1, omega, omega^2 to a word.
    table = np.zeros((1, 3), dtype=int)
    for j in range(bits):
        prev = table * [3, 3, 1]
        table = np.vstack(
            [
                table,
                *[
                    prev + [a * 2**j, b * 2**j, 1]
                    for a, b in ((1, 0), (0, 1), (-1, -1))
                ],
            ]
        )
    return table


def cartesian(a, b):
    return np.column_stack((a - b * 0.5, b * np.sqrt(3) / 2))


def residue_sites(bits=4):
    modulus = 2**bits
    # z = -C / 3^s mod 2^bits. The odd multiplier has an inverse modulo 2^bits.
    a, b, s = words(bits).T
    inverse = np.array([pow(3 ** int(k), -1, modulus) for k in s])
    u, v = (-a * inverse) % modulus, (-b * inverse) % modulus
    assert len(np.unique(modulus * u + v)) == modulus**2
    # Among translates of each residue, take the one closest to (1/2,0).
    reps = np.stack(
        [
            cartesian(u + i - 0.5, v + j)
            for i in (-modulus, 0, modulus)
            for j in (-modulus, 0, modulus)
        ]
    )
    best = (reps**2).sum(-1).argmin(0)
    p = reps[best, np.arange(len(u))]
    r = np.linalg.norm(p, axis=1)
    _, idx, count = np.unique(r.round(8), return_inverse=True, return_counts=True)
    quant = (count.cumsum() - 0.5 * count)[idx] / len(r)
    return p * (np.sqrt(-4 * np.log1p(-quant)) / r)[:, None]
