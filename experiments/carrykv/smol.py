"""Longer, grouped-query check using HuggingFaceTB/SmolLM2-135M."""

import argparse
import json
from pathlib import Path
from time import perf_counter
import numpy as np
from scipy.special import log_softmax
from safetensors import deserialize
from tokenizers import Tokenizer
from stories import Model, DEFAULT
from cache import Codec
from evaluate import summary


class Smol(Model):
    def __init__(self, folder=DEFAULT / "smol"):
        self.tok = Tokenizer.from_file(str(folder / "tokenizer.json"))
        cfg = json.loads((folder / "config.json").read_text())
        self.h, self.g = cfg["num_attention_heads"], cfg["num_key_value_heads"]
        self.d = cfg["hidden_size"] // self.h
        self.n = cfg["max_position_embeddings"]
        self.layers = cfg["num_hidden_layers"]
        freq = cfg["rope_theta"] ** (-np.arange(0, self.d, 2) / self.d)
        self.phase = np.exp(1j * np.arange(self.n)[:, None, None] * freq).astype(
            "complex64"
        )
        weights = {}
        for key, desc in deserialize((folder / "model.safetensors").read_bytes()):
            if desc["dtype"] != "BF16":
                raise ValueError("expected BF16 weights")
            u = np.frombuffer(desc["data"], "<u2").astype("<u4")
            u <<= 16
            weights[key] = u.view("<f4").reshape(desc["shape"])
        self.emb = weights["model.embed_tokens.weight"]
        self.final = weights["model.norm.weight"]

        def layers(name):
            return [
                weights[f"model.layers.{i}.{name}.weight"] for i in range(self.layers)
            ]

        self.an, self.fn = layers("input_layernorm"), layers("post_attention_layernorm")
        self.wq, self.wk, self.wv, self.wo = [
            layers("self_attn." + w + "_proj") for w in "qkvo"
        ]
        self.w1, self.w2, self.w3 = [
            layers("mlp." + w + "_proj") for w in ("gate", "down", "up")
        ]

    def rope(self, x, phase):
        a, b = np.split(x, 2, axis=-1)
        z = (a + 1j * b) * phase
        return np.concatenate([z.real, z.imag], axis=-1)

    def generate(self, prompt, codec=None, limit=50, native=True):
        ids = self.tok.encode(prompt).ids
        caches = self.caches(codec, native)
        for t in range(min(len(ids) - 1 + limit, self.n)):
            logits = self.forward([ids[t]], caches=caches)
            if t + 1 == len(ids):
                nxt = int(logits.argmax())
                if nxt == 0:
                    break
                ids.append(nxt)
        return self.tok.decode(ids)


def run(args):
    import pyarrow.parquet as pq

    m = Smol(args.folder)
    text = "\n\n".join(pq.read_table(args.folder / "test.parquet")["text"].to_pylist())
    ids = m.tok.encode(text).ids
    modes = {name: Codec(m.d, name) for name in ("normal", "carry", "int4")}
    rows = []
    for i in range(args.count):
        start = i * args.length
        block = ids[start : start + args.length + 1]
        if len(block) != args.length + 1:
            raise ValueError("test split exhausted")
        row = dict(block=i, n=args.last)
        for name, codec in [("fp16", None), *modes.items()]:
            t = perf_counter()
            y = log_softmax(m.forward(block[:-1], codec, last=args.last), axis=-1)
            if codec is None:
                ref, p, top = y, np.exp(y), y.argmax(1)
            row[name] = dict(
                nll=float(-y[np.arange(len(y)), block[-args.last :]].sum(dtype="d")),
                kl=float((p * (ref - y)).sum(dtype="d")),
                agree=int((y.argmax(1) == top).sum()),
            )
            print(i, name, row[name], round(perf_counter() - t, 2), flush=True)
        rows.append(row)
        args.out.write_text(json.dumps(rows, indent=1) + "\n")
    summary(rows)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--folder", type=Path, default=DEFAULT / "smol")
    p.add_argument("--length", type=int, default=1024)
    p.add_argument("--last", type=int, default=256)
    p.add_argument("--count", type=int, default=24)
    p.add_argument("--out", type=Path, default=Path("wiki.json"))
    run(p.parse_args())
