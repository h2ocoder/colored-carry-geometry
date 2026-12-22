"""Small NumPy reader for the legacy llama2.c stories15M checkpoint."""

from pathlib import Path
import struct
import numpy as np
from cache import Cache, softmax

DEFAULT = Path(__file__).resolve().parent / "weights"


class Tokenizer:
    def __init__(self, folder):
        self.scores, self.words = [], []
        with open(folder / "tokenizer.bin", "rb") as f:
            f.read(4)
            for _ in range(32000):
                score, n = struct.unpack("<fi", f.read(8))
                self.scores.append(score)
                self.words.append(f.read(n).decode())
        self.ids = {s: i for i, s in enumerate(self.words)}

    def encode(self, s):
        ids = []
        for ch in " " + s:
            if ch in self.ids:
                ids.append(self.ids[ch])
            else:
                ids.extend(i + 3 for i in ch.encode())
        while True:
            best, pos = -np.inf, None
            for i, (a, b) in enumerate(zip(ids, ids[1:])):
                j = self.ids.get(self.words[a] + self.words[b])
                if j is not None and self.scores[j] > best:
                    best, pos, token = self.scores[j], i, j
            if pos is None:
                return [1] + ids
            ids[pos : pos + 2] = [token]

    def decode(self, ids):
        return "".join(self.words[i] for i in ids if i > 2).lstrip(" ")


def norm(x, w):
    return x / np.sqrt(np.mean(x * x, axis=-1, keepdims=True) + 1e-5) * w


def rotate(x, phase):
    z = x.reshape(*x.shape[:-1], -1, 2)
    a = z[..., 0] + 1j * z[..., 1]
    return np.ascontiguousarray(a * phase).view("f").reshape(x.shape)


def parallel_attention(q, k, v, codec, sinks=4, recent=16):
    """Teacher forcing. Substitute the compressed copy only when old enough."""
    n, h, d = k.shape
    if codec:
        q, k, v = [x @ codec.rotation for x in (q, k, v)]
    k, v = [x.astype("e").astype("f") for x in (k, v)]
    time = np.arange(n)
    lag = time[:, None] - time[None, :]

    def heads(x):
        if x.shape[1] != q.shape[1]:
            x = x.repeat(q.shape[1] // h, axis=1)
        return x.transpose(1, 0, 2)

    scores = heads(q) @ heads(k).transpose(0, 2, 1)
    if codec:
        old = (lag >= recent) & (time[None, :] >= sinks)
        kc, vc = [codec.decode(*codec.encode(x)) for x in (k, v)]
        scores = np.where(old, heads(q) @ heads(kc).transpose(0, 2, 1), scores)
    w = softmax(np.where(lag >= 0, scores / d**0.5, -np.inf))
    if codec:
        out = (w * old) @ heads(vc) + (w * ~old) @ heads(v)
        return out.transpose(1, 0, 2) @ codec.rotation.T
    return (w @ heads(v)).transpose(1, 0, 2)


class Model:
    def __init__(self, folder=DEFAULT):
        with open(folder / "stories15M.bin", "rb") as f:
            d, m, layers, h, g, v, n = struct.unpack("<7i", f.read(28))
            if (d, m, layers, h, g, v, n) != (288, 768, 6, 6, 6, 32000, 256):
                raise ValueError("expected the legacy stories15M checkpoint")
            self.g = g
            self.d, self.h, self.layers, self.n = d // h, h, layers, n

            def read(*shape):
                return np.fromfile(f, "<f4", np.prod(shape)).reshape(shape)

            self.emb = read(v, d)
            self.an = read(layers, d)
            self.wq, self.wk, self.wv, self.wo = [read(layers, d, d) for _ in range(4)]
            self.fn = read(layers, d)
            self.w1, self.w2, self.w3 = (
                read(layers, m, d),
                read(layers, d, m),
                read(layers, m, d),
            )
            self.final = read(d)
            self.phase = read(n, 1, d // h // 2) + 1j * read(n, 1, d // h // 2)
        self.tok = Tokenizer(folder)

    def caches(self, codec=None, native=True):
        return [
            Cache(self.n, self.g, self.d, codec, native=native)
            for _ in range(self.layers)
        ]

    def rope(self, x, phase):
        return rotate(x, phase)

    def forward(self, ids, codec=None, caches=None, last=None):
        pos = caches[0].n if caches else 0
        if len(ids) + pos > self.n or (caches and len(ids) != 1):
            raise ValueError("invalid sequence length")
        x = self.emb[np.asarray(ids)]
        phase = self.phase[pos : pos + len(ids)]
        for i in range(self.layers):
            z = norm(x, self.an[i])
            q, k, v = [
                (z @ w[i].T).reshape(len(ids), -1, self.d)
                for w in (self.wq, self.wk, self.wv)
            ]
            q, k = self.rope(q, phase), self.rope(k, phase)
            if caches:
                a = caches[i].step(q[0], k[0], v[0])
            else:
                a = parallel_attention(q, k, v, codec)
            x = x + a.reshape(x.shape) @ self.wo[i].T
            z = norm(x, self.fn[i])
            u = z @ self.w1[i].T
            x = x + ((u / (1 + np.exp(-u))) * (z @ self.w3[i].T)) @ self.w2[i].T
        if last:
            x = x[-last:]
        return norm(x, self.final) @ self.emb.T

    def generate(self, prompt, codec=None, limit=100, native=True):
        ids = self.tok.encode(prompt)
        caches = self.caches(codec, native)
        for t in range(min(len(ids) - 1 + limit, self.n)):
            logits = self.forward([ids[t]], caches=caches)
            if t + 1 == len(ids):
                nxt = int(logits.argmax())
                if nxt in (1, 2):
                    break
                ids.append(nxt)
        return self.tok.decode(ids)
