# What the prototype showed

**Use it when KV memory is the constraint.** In this experiment four-bit pair encoding cut stored KV bytes by 67% at 256 tokens on stories15M and 72% at 1,024 tokens on SmolLM2. It also changed predictions. Ordinary four-bit scalar quantization saved the same number of bytes. The question for the colored geometry is how much prediction error it buys at that size.

## Speed changes since 9f04059

The cache layout and precision are unchanged. Each group of three or four queries can reuse one decoded KV pair on the AVX-512 path. The CPU code rotates a chunk of prompt vectors together and moves the ring update, scale calculation and code selection into C++ for supported head sizes. The GPU encoder checks eight candidate sites per pair, combines eviction with insertion, and shares decoded vectors across groups of two to four queries. CUDA Graph replay is optional.

### Full-model CPU generation

The table compares the previous packed cache at [9f04059](https://github.com/h2ocoder/colored-carry-geometry/commit/9f0405910533ec06fc55261ed719a7442209e031), the updated implementation and the current FP16 control. Each used the same SmolLM2-135M model and Hugging Face generation loop with 64 greedy new tokens. The input was the water-cycle prompt with the fixed text prefix from `bench_generate.py`. The runs alternated in a three-way rotation, after one warm-up per format and length. Medians use six timed trials at 512 and three at 2,048. All measured runs used OpenBLAS and PyTorch limited to one thread on a shared Intel Xeon Platinum 8573C VM. Concurrent work affected timing. [Individual samples](results/paired-generation.json) show the variation.

| Input tokens | KV | First token (ms) | Decode tokens/s | Overall tokens/s | KV MiB |
|---:|---|---:|---:|---:|---:|
| 512 | previous | 4,733 | 9.54 | 5.63 | 3.68 |
| 512 | optimized | 2,097 | 12.76 | 9.11 | 3.68 |
| 512 | fp16 | 2,194 | 11.22 | 8.11 | 12.63 |
| 2,048 | previous | 38,078 | 8.18 | 1.42 | 12.64 |
| 2,048 | optimized | 15,850 | 8.76 | 2.45 | 12.64 |
| 2,048 | fp16 | 19,363 | 8.22 | 2.39 | 46.38 |

At 512 input tokens the updated packed version delivered 1.34× the previous median decode rate and reduced median time to the first token by 56%. At 2,048 input tokens the updated packed version delivered 1.07× the previous median decode rate and reduced median time to the first token by 58%.

The old and new packed versions generated the same 64 IDs in every comparison. This checks that the optimization preserved the original packed behavior for these prompts. It does not imply equality to FP16. The FP16 control also benefits from the new native prompt loop. These measurements include model weights, MLPs, projections and host delivery of IDs. Interpret the comparison within each input length. Longer prompts repeat the filler text and do not test retrieval.

### Isolated CPU append and attention

One token, same random input and cache contents for each version, 30 measured pairs after five warm-ups, alternating execution order. Each pair was checked against the previous result with absolute tolerance 0.000002 and relative tolerance 0.00001. This compares the previous **packed** kernel with the optimized one. [All sizes and median timings](results/grouped-cpu.json) are available.

| KV / query heads | Width | Tokens | Previous µs | Updated µs | Ratio |
|---|---:|---:|---:|---:|---:|
| 3 / 9 | 64 | 512 | 267 | 101 | 2.64× |
| 3 / 9 | 64 | 4,096 | 1,703 | 583 | 2.92× |
| 8 / 32 | 128 | 512 | 1,195 | 500 | 2.39× |
| 8 / 32 | 128 | 4,096 | 7,917 | 2,961 | 2.67× |

### Reproduce the CPU comparison

From the current experiment directory, after the CPU setup in the [README](README.md#reproduce-cpu-experiments), create a separate checkout of the previous version. The comparison imports Python and loads a native library from that directory, so use a trusted local checkout.

```bash
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
git worktree add --detach ../../../carrykv-before 9f0405910533ec06fc55261ed719a7442209e031
previous=../../../carrykv-before/experiments/carrykv
make -C "$previous"
make
python compare_cpu.py --previous "$previous" --out comparison-layer.json
python compare_cpu.py --previous "$previous" --generation --out comparison-generation.json
```

## Original autoregressive baseline at 9f04059

We ran SmolLM2-135M with a single CPU thread, FP32 weights and one unpadded prompt. Each run generated 64 greedy tokens with Hugging Face `generate()`, feeding its own predictions back. The default 23-token water-cycle prompt was also tested with a repeated text prefix to bring it to 512 input tokens. This is a timing check on two prompts. The longer input is synthetic.

| Input tokens | KV format | First token (ms) | Decode tokens/s | Overall tokens/s | KV MiB |
|---:|---|---:|---:|---:|---:|
| 23 | fp16 | 148.5 | 12.75 | 12.58 | 1.89 |
| 23 | carry | 177.6 | 12.74 | 12.50 | 0.82 |
| 512 | fp16 | 2339.1 | 13.34 | 9.06 | 12.63 |
| 512 | carry | 3778.5 | 10.10 | 6.39 | 3.68 |

The first timed pair shared 64 of 64 consecutive generated IDs from the start on the short prompt and 51 on the longer prompt. Both variants streamed IDs to the host. Each metric is a median of three trials after a warm-up. Other jobs ran on this shared VM. The timings do not establish a reliable throughput advantage. The packed format saved memory. First-token latency includes packing the prompt, which the CPU implementation visits sequentially.

See the raw [23-token](results/generation.json) and [512-token](results/generation512.json) runs. Reproduce with `python bench_generate.py --device cpu` and again with `--context 512`. For [RTX 4080 measurements](README.md#rtx-4080-quick-start), the GPU implementation uses full causal prompt attention and packs the prompt in bulk.

## Next-token quality

Each row uses the same original tokens as the FP16 reference. Agreement is the percentage of positions at which the most probable next token matched. KL is the mean divergence from the reference next-token distribution in nats. Lower perplexity and KL are better. A top-token match rate cannot predict how many tokens two freely generated sequences will share after they diverge.

### stories15M on TinyStories

We skipped the initial partial story and used the first 200 validation stories with at least 65 tokens including BOS and EOS. Each was truncated to at most 257 tokens. We scored 34,441 next-token predictions after excluding the first 20 positions of each sequence. The full 256-slot KV allocation across six layers was 1,769,472 bytes in FP16, 580,032 at four bits and 478,080 at three bits.

| Cache | Perplexity | Top choice agreement | KL |
|---|---:|---:|---:|
| FP16 | 2.73124 | 100% | 0 |
| Uniform scalar INT4 | 2.73966 | 98.06% | 0.002841 |
| Gaussian scalar 4-bit | 2.74010 | 97.92% | 0.003183 |
| Uniform lattice | 2.73986 | 97.77% | 0.003347 |
| Radial lattice, default | 2.73797 | 98.01% | 0.002825 |
| Four-symbol residues | 2.73754 | 98.03% | 0.002831 |
| Gaussian scalar 3-bit | 2.76325 | 95.91% | 0.012187 |
| Three-symbol residues | 2.76308 | 96.04% | 0.011519 |

The default and uniform INT4 were close. The paired 95% interval for the difference in mean negative log likelihood, default minus INT4, was [−0.00185, +0.00061] nats. The default also had slightly lower KL than the Gaussian scalar control. The uniform lattice alone gave the highest KL among four-bit variants.

### SmolLM2-135M on WikiText-2

We joined raw test rows with two newlines, then took the first 24 successive 1,024-token input blocks with context reset between blocks. We scored the final 256 predictions per block, or 6,144 total. The 30-layer allocation was 22.5 MiB in FP16 and 6.30 MiB packed.

| Cache | Perplexity | Top choice agreement | KL |
|---|---:|---:|---:|
| FP16 | 15.14422 | 100.00% | 0.000000 |
| Uniform scalar INT4 | 15.27351 | 93.95% | 0.011382 |
| Gaussian scalar 4-bit | 15.33656 | 95.31% | 0.009213 |
| Radial lattice, default | 15.25043 | 94.81% | 0.008235 |

The radial lattice kept the distribution closer to FP16 than both scalar controls on average. The paired KL difference interval was [-0.00420, -0.00221] nats against INT4 and [-0.00166, -0.00030] against the Gaussian scalar control. The difference in next-token negative log likelihood against INT4 was less conclusive, with an interval of [-0.00839, +0.00506] nats. This is a small sample of one model on one corpus.

### How to interpret the measurements

The FP16 reference stores unrotated KV in half precision and computes attention in FP32. The other formats share the same seed-713 rotation, first four tokens, rolling 16-token window and one FP16 scale per vector. INT4 uses 16 uniform levels spanning the vector's maximum absolute value. Gaussian scalar uses Lloyd-Max levels for a standard normal. Both lattice variants and Gaussian scalar use RMS scaling. These are isolated controls, with no comparison to an optimized serving library.

Both experiments run all model layers on CPU with a vectorized causal implementation that switches each token to the compressed version at its eviction time. The validation code intentionally constructs dense intermediates. The memory figures refer to streaming storage and exclude model weights, workspace, and Python overhead. The CUDA demo uses full SDPA during prompt processing, so quality there may differ. [Aggregate results](results/quality.json) include 5,000 paired bootstrap resamples of stories or blocks with seed 23. Adjacent WikiText blocks can be correlated. Treat the intervals as descriptive. There is no long-range retrieval test here.

## Why use a radial codebook?

[The geometry experiment](results/geometry.json) compared separate codebooks on RMS-normalized Gaussian vectors of width 64. Each codebook got a global scale search on 512 vectors and a separate test on 8,192 vectors. Literal four-letter carry sums gave 250 distinct sites and mean squared error 0.01466 per coordinate. The residue construction recovered all 256 sites and gave 0.00832. The radial lattice gave 0.00820, compared with 0.00914 for Gaussian scalar and 0.00969 for uniform lattice. This synthetic comparison explains the design choice. It does not establish a language-model advantage.

## Original CPU timing before grouped decoding

The one-thread test ran in a shared cloud VM reporting an Intel Xeon Platinum 8573C with AVX-512. A separate validation process ran concurrently. At every length we measured four synthetic layers with eight query and KV heads each, width 128, and batch one. Each entry is the median per layer of 17 measurements after three warm-ups, alternating method order. Each step appends one token and attends to the full history. See [raw timing samples](results/cpu.json).

| Tokens | FP16 µs | Default µs | FP16 time / packed time |
|---:|---:|---:|---:|
| 256 | 97 | 248 | 0.39× |
| 2,048 | 716 | 1,097 | 0.65× |
| 8,192 | 4,325 | 4,014 | 1.08× |
| 32,768 | 17,650 | 15,166 | 1.16× |
| 65,536 | 36,765 | 32,326 | 1.14× |

The short-context penalty matters. Replaying 256 tokens through the full stories15M model one at a time, including the output projection, gave **260 FP16 versus 230 packed tokens/s** across seven timed trials. The synthetic long-context result covers only the cache and attention step.

## RTX 4080 verification status

No CUDA device was available here. Triton 3.3.1 compiled the encode, block attention and tiled merge kernels offline for sm_89. The CPU interpreter also exercised the device-position replay loop with repeated prompts. Actual graph capture and replay require a CUDA device. The CPU interpreter passed comparisons to explicit PyTorch decompression at D=64 and D=128, including grouped heads, bulk loading, ring rollover, partial blocks, and a 511-block merge. The interpreter also ran the actual SmolLM2 generation adapter for four new tokens. This leaves CUDA execution, performance, driver compatibility and hardware numerical checks open. [Run the benchmark](README.md#rtx-4080-quick-start) to measure those on the card.
