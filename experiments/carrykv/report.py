"""Build aggregate metrics and paired resampling intervals from evaluation files."""

from pathlib import Path
import json
import numpy as np


def read(path):
    return json.loads(Path(path).read_text())


def summarize(rows, pairs):
    n = np.array([r["n"] for r in rows])
    bs = np.random.default_rng(23).integers(len(n), size=(5000, len(n)))

    def values(name, key):
        return np.array([r[name][key] for r in rows])

    def paired(diff):
        estimates = diff[bs].sum(1) / n[bs].sum(1)
        return dict(
            mean=float(diff.sum() / n.sum()),
            ci95=np.percentile(estimates, [2.5, 97.5]).tolist(),
        )

    modes = {}
    for name in rows[0]:
        if name in ("n", "block", "story"):
            continue
        nll = values(name, "nll")
        modes[name] = dict(
            ppl=float(np.exp(nll.sum() / n.sum())),
            top1=float(values(name, "agree").sum() / n.sum()),
            kl=float(values(name, "kl").sum() / n.sum()),
            delta_nll=paired(nll - values("fp16", "nll")),
        )
    comparisons = {
        f"{a} minus {b}": {
            k: paired(values(a, k) - values(b, k)) for k in ("nll", "kl")
        }
        for a, b in pairs
    }
    return dict(units=len(n), predictions=int(n.sum()), modes=modes, paired=comparisons)


if __name__ == "__main__":
    rows = read("quality.json")
    for x, y in zip(rows, read("residue-quality.json"), strict=True):
        if any(x[k] != y[k] for k in ("story", "n", "fp16", "normal")):
            raise ValueError(
                "evaluate both codebook sets on identical inputs and hardware"
            )
        x.update(y)
    pairs = [("carry", "int4"), ("carry", "normal")]
    result = dict(
        stories=summarize(
            rows, pairs + [("residue4", "carry"), ("residue3", "normal3")]
        ),
        wiki=summarize(read("wiki.json"), pairs),
    )
    print(json.dumps(result, indent=2))
