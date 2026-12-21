"""Numerical checks for research/Approximate-sums.md. Requires NumPy.

Run python3 experiments/check_approximate_sums.py with assertions enabled.
These check the transfer on small examples, not the external ATG theorem.
"""

from math import ceil, log2, sqrt

import numpy as np

if __package__:
    from .adelic_windows import det, path
    from .carry_window import cutoff, lattice_record, matrix, mod_pivots, record
else:
    from adelic_windows import det, path
    from carry_window import cutoff, lattice_record, matrix, mod_pivots, record


def minor(m, lattice=False):
    k = 2*m-2
    length = cutoff(k+2)
    if lattice:
        _, code, bits = lattice_record((1, -2), length)
        bits *= 2
    else:
        code, bits = record(path(27, length))
    rows = matrix(code, bits, k, lag=2)
    ids, cols = mod_pivots(rows, 2)
    assert len(cols) == k+1
    return np.array([rows[i] for i in ids])


def apply(maps, tensor):
    return np.einsum("ai,bj,ck,ijk->abc", *maps, tensor, optimize=True)


def check_average(v):
    """Compute the exact sign mask using two independent Walsh characters.

    The expectation needs only E[s_i s_k] = [i=k] in each family. Cyclic
    translations of the common labels already give the full diagonal mean.
    """
    n = v.shape[0]
    order = 1 << (n-1).bit_length()
    h = np.array([[(-1)**bin(j & i).count("1") for i in range(n)]
                  for j in range(order)])
    products = h.T @ h
    mask = products[:, None, :] * products[None, :, :]
    diagonal = np.zeros(v.shape, dtype=np.int64)
    ind = np.arange(n)
    diagonal[ind, ind, ind] = 1
    assert np.array_equal(mask, order**2 * diagonal)
    projected = v * mask / order**2
    result = sum(np.roll(projected, (i, i, i), axis=(0, 1, 2)) for i in range(n)) / n
    np.testing.assert_allclose(result, diagonal, atol=1e-10)
    return diagonal


def check(a, rng, erase=False):
    n = len(a)
    m = (n+1)//2
    assert n == 2*m-1 and det(a.tolist()) != 0
    x = int(np.max(np.abs(a)))
    sums = np.add.outer(np.arange(m), np.arange(m))
    counts = np.bincount(sums.ravel())
    assert counts.tolist() == list(range(1, m)) + list(range(m, 0, -1))
    t0 = a[:, sums]
    if erase:
        error = t0 * (sums < 2)
    else:
        error = rng.choice([-1., 1.], size=t0.shape) / 64
    norm = np.linalg.norm
    assert norm(error) <= sqrt(m*n)/8
    # Use dyadics whose numerators still fit binary64. In the proof q may
    # be arbitrarily large. Only the recombined tensor goes through rounding.
    g = (1 << 32) * rng.choice([-1, 1], size=t0.shape)
    z = t0 - error - g
    u = z + g
    assert np.array_equal(u, t0-error)
    means = np.stack([u[:, sums == i].mean(axis=1) for i in range(n)], axis=1)
    w = np.sqrt(counts/m)
    f = means * w
    residual = u - means[:, sums]
    assert norm(a*w - f) <= sqrt(n)/8
    np.testing.assert_allclose(m * norm(a*w-f)**2 + norm(residual)**2,
                               norm(error)**2, atol=1e-10)

    left, d, vt = np.linalg.svd(f)
    r = int((d >= 1/8).sum())
    beta = min(.5, log2(1.5)/log2(3*n*x))
    assert r >= beta*n
    if erase:
        assert r == n-2
    p = vt[:r].T @ vt[:r]
    j = (vt[:r].T/d[:r]) @ left[:, :r].T / sqrt(m)
    ju = np.einsum("ab,bij->aij", j, u)
    np.testing.assert_allclose(j @ means, p/np.sqrt(counts), atol=1e-10)
    assert norm(j, 2) <= 8/sqrt(m) and norm(ju)**2 <= r+n

    indices = np.arange(n)
    fourier = np.exp(2j*np.pi*np.outer(indices, indices)/n) / sqrt(n)
    maps = (fourier.conj(), fourier[:, :m], fourier[:, :m])

    def trace(y):
        return np.einsum("iii->", y)

    predicted = np.diag(p) @ np.sqrt(counts/n)
    np.testing.assert_allclose(trace(apply(maps, ju)), predicted, atol=1e-10)
    assert predicted >= beta**1.5*n/4
    traces, terms = [], []
    for pattern in ((0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)):
        factors = [b.imag if flag else b.real for b, flag in zip(maps, pattern)]
        factors[0] = (-1 if any(pattern) else 1) * factors[0]
        terms.append(factors)
        traces.append(trace(apply(factors, ju)))
    np.testing.assert_allclose(sum(traces), predicted, atol=1e-10)
    factors = terms[np.argmax(traces)]
    assert max(traces) >= predicted/4 - 1e-10
    factors[0] = (n/max(traces)) * (factors[0] @ j)
    v = apply(factors, u)
    bound = 128*beta**(-1.5)
    assert norm(factors[0], 2) <= bound and norm(v)**2 <= 512*n/beta**3
    target = check_average(v)
    eps = 1/8
    samples = 1 << ceil(log2(2048/(eps**2 * beta**3)))
    assert (norm(v)**2-n)/samples <= eps**2*n/4
    t = ceil(log2(32*bound*n**2*x/eps))
    rounded = [np.rint(b * 2**t) / 2**t for b in factors]
    assert max(norm(b-c, 2) for b, c in zip(rounded, factors)) <= n/2**t
    vr = apply(rounded, u)
    assert norm(v-vr) <= eps*sqrt(n)/2
    # An explicit average on these small cases fits the sampling budget.
    # Pad to a power of two by choosing the translations as evenly as possible.
    order = 1 << (n-1).bit_length()
    reps = samples // order**2
    assert reps >= n
    diag = np.einsum("iii->i", vr)
    averaged = (reps//n)*diag.sum() + sum(np.roll(diag, i) for i in range(reps % n))
    assert norm(averaged/reps - np.einsum("iii->i", target)) <= eps*sqrt(n)
    return {"dimension": n, "kept": r}


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable checks.")
    generator = np.random.default_rng(734)
    tri = np.eye(33, dtype=int) - np.eye(33, k=-1, dtype=int) - np.eye(33, k=-2, dtype=int)
    print("seed 27", check(minor(5), generator))
    print("expanding line", check(minor(16, True), generator))
    print("erased sums", check(np.eye(31, dtype=int), generator, erase=True))
    print("triangular", check(tri, generator))
    for size in (3, 5, 7, 11, 15, 21, 31):
        sample = generator.integers(-3, 4, size=(size, size))
        while det(sample.tolist()) == 0:
            sample = generator.integers(-3, 4, size=(size, size))
        check(sample, generator)
    print("7 additional integral minors checked")
