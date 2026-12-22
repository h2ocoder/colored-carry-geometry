# Colored carry KV cache experiment

Can the three directions in the [colored carry manuscript](../../paper/colored_carry_geometry.tex) help store transformer keys and values? This experiment compresses older tokens by mapping each **pair** of coordinates to a point in a two-dimensional codebook. The first four tokens and the latest sixteen stay in FP16. Every token remains available to attention.

This is a lossy, batch-one research implementation. It changes neither model weights nor the paper. The arithmetic results motivate the geometry. Model quality and throughput are empirical questions.

See [measurements and limitations](RESULTS.md) for next-token quality, CPU timings and the status of hardware validation.

## Where the cache size reduction comes from

**One byte represents two approximate coordinates.** For example, a key with 64 coordinates uses 128 bytes in FP16. The packed version uses 32 one-byte indices and a two-byte scale, or 34 bytes. Values use the same format with their own scales. Each index chooses one of 256 points in a shared two-dimensional table. Many possible input pairs round to the same point. The rotation and colored geometry affect approximation error. The byte count comes from four bits per coordinate, the same payload size as ordinary INT4.

For a concrete example, take two coordinates after rotation and scaling, `(0.42, −1.37)`. The default table chooses index **180**. The cache stores that one byte, `10110100` in binary. Reading entry 180 returns approximately `(0.40555, −1.40488)` before multiplying by the head scale. There is no separate four-bit field for either coordinate. Both come from looking up the whole byte.

| SmolLM2-135M workload | FP16 KV | Packed KV | Reduction |
|---|---:|---:|---:|
| 23 prompt + 64 generated | 1.89 MiB | 0.82 MiB | 56.36% |
| 512 prompt + 64 generated | 12.63 MiB | 3.68 MiB | 70.88% |
| 1,024 cached positions | 22.50 MiB | 6.30 MiB | 72.00% |
| 2,048 prompt + 64 generated | 46.38 MiB | 12.64 MiB | 72.74% |
| 4,096 prompt + 128 generated (calculated) | 92.79 MiB | 24.97 MiB | 73.09% |

The last generated token has not been fed back yet, so the first two rows use 86 and 575 cached positions. The first four and latest sixteen positions stay in FP16. These are KV bytes with scales, excluding weights, shared tables, and temporary buffers. Both benchmarks print the reduction and write `kv_reduction_percent` in the JSON.

## RTX 4080 quick start

Use Linux or Ubuntu under WSL2, Python 3.12, and an NVIDIA driver supporting CUDA 12.6. Run from the repository root. The PyTorch Linux CUDA wheel installs Triton 3.3.1. The first run includes compilation. For the model-free attention check, install only requirements.txt and follow the [single-layer benchmark](#single-layer-benchmark) instructions.

```bash
cd experiments/carrykv
nvidia-smi
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install torch==2.7.1 --index-url https://download.pytorch.org/whl/cu126
python -m pip install -r requirements-model.txt
python download.py smol
python bench_generate.py --device cuda --tokens 64
```

## Test faster decoding

Run these from the activated environment after the quick start. The first command checks a small random Llama against ordinary packed generation. The second compares FP16, packed, and packed CUDA Graph replay on real SmolLM2 tokens.

```bash
python verify_replay.py
python bench_generate.py --device cuda --context 4096 --tokens 128 --graph --out generation-results-4k-graph.json
```

The benchmark writes the eager results before attempting replay, so the ordinary comparison survives a capture error. The optional `--graph` path captures one fixed-shape decode step with a device-resident position. It reuses that graph for subsequent tokens, with a CPU readback of every ID. The prompt still uses SDPA. The benchmark checks all generated IDs against the ordinary packed continuation before accepting the replay timing. It reports graph setup and warm-up separately. Include those costs when evaluating a one-off request. The graph uses a dedicated greedy loop, so its speedup includes reduced Transformers overhead. The FP16 control uses ordinary Hugging Face generation. No GPU speedup has been established on the development machine.

If the GPU cannot capture the graph, rerun without `--graph` for the ordinary optimized kernels. The default path already uses the smaller candidate search, combined eviction and insertion, and shared KV decoding for groups of two to four query heads.

## Measure token generation on the RTX 4080

This demo uses [SmolLM2-135M](https://huggingface.co/HuggingFaceTB/SmolLM2-135M). The download is about 271 MB. The program prints both continuations and the length of their identical token prefix.

The benchmark runs real greedy decoding with Hugging Face `generate()`. Each token becomes the next model input. It prints both continuations and saves **generation-results.json**, including per-run timings, KV bytes and peak CUDA allocations above the loaded model. The JSON includes generated text. Use a public prompt if you intend to share it.

- **First-token latency** starts with token IDs already on the device. It includes cache setup and prompt processing through arrival of the first generated ID on the CPU.
- **Decode tokens/s** divides the remaining token count by the time from first to last streamed ID. **Overall tokens/s** includes prompt processing and generation finalization. Neither includes model loading, initial tokenization or text rendering.
- Each format gets one full warm-up and three timed trials, alternating execution order. The benchmark suppresses end-of-sequence until the requested count to keep work comparable. The matching prefix counts consecutive identical generated IDs from the first timed pair. The two outputs can diverge.
- CUDA uses standard Transformers SDPA and its dynamic FP16 cache as the control. This measures the complete implementations, including allocation strategy and Python overhead. The CPU option uses FP32 weights and the native streaming FP16 cache as the control. Build `kernel.so` with `make` first for CPU.

For longer history, a different prompt, or ordinary generation that can stop at EOS, run any of the following. The optional `--context` adds fixed text before the prompt to reach the requested input length. Use it for timing, since repetition affects the continuation. SmolLM2 allows 8,192 total positions.

```bash
python bench_generate.py --context 4096 --tokens 128 --out generation-results-4k.json
python bench_generate.py --prompt "A robot walked into a library and" --mode residue4 --out generation-results-residue.json
python hf_demo.py --device cuda --tokens 64
```

The adapter targets Transformers 4.53.3 LlamaForCausalLM, eval mode, one unpadded sequence, greedy decoding and a single device. It temporarily selects a custom attention function, so avoid concurrent calls on the same model. On CUDA it uses full causal PyTorch SDPA for the prompt and packs the prompt's K and V together once per layer. The prompt temporarily needs dense K and V. Later tokens use packed attention. The CPU adapter batches prompt rotations and streams the corresponding cache updates in C++ for supported dimensions. No beam search, arbitrary masks, batched serving or sliding-window models. The CUDA path supports 64- and 128-wide heads, up to 32,768 cache slots and the two four-bit lattice modes. Respect the model's own context limit.

For example, a hypothetical 32-layer model with 8 KV heads and dimension 128 at 8,192 tokens would reserve **1,024 MiB in FP16 or 265.86 MiB packed** for K and V. With 32 query heads the CUDA path also uses about 2.3 MiB of shared scratch and tables. These are storage calculations. Model weights, allocator overhead, attention backend and prompt activations also affect whether a run fits in VRAM.

## Single-layer benchmark

Run `python bench_gpu.py` to isolate the cache and attention step without downloading weights.

The benchmark first checks packed attention against explicit decompression on your device. It then writes **gpu-results.json** with the GPU, software versions, median and p95 latency, allocation peaks, and cache bytes. For a second run with a direct four-symbol residue codebook use

```bash
python bench_gpu.py --mode residue4 --out gpu-results-residue.json
```

To find out which part benefits on your card, run the same packed history with query sharing enabled and disabled.

```bash
python bench_gpu.py --breakdown --heads 3 --queries 9 --dim 64 --lengths 512 2048 4096 8192
```

The **append** time covers rotation, eviction, encoding and writing. The **read** times cover direct packed attention, softmax merge and inverse rotation. The benchmark checks that both read paths agree before timing them. A sharing speedup above 1 favors sharing. A result below 1 can happen if the GPU needs more independent blocks to stay busy. These separate microbenchmarks include launch overhead and need not sum to the full-step timing. Use `bench_generate.py` to judge tokens per second.

The default simulates a layer with 32 query heads, 8 KV heads and dimension 128 at lengths 256 through 32,768. Use `--heads 3 --queries 9 --dim 64 --lengths 256 1024 8192` for SmolLM2-135M shapes. A speedup above 1 means lower median latency than FP16 PyTorch SDPA. The measurement covers one append plus attention at fixed occupancy, including rotations, eviction and encoding. It excludes prefill, projections, MLPs and sampling. Synthetic histories differ between formats. Numerical tests use matched inputs.

## Method

1. Apply the same fixed orthogonal rotation to queries and post-RoPE keys. Apply it to values and undo it on the output. Exact dot products are invariant before rounding. Rotation spreads outliers across channels.
2. Keep the first four tokens and a rolling 16-token window in rotated FP16. On eviction, store a separate FP16 RMS scale per key and value head. Divide by the stored scale and find the nearest codebook entry for each pair. Store one byte per pair.
3. The default `carry` uses 256 sites on the Eisenstein lattice centered at a half-step, in opposite pairs. To give common small values finer resolution, map each shell's mid-rank u to radius sqrt(-4 log(1-u)). This matches the high-rate squared-error point density for a 2D standard Gaussian. It is a design choice, with no optimality guarantee for transformer activations.
4. The alternative `residue4` enumerates four-letter words over zero and the three colors. With s colored positions and carry C, the affine certificate gives the starting residue -C / 3^s modulo 16 in both lattice coordinates. These 256 residues are distinct. Choose the closest translated representative to a half-step center, then remap radii as above. The simpler carry sums alone can coincide across binary itineraries. See [residues.py](residues.py) and [geometry.py](geometry.py).
5. The GPU encoder looks up eight possible sites for each pair using a 194 KiB table shared by the layers. Cells have width 1/8 near the origin and 1/4 outside. For each cell the builder checks that the ninth center distance exceeds the first by more than the cell diagonal. The triangle inequality then excludes every omitted site throughout that cell. Sorting candidates preserves the smaller-index rule on ties. The encoder compares eight squared distances instead of 256. This operation count alone does not predict throughput.
6. The CUDA kernel reads packed indices and scales in 64-token blocks. It computes the softmax maximum, denominator and weighted value sum per block and merges them in FP32. The C++ CPU kernel streams scores and values with an optional AVX-512 path. Neither kernel materializes the full decoded history. The NumPy and PyTorch correctness oracles do.

For T tokens, A = min(T,20), H KV heads and dimension D, the reserved KV storage per layer at capacity T is H × [4DA + (D + 4)(T − A)] bytes versus 4DHT for FP16. This includes scales. The CUDA benchmark separately reports work buffers and shared rotation/codebook storage. The demo shares the working buffers across sequential layers on one CUDA stream. Cache savings do not equal whole-model VRAM savings. For small contexts overhead can outweigh savings.

## Reproduce CPU experiments

Use Linux, Python 3.12 and a recent g++ supporting _Float16 (tested with GCC 12). The CPU-only PyTorch wheel is enough for the Hugging Face check. Run from this directory.

```bash
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
python -m pip install -r requirements-model.txt
python download.py stories smol wiki
make test
python geometry.py
python evaluate.py
python evaluate.py --residues --out residue-quality.json
python smol.py
python bench.py
python report.py
# With PyTorch installed
python verify_hf.py
python verify_generation.py
python bench_generate.py --device cpu
python hf_demo.py --device cpu
```

For kernel checks on a CPU machine with Triton 3.3.1 and PyTorch installed, run `python compile_gpu.py` and `TRITON_INTERPRET=1 python verify_gpu.py`. With the model dependencies installed, also run `TRITON_INTERPRET=1 python verify_replay.py`. These check offline sm_89 compilation and arithmetic in the interpreter. Only real hardware can validate runtime behavior and throughput.

Data and model sources are listed in [download.py](download.py) with SHA-256 checks. The optional CPU experiments also include matched scalar controls, a uniform lattice and a packed three-bit-per-coordinate residue variant. TinyStories uses the legacy llama2.c checkpoint and tokenizer. WikiText-2 uses the raw test split. No model or dataset is bundled.
