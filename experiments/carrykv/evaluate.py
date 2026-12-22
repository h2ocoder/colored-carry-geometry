"""Paired validation on independent stories, only positions with compressed history."""

import argparse
import json
from pathlib import Path
import numpy as np
from scipy.special import log_softmax
from stories import Model, DEFAULT
from cache import Codec


def sample(model, folder, count):
    with open(folder / "valid.txt") as f:
        story = []
        first = True
        for line in f:
            if line.strip() != "<|endoftext|>":
                story.append(line)
                continue
            text = "".join(story).strip()
            story = []
            if first:
                first = False  # validation file begins mid-story
                continue
            ids = (model.tok.encode(text) + [2])[:257]
            if len(ids) >= 65:
                yield ids
                count -= 1
                if count == 0:
                    return
    raise ValueError("insufficient stories")


def evaluate(model, samples, modes):
    codecs = {name: Codec(model.d, name) for name in modes}
    for codec in codecs.values():
        codec.enable_grid()
    rows = []
    for idx, ids in enumerate(samples):
        target = np.asarray(ids[21:])

        def logp(codec):
            return log_softmax(model.forward(ids[:-1], codec)[20:], axis=-1)

        ref = logp(None)
        p = np.exp(ref)
        top = ref.argmax(1)
        row = dict(story=idx, n=len(target))
        for name, codec in [("fp16", None), *codecs.items()]:
            y = logp(codec) if codec else ref
            row[name] = dict(
                nll=float(-y[np.arange(len(y)), target].sum(dtype="d")),
                kl=float((p * (ref - y)).sum(dtype="d")),
                agree=int((y.argmax(1) == top).sum()),
            )
        rows.append(row)
        if (idx + 1) % 20 == 0:
            print(idx + 1, flush=True)
    return rows


def summary(rows):
    n = np.array([r["n"] for r in rows])
    rng = np.random.default_rng(23)
    bs = rng.integers(len(n), size=(5000, len(n)))

    def values(mode, key):
        return np.array([r[mode][key] for r in rows])

    def ci(arr):
        return np.percentile(arr[bs].sum(1) / n[bs].sum(1), [2.5, 97.5]).tolist()

    print("predictions", sum(n))
    for name in list(rows[0])[2:]:
        nll = values(name, "nll")
        kl = values(name, "kl")
        print(
            name,
            dict(
                ppl=float(np.exp(nll.sum() / n.sum())),
                agreement=float(values(name, "agree").sum() / n.sum()),
                kl=float(kl.sum() / n.sum()),
                delta_nll_ci=ci(nll - values("fp16", "nll")),
                kl_diff_vs_normal_ci=ci(kl - values("normal", "kl")),
            ),
        )


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--folder", type=Path, default=DEFAULT)
    parser.add_argument("--count", type=int, default=200)
    parser.add_argument("--out", type=Path, default=Path("quality.json"))
    parser.add_argument("--residues", action="store_true")
    args = parser.parse_args()
    m = Model(args.folder)
    modes = (
        ["normal", "residue4", "normal3", "residue3"]
        if args.residues
        else ["int4", "normal", "uniform", "carry"]
    )
    rows = evaluate(m, sample(m, args.folder, args.count), modes)
    args.out.write_text(json.dumps(rows, indent=1) + "\n")
    summary(rows)
