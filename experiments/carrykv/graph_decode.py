"""Optional fixed-shape CUDA Graph replay for greedy single-sequence decoding."""

from time import perf_counter
from statistics import median

import torch

from hf_demo import packed_session


class Replay:
    """Own one static token and position. Never reuse a graph across models or shapes."""

    def __init__(self, model, past, prompt_len, count):
        self.model = model
        self.past = past
        self.prompt_len = prompt_len
        self.count = count
        self.device = model.device
        self.token = torch.zeros((1, 1), device=self.device, dtype=torch.long)
        self.pos = torch.empty((1,), device=self.device, dtype=torch.long)
        self.graph = None
        if (
            count < 2
            or prompt_len < 1
            or any(layer.capacity != prompt_len + count - 1 for layer in past.packed)
        ):
            raise ValueError("invalid replay geometry")
        if not isinstance(model.config.eos_token_id, int):
            raise ValueError("replay expects one EOS ID")
        for layer in past.packed:
            if not hasattr(layer, "device_position"):
                raise ValueError("requires the Triton backend")
            layer.hot.zero_()
            layer.codes.zero_()
            layer.scales.zero_()

    def _select(self, logits):
        # Match min_new_tokens=max_new_tokens in the streaming benchmark.
        logits[:, -1, self.model.config.eos_token_id] = -torch.inf
        self.token.copy_(logits[:, -1].argmax(-1, keepdim=True))

    def _reset_step(self):
        self.pos.fill_(self.prompt_len)
        for layer in self.past.packed:
            layer.n = self.prompt_len
            layer.device_position = self.pos

    def _step(self):
        result = self.model(
            input_ids=self.token,
            past_key_values=self.past,
            use_cache=True,
            cache_position=self.pos,
            position_ids=self.pos[None],
            logits_to_keep=1,
        )
        self._select(result.logits)
        self.pos.add_(1)

    def capture(self):
        if self.device.type != "cuda":
            return  # Execute the same device-position path in the CPU interpreter.
        stream = torch.cuda.Stream(device=self.device)
        stream.wait_stream(torch.cuda.current_stream(self.device))
        with torch.cuda.stream(stream):
            for _ in range(3):
                self._reset_step()
                self._step()
            self._reset_step()
            self.graph = torch.cuda.CUDAGraph()
            with torch.cuda.graph(self.graph, stream=stream):
                self._step()
        torch.cuda.current_stream(self.device).wait_stream(stream)

    def run(self, ids):
        if ids.shape != (1, self.prompt_len) or ids.device != self.device:
            raise ValueError("unexpected prompt shape or device")
        for layer in self.past.packed:
            layer.n = 0
            layer.device_position = None
        # Prefill overwrites every occupied slot. Future slots remain masked.
        logits = self.model(
            input_ids=ids, past_key_values=self.past, use_cache=True, logits_to_keep=1
        ).logits
        self._select(logits)
        tokens = [self.token.item()]
        first = perf_counter()
        self._reset_step()
        for _ in range(self.count - 1):
            if self.graph is None:
                self._step()
            else:
                self.graph.replay()
            tokens.append(self.token.item())
        last = perf_counter()
        if self.pos.item() != self.prompt_len + self.count - 1:
            raise RuntimeError("device position did not advance on replay")
        return tokens, first, last


@torch.inference_mode()
def measure_replay(model, ids, count, repeats, mode, expected, tokenizer):
    """Time reuse and report setup separately. Pass an eager packed continuation for validation."""
    cuda = model.device.type == "cuda"
    if cuda:
        torch.cuda.synchronize()
        before = torch.cuda.memory_allocated()
        torch.cuda.reset_peak_memory_stats()
    started = perf_counter()
    with packed_session(model, ids.shape[1] + count - 1, mode) as past:
        replay = Replay(model, past, ids.shape[1], count)
        replay.capture()
        tokens, _, _ = replay.run(ids)
        setup_ms = (perf_counter() - started) * 1000
        if tokens != expected:
            i = next(
                i for i, pair in enumerate(zip(tokens, expected)) if pair[0] != pair[1]
            )
            raise RuntimeError(
                f"Replay disagrees with packed greedy generation at token {i + 1}"
            )
        samples = []
        for _ in range(repeats):
            start = perf_counter()
            tokens, first, last = replay.run(ids)
            if tokens != expected:
                raise RuntimeError("nonrepeatable replay result")
            samples.append(
                dict(
                    first_ms=(first - start) * 1000,
                    decode_tps=(count - 1) / (last - first),
                    overall_tps=count / (last - start),
                )
            )
        peak = torch.cuda.max_memory_allocated() - before if cuda else None
        return dict(
            setup_and_warmup_ms=setup_ms,
            trial_count=repeats,
            trials=samples,
            kv_bytes=sum(c.nbytes for c in past.packed),
            extra_peak_cuda_bytes=peak,
            medians={k: median(x[k] for x in samples) for k in samples[0]},
            verified_tokens=count,
            continuation=tokenizer.decode(tokens),
            captured=cuda,
        )
