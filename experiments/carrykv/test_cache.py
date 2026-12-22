import unittest
import numpy as np
from cache import Codec, Cache, lattice
from residues import words, residue_sites
from stories import parallel_attention, Model, DEFAULT


class Tests(unittest.TestCase):
    def test_lattice(self):
        for warp in (False, True):
            p = lattice(warp)
            self.assertEqual(len(np.unique(p, axis=0)), 256)
            np.testing.assert_array_equal(p[:128], -p[128:])

    def test_word_residues(self):
        # Independent forward iteration of each of the four symbols. The
        # first symbol is the least significant base-four digit in words().
        colors = ((0, 0), (1, 0), (0, 1), (-1, -1))
        for bits in (3, 4):
            modulus = 2**bits
            self.assertEqual(len(np.unique(residue_sites(bits), axis=0)), 4**bits)
            for label, (a, b, s) in enumerate(words(bits)):
                inv = pow(3 ** int(s), -1, modulus)
                x, y = -int(a) * inv % modulus, -int(b) * inv % modulus
                for i in range(bits):
                    u, v = colors[(label >> (2 * i)) & 3]
                    self.assertEqual((x % 2, y % 2), (u % 2, v % 2))
                    m = 3 if (u or v) else 1
                    x, y = (m * x + u) // 2, (m * y + v) // 2
        self.assertEqual(len(np.unique(words(4)[:, :2], axis=0)), 250)

    def test_encoding(self):
        x = np.random.default_rng(7).normal(size=(100, 48)).astype("f")
        x[0] = 0
        for name in ("uniform", "carry", "int4", "normal"):
            codec = Codec(48, name)
            c, s = codec.encode(x)
            self.assertEqual(c.nbytes + s.nbytes, 2600)
            y = codec.decode(c, s)
            self.assertTrue(np.isfinite(y).all())
            self.assertLess(np.mean((y - x) ** 2), 0.025)
            dist = ((x[1].reshape(-1, 1, 2) - s[1] * codec.book) ** 2).sum(-1)
            np.testing.assert_allclose(
                dist.min(1), dist[np.arange(24), c[1]], atol=1e-6
            )

    def test_grid(self):
        x = np.random.default_rng(34).normal(size=(2000, 128)).astype("f")
        x[0] = 0
        x[1, 1:] = 0  # exercises far-outside-grid fallback
        for name in ("carry", "uniform", "residue4", "residue3"):
            c = Codec(128, name)
            a = c.encode(x)
            c.enable_grid()
            b = c.encode(x)
            np.testing.assert_array_equal(a[0], b[0])
            np.testing.assert_array_equal(a[1], b[1])

    def test_streaming(self):
        rng = np.random.default_rng(31)
        for d in (14, 24, 48, 128):
            q, k, v = rng.normal(size=(3, 60, 2, d)).astype("f")
            for mode in [None, "carry", "normal", "int4", "uniform", "residue4"] + (
                ["normal3", "residue3"] if d % 8 == 0 else []
            ):
                codec = Codec(d, mode) if mode else None
                ref = parallel_attention(q, k, v, codec)
                for native in (False, True):
                    cache = Cache(60, 2, d, codec, native=native)
                    out = np.stack([cache.step(*args) for args in zip(q, k, v)])
                    np.testing.assert_allclose(out, ref, atol=2e-6)
                    with self.assertRaises(IndexError):
                        cache.step(q[0], k[0], v[0])

    def test_gqa(self):
        rng = np.random.default_rng(22)
        for length, sink, tail in ((4, 5, 3), (44, 0, 1), (51, 1, 3)):
            for codec in (None, Codec(32)):
                small = Cache(length, 2, 32, codec, sink, tail, native=True)
                full = Cache(length, 6, 32, codec, sink, tail)
                for _ in range(length):
                    q = rng.normal(size=(6, 32))
                    k, v = rng.normal(size=(2, 2, 32))
                    np.testing.assert_allclose(
                        small.step(q, k, v),
                        full.step(q, k.repeat(3, 0), v.repeat(3, 0)),
                        atol=2e-6,
                    )

    def test_bad_inputs(self):
        with self.assertRaises(ValueError):
            Codec(10, "residue3")
        c = Cache(8, 2, 64, Codec(64))
        with self.assertRaises(ValueError):
            c.step(np.zeros((3, 64)), np.zeros((2, 64)), np.zeros((2, 64)))
        self.assertEqual(c.n, 0)

    def test_size(self):
        self.assertEqual(Cache(256, 6, 48, Codec(48)).nbytes, 6 * (20 * 192 + 236 * 52))
        self.assertEqual(Cache(256, 6, 48).nbytes, 256 * 6 * 192)

    @unittest.skipUnless((DEFAULT / "stories15M.bin").exists(), "download model first")
    def test_model(self):
        m = Model()
        ids = m.tok.encode(
            "Once upon a time there was a little rabbit. He lived in a small house by the forest with his two sisters. The sisters liked to play outside every day."
        )
        for codec in (None, Codec(48)):
            ref = m.forward(ids, codec)
            c = m.caches(codec)
            result = np.concatenate([m.forward([i], caches=c) for i in ids])
            np.testing.assert_allclose(result[:20], ref[:20], atol=0.05)
            self.assertLess(np.mean(abs(result - ref)), 0.05)


if __name__ == "__main__":
    unittest.main()
