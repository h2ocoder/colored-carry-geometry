"""Single-threaded, batch-one measurements. Run with OPENBLAS_NUM_THREADS=1."""

from time import perf_counter_ns
from statistics import median
import json
import argparse
import numpy as np
from cache import Cache, Codec
from stories import Model, DEFAULT
from evaluate import sample


def synthetic(n, d=128, h=8, layers=4, reps=17):
    # Random payloads exercise bandwidth. No model quality metric is inferred.
    rng = np.random.default_rng(43)
    modes = {"fp16": None, "carry": Codec(d)}
    sets = {}
    times = {key: [] for key in modes}
    for key, codec in modes.items():
        sets[key] = [Cache(n, h, d, codec, native=True) for _ in range(layers)]
        for c in sets[key]:
            c.hot[:] = rng.standard_normal(c.hot.shape, dtype="f")
            c.codes[:] = rng.integers(0, 256, c.codes.shape, dtype="B")
            c.scales.fill(1.0)
    for rep in range(reps + 3):
        q, k, v = rng.standard_normal((3, h, d), dtype="f")
        for key in list(modes)[:: 1 if rep % 2 else -1]:
            for c in sets[key]:
                c.n = n - 1
            t = perf_counter_ns()
            for c in sets[key]:
                c.step(q, k, v)
            times[key].append((perf_counter_ns() - t) / 1e3 / layers)
    return {
        key: dict(
            bytes_per_layer=sets[key][0].nbytes,
            median_us=median(vals[3:]),
            samples_us=vals[3:],
        )
        for key, vals in times.items()
    }


def decode(reps=7):
    m = Model()
    ids = next(sample(m, DEFAULT, 1))
    modes = {"fp16": None, "carry": Codec(m.d)}
    times = {key: [] for key in modes}
    for i in range(reps + 1):
        for key in list(modes)[:: 1 if i % 2 else -1]:
            caches = m.caches(modes[key])
            t = perf_counter_ns()
            for tok in ids[:256]:
                m.forward([tok], caches=caches)
            times[key].append(len(ids[:256]) * 1e9 / (perf_counter_ns() - t))
    return {
        key: dict(
            median_tps=median(vals[1:]), samples_tps=vals[1:], tokens=len(ids[:256])
        )
        for key, vals in times.items()
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--out", default="timings.json")
    args = p.parse_args()
    data = {}
    for n in [256, 2048, 8192, 32768, 65536]:
        data[n] = synthetic(n)
        print(n, [v["median_us"] for v in data[n].values()], flush=True)
    data["stories"] = decode()
    print(data["stories"])
    with open(args.out, "w") as f:
        json.dump(data, f, indent=1)
