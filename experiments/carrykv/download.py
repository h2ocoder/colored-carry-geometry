"""Download only the public files requested and verify hashes before use."""

import argparse
import hashlib
from pathlib import Path
import shutil
import tempfile
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parent / "weights"
SMOL = "https://huggingface.co/HuggingFaceTB/SmolLM2-135M/resolve/main/"
FILES = {
    "smol": [
        (
            "smol/config.json",
            SMOL + "config.json",
            "1d556eab73b69c7f11f64c557a2f9c6f440bd4c6b89bb2584a6b498c92603843",
        ),
        (
            "smol/tokenizer.json",
            SMOL + "tokenizer.json",
            "9ca9acddb6525a194ec8ac7a87f24fbba7232a9a15ffa1af0c1224fcd888e47c",
        ),
        (
            "smol/model.safetensors",
            SMOL + "model.safetensors",
            "80521b40281d6ce74e35c9282c22539e75aa0ac8578892b2a59955ef78d55da1",
        ),
    ],
    "wiki": [
        (
            "smol/test.parquet",
            "https://huggingface.co/datasets/Salesforce/wikitext/resolve/main/wikitext-2-raw-v1/test-00000-of-00001.parquet",
            "5f1bea067869d04849c0f975a2b29c4ff47d867f484f5010ea5e861eab246d91",
        )
    ],
    "stories": [
        (
            "stories15M.bin",
            "https://huggingface.co/karpathy/tinyllamas/resolve/main/stories15M.bin",
            "cd590644d963867a2b6e5a1107f51fad663c41d79c149fbecbbb1f95fa81f49a",
        ),
        (
            "tokenizer.bin",
            "https://raw.githubusercontent.com/karpathy/llama2.c/master/tokenizer.bin",
            "50a52ef822ee9e83de5ce9d0be0a025a773d019437f58b5ff9dcafb063ece361",
        ),
        (
            "valid.txt",
            "https://huggingface.co/datasets/roneneldan/TinyStories/resolve/main/TinyStories-valid.txt",
            "94e431816c4cce81ff71e4408ff8d3bda9a42e8d2663986697c3954288cb38b4",
        ),
    ],
}


def verify(path, digest):
    with path.open("rb") as f:
        if hashlib.file_digest(f, "sha256").hexdigest() != digest:
            raise ValueError(f"Unexpected SHA-256 for {path}")


def fetch(name, url, digest):
    target = ROOT / name
    if target.exists():
        verify(target, digest)
    else:
        target.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=target.parent) as tmp:
            path = Path(tmp) / target.name
            with urlopen(url, timeout=120) as src, path.open("wb") as f:
                shutil.copyfileobj(src, f)
            verify(path, digest)
            path.replace(target)
    print("Verified", name, flush=True)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("groups", nargs="+", choices=FILES)
    for group in p.parse_args().groups:
        for entry in FILES[group]:
            fetch(*entry)
