"""Inference-only, single sequence. Inputs are [heads, dimension], keys after RoPE."""

from functools import lru_cache
from pathlib import Path
import ctypes as ct
import numpy as np
from residues import residue_sites
from scipy.spatial import cKDTree


def lattice(warp=True):
    """256 closest sites of Z[omega] about a half-step center, in opposite pairs."""
    a, b = np.mgrid[-16:17, -16:17].reshape(2, -1)
    x, y = a - 0.5 - b * 0.5, b * np.sqrt(3) / 2
    half = (y > 0) | ((y == 0) & (x > 0))
    p = np.stack([x[half], y[half]], axis=1)
    r2 = np.round((p * p).sum(1), 8)
    p = p[np.argsort(r2, kind="stable")[:128]]
    p = np.concatenate((p, -p))
    if warp:
        # Uniform area ranks -> radial quantiles of N(0, 2I), the high-rate
        # point density for squared error in two dimensions. Keep shell ties.
        r = np.linalg.norm(p, axis=1)
        _, idx, counts = np.unique(r.round(8), return_inverse=True, return_counts=True)
        u = (counts.cumsum() - 0.5 * counts)[idx] / len(r)
        p *= (np.sqrt(-4 * np.log1p(-u)) / r)[:, None]
    else:
        p *= 3.25 / np.linalg.norm(p, axis=1).max()
    return p.astype("f")


def scalar_grid(bits=4):
    # Lloyd-Max quantizer for a standard normal distribution.
    from scipy.special import ndtr

    z = np.linspace(-2.8, 2.8, 2**bits)
    for _ in range(250):
        edges = np.r_[-np.inf, (z[1:] + z[:-1]) / 2, np.inf]
        z = -np.diff(np.exp(-(edges**2) / 2)) / (
            np.sqrt(2 * np.pi) * np.diff(ndtr(edges))
        )
    return np.stack(np.meshgrid(z, z), axis=-1).reshape(-1, 2).astype("f")


@lru_cache(None)
def basis(d):
    q, r = np.linalg.qr(np.random.default_rng(713).standard_normal((d, d)))
    return (q * np.sign(r.diagonal())).astype("f")


@lru_cache(maxsize=2)
def candidate_grid(mode):
    """Eight candidates per cell, certified against the ninth closest point.

    At most sqrt(D) before rounding the RMS. Rounding the denominator to
    FP16 can increase this by at most 1.5x even for subnormals. Thus +/-18
    covers finite FP16 inputs up to D=128. Use finer cells near the origin.
    """
    codec = Codec(64, mode)
    tables = []
    for width, step in [(64, 0.125), (144, 0.25)]:
        axis = (np.arange(width) + 0.5 - width / 2) * step
        centers = np.stack(np.meshgrid(axis, axis), axis=-1).reshape(-1, 2)
        dist, codes = codec.tree.query(centers, k=9)
        active = (
            np.ones(len(centers), bool)
            if width == 64
            else np.max(abs(centers), axis=1) >= 3.875  # include boundary cells
        )
        # Triangle inequality: a possible winner at any point of this
        # square is at most two cell radii beyond the center's best site.
        if np.any(dist[active, 8] <= dist[active, 0] + np.sqrt(2) * step + 1e-5):
            raise ValueError("eight sites do not cover this codebook")
        tables.append(np.sort(codes[:, :8], axis=1).astype("B"))
    return np.concatenate(tables)


class Codec:
    def __init__(self, d, mode="carry"):
        if d <= 0 or d % 2:
            raise ValueError("need a positive even head dimension")
        self.d, self.mode = d, mode
        self.bits = 3 if mode in ("residue3", "normal3") else 4
        if self.bits == 3 and d % 8:
            raise ValueError("3-bit mode requires dimensions divisible by eight")
        self.width = d * self.bits // 8
        self.rotation = basis(d)
        if mode in ("carry", "uniform"):
            self.book = lattice(mode == "carry")
        elif mode in ("residue3", "residue4"):
            self.book = residue_sites(self.bits).astype("f")
        elif mode in ("normal", "normal3"):
            self.book = scalar_grid(self.bits)
        elif mode == "int4":
            z = np.arange(16) - 7.5
            self.book = np.stack(np.meshgrid(z, z), axis=-1).reshape(-1, 2).astype("f")
        else:
            raise ValueError(mode)
        self.tree = cKDTree(self.book)

    def enable_grid(self):
        if self.mode not in ("carry", "uniform", "residue3", "residue4") or hasattr(
            self, "grid"
        ):
            return
        lib = ct.CDLL(str(Path(__file__).with_name("kernel.so")))
        self.grid = np.zeros((80, 80, 16), dtype="B")
        lib.build_grid.argtypes = [ct.c_int] + [ct.c_void_p] * 2
        lib.build_grid.restype = None
        lib.build_grid(len(self.book), self.book.ctypes.data, self.grid.ctypes.data)
        self.lookup = lib.nearest
        self.lookup.argtypes = [ct.c_size_t, ct.c_int] + [ct.c_void_p] * 4
        self.lookup.restype = None

    def encode(self, x):
        """Encode already rotated vectors, independently per token and KV head."""
        if x.shape[-1] != self.d:
            raise ValueError("wrong vector dimension")
        if self.mode == "int4":
            scale = np.max(abs(x), axis=-1, keepdims=True) / 7.5
        else:
            scale = np.sqrt(np.mean(x * x, axis=-1, keepdims=True))
        scale = np.maximum(scale, 2**-24).astype("e")
        if not np.all(np.isfinite(scale)):
            raise ValueError("nonfinite or out-of-range scale")
        z = x / scale.astype("f")
        if self.mode in ("int4", "normal", "normal3"):
            bins = self.book[: 2**self.bits, 0]
            i = np.searchsorted((bins[1:] + bins[:-1]) / 2, z).astype("B")
            codes = i[..., ::2] | (i[..., 1::2] << self.bits)
        elif hasattr(self, "grid"):
            z = np.ascontiguousarray(z, dtype="f")
            codes = np.empty(z.size // 2, dtype="B")
            self.lookup(
                codes.size,
                len(self.book),
                z.ctypes.data,
                self.book.ctypes.data,
                self.grid.ctypes.data,
                codes.ctypes.data,
            )
        else:
            # cKDTree may choose either side of a Voronoi boundary. Use the
            # smallest code on ties, as in the native and Triton searches.
            pairs = z.reshape(-1, 2)
            distances, indices = self.tree.query(pairs, k=2)
            codes = indices[:, 0].astype("B")
            for i in np.flatnonzero(distances[:, 0] == distances[:, 1]):
                codes[i] = np.argmin(
                    np.sum((self.book.astype("d") - pairs[i]) ** 2, axis=1)
                )
        if self.bits == 3:
            a, b, c, d = codes.reshape(-1, 4).T
            codes = np.stack(
                (a | (b << 6), (b >> 2) | (c << 4), (c >> 4) | (d << 2)), axis=1
            )
        return codes.reshape(*x.shape[:-1], self.width), scale[..., 0]

    def decode(self, codes, scale):
        if self.bits == 3:
            a, b, c = codes.reshape(-1, 3).T
            codes = np.stack(
                (a & 63, (a >> 6) | ((b & 15) << 2), (b >> 4) | ((c & 3) << 4), c >> 2),
                axis=1,
            ).reshape(*codes.shape[:-1], self.d // 2)
        return self.book[codes].reshape(*codes.shape[:-1], self.d) * scale[
            ..., None
        ].astype("f")


def softmax(x):
    e = np.exp(x - x.max(axis=-1, keepdims=True))
    return e / e.sum(axis=-1, keepdims=True)


@lru_cache(None)
def native_kernel():
    fn = ct.CDLL(str(Path(__file__).with_name("kernel.so"))).attention
    fn.restype = None
    fn.argtypes = [ct.c_int] * 8 + [ct.c_void_p] * 7
    return fn


@lru_cache(None)
def native_stream():
    fn = ct.CDLL(str(Path(__file__).with_name("kernel.so"))).stream
    fn.argtypes = [ct.c_int] * 8 + [ct.c_void_p] * 9
    fn.restype = ct.c_int
    return fn


class Cache:
    """Preallocated cache for one layer. Current token counts toward recent."""

    def __init__(
        self, capacity, heads, d, codec=None, sinks=4, recent=16, native=False
    ):
        if min(capacity, heads, d, recent) < 1 or sinks < 0:
            raise ValueError("invalid cache size")
        if codec and codec.d != d:
            raise ValueError("codec dimension mismatch")
        self.codec, self.capacity, self.n = codec, capacity, 0
        self.h, self.d = heads, d
        self.sinks = min(sinks, capacity) if codec else capacity
        self.recent = recent
        hot = min(capacity, self.sinks + recent)
        cold = capacity - hot
        self.hot = np.empty((2, heads, hot, d), "e").transpose(2, 0, 1, 3)
        self.codes = np.empty(
            (2, heads, cold, codec.width if codec else 0), "B"
        ).transpose(2, 0, 1, 3)
        self.scales = np.empty((2, heads, cold), "e").transpose(2, 0, 1)
        self.fn = native_kernel() if native else None
        self.fused = (
            native
            and d in (64, 128)
            and (codec is None or codec.mode in ("carry", "uniform", "residue4"))
        )

        if native and codec:
            codec.enable_grid()

    @property
    def nbytes(self):
        return self.hot.nbytes + self.codes.nbytes + self.scales.nbytes

    def chunk(self, q, k, v):
        """Process [tokens,heads,dimension] with the same eviction rule as step."""
        if (
            q.ndim != 3
            or not len(q)
            or q.shape[1] == 0
            or q.shape[1] % self.h
            or q.shape[2] != self.d
            or k.shape != (len(q), self.h, self.d)
            or v.shape != k.shape
        ):
            raise ValueError("incompatible sequence or head dimensions")
        if len(q) > self.capacity - self.n:
            raise IndexError("cache full")
        if not self.fused:
            return np.stack([self.step(*xs) for xs in zip(q, k, v)])
        q = np.ascontiguousarray(q, dtype="f")
        kv = np.ascontiguousarray(np.stack([k, v], axis=1), dtype="f")
        if self.codec:
            q = q @ self.codec.rotation
            kv = kv @ self.codec.rotation
        return self._stream(q, kv)

    def _stream(self, q, kv):
        count, nq, _ = q.shape
        out = np.empty_like(q)
        book = self.codec.book if self.codec else q
        grid = self.codec.grid if self.codec else self.codes
        status = native_stream()(
            self.n,
            count,
            self.sinks,
            len(self.hot),
            len(self.codes),
            self.h,
            nq,
            self.d,
            *(
                x.ctypes.data
                for x in (
                    q,
                    kv,
                    self.hot,
                    self.codes,
                    self.scales,
                    book,
                    grid,
                    out,
                    self._work(nq // self.h),
                )
            ),
        )
        if status:
            raise ValueError("invalid stream or nonfinite scale")
        self.n += count
        return out @ self.codec.rotation.T if self.codec else out

    def step(self, q, k, v):
        """Append K,V and attend. Q heads may be a multiple of KV heads."""
        if self.n == self.capacity:
            raise IndexError("cache full")
        if (
            k.shape != (self.h, self.d)
            or v.shape != k.shape
            or q.ndim != 2
            or q.shape[1] != self.d
            or len(q) == 0
            or len(q) % self.h
        ):
            raise ValueError("incompatible query/key/value heads")
        t = self.n
        kv = np.stack([k, v]).astype("f", copy=False)
        q = np.ascontiguousarray(q, dtype="f")
        if self.codec:
            kv = kv @ self.codec.rotation
            q = q @ self.codec.rotation
        if self.fused:
            return self._stream(q[None], kv[None])[0]
        slot = t if t < self.sinks else self.sinks + (t - self.sinks) % self.recent
        if t >= len(self.hot):
            j = t - len(self.hot)
            self.codes[j], self.scales[j] = self.codec.encode(
                self.hot[slot].astype("f")
            )
        self.hot[slot] = kv
        self.n += 1
        a = min(self.n, len(self.hot))
        b = self.n - a
        if self.fn:
            out = np.empty_like(q)
            book = self.codec.book if self.codec else q
            self.fn(
                self.codec.bits if self.codec else 4,
                a,
                b,
                len(self.hot),
                len(self.codes),
                self.h,
                len(q),
                self.d,
                *(
                    x.ctypes.data
                    for x in (
                        q,
                        self.hot,
                        self.codes,
                        self.scales,
                        book,
                        out,
                        self._work(len(q) // self.h),
                    )
                ),
            )
        else:
            # Readable oracle. Production path streams codes in kernel.cpp.
            x = self.hot[:a].astype("f")
            if b:
                x = np.concatenate(
                    [x, self.codec.decode(self.codes[:b], self.scales[:b])]
                )
            g = q.reshape(self.h, -1, self.d)
            w = softmax(np.einsum("hgd,thd->hgt", g, x[:, 0]) / self.d**0.5)
            out = np.einsum("hgt,thd->hgd", w, x[:, 1]).reshape(q.shape)
        return out @ self.codec.rotation.T if self.codec else out

    def _work(self, group):
        needed = self.capacity * (
            group if group in (3, 4) and self.d in (64, 128) and self.codec else 1
        )
        if not hasattr(self, "scratch") or self.scratch.size < needed:
            self.scratch = np.empty(needed, "f")
        return self.scratch
