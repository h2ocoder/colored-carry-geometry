# Colored carry KV cache experiment

Can the three directions in the [colored carry manuscript](../../paper/colored_carry_geometry.tex) help store transformer keys and values? This experiment compresses older tokens by mapping each **pair** of coordinates to a point in a two-dimensional codebook. The first four tokens and the latest sixteen stay in FP16. Every token remains available to attention.

This is a lossy, batch-one research implementation. It changes neither model weights nor the paper. The arithmetic results motivate the geometry. Model quality and throughput are empirical questions.

See [measurements and limitations](RESULTS.md) for next-token quality, CPU timings and the status of hardware validation.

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

The adapter targets Transformers 4.53.3 LlamaForCausalLM, eval mode, one unpadded sequence, greedy decoding and a single device. It temporarily selects a custom attention function, so avoid concurrent calls on the same model. On CUDA it uses full causal PyTorch SDPA for the prompt and packs the prompt's K and V together once per layer. The prompt temporarily needs dense K and V. Later tokens use packed attention. The CPU adapter streams the prompt token by token. No beam search, arbitrary masks, batched serving or sliding-window models. The CUDA path supports 64- and 128-wide heads, up to 32,768 cache slots and the two four-bit lattice modes. Respect the model's own context limit.

For example, a hypothetical 32-layer model with 8 KV heads and dimension 128 at 8,192 tokens would reserve **1,024 MiB in FP16 or 265.86 MiB packed** for K and V. With 32 query heads the CUDA path also uses about 2.1 MiB of shared scratch and tables. These are storage calculations. Model weights, allocator overhead, attention backend and prompt activations also affect whether a run fits in VRAM.

## Single-layer benchmark

Run `python bench_gpu.py` to isolate the cache and attention step without downloading weights.

The benchmark first checks packed attention against explicit decompression on your device. It then writes **gpu-results.json** with the GPU, software versions, median and p95 latency, allocation peaks, and cache bytes. For a second run with a direct four-symbol residue codebook use

```bash
python bench_gpu.py --mode residue4 --out gpu-results-residue.json
```

The default simulates a layer with 32 query heads, 8 KV heads and dimension 128 at lengths 256 through 32,768. Use `--heads 3 --queries 9 --dim 64 --lengths 256 1024 8192` for SmolLM2-135M shapes. A speedup above 1 means lower median latency than FP16 PyTorch SDPA. The measurement covers one append plus attention at fixed occupancy, including rotations, eviction and encoding. It excludes prefill, projections, MLPs and sampling. Synthetic histories differ between formats. Numerical tests use matched inputs.

## Method

1. Apply the same fixed orthogonal rotation to queries and post-RoPE keys. Apply it to values and undo it on the output. Exact dot products are invariant before rounding. Rotation spreads outliers across channels.
2. Keep the first four tokens and a rolling 16-token window in rotated FP16. On eviction, store a separate FP16 RMS scale per key and value head. Divide by the stored scale and find the nearest codebook entry for each pair. Store one byte per pair.
3. The default `carry` uses 256 sites on the Eisenstein lattice centered at a half-step, in opposite pairs. To give common small values finer resolution, map each shell's mid-rank u to radius sqrt(-4 log(1-u)). This matches the high-rate squared-error point density for a 2D standard Gaussian. It is a design choice, with no optimality guarantee for transformer activations.
4. The alternative `residue4` enumerates four-letter words over zero and the three colors. With s colored positions and carry C, the affine certificate gives the starting residue -C / 3^s modulo 16 in both lattice coordinates. These 256 residues are distinct. Choose the closest translated representative to a half-step center, then remap radii as above. The simpler carry sums alone can coincide across binary itineraries. See [residues.py](residues.py) and [geometry.py](geometry.py).
5. The CUDA kernel reads packed indices and scales in 64-token blocks. It computes the softmax maximum, denominator and weighted value sum per block and merges them in FP32. The C++ CPU kernel streams scores and values with an optional AVX-512 path. Neither kernel materializes the full decoded history. The NumPy and PyTorch correctness oracles do.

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

For kernel checks on a CPU machine with Triton 3.3.1 and PyTorch installed, run `python compile_gpu.py` and `TRITON_INTERPRET=1 python verify_gpu.py`. These check offline sm_89 compilation and arithmetic in the interpreter. Only real hardware can validate runtime behavior and throughput.

Data and model sources are listed in [download.py](download.py) with SHA-256 checks. The optional CPU experiments also include matched scalar controls, a uniform lattice and a packed three-bit-per-coordinate residue variant. TinyStories uses the legacy llama2.c checkpoint and tokenizer. WikiText-2 uses the raw test split. No model or dataset is bundled.
