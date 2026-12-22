"""Batch-one, single-token CUDA decode. Four bits per coordinate + FP16 scales."""

import torch
import triton
import triton.language as tl

from cache import Codec, candidate_grid


@triton.jit(do_not_specialize=["slot", "pos"])
def _encode(
    Hot,
    Book,
    Grid,
    Codes,
    Scales,
    slot,
    pos,
    H: tl.constexpr,
    D: tl.constexpr,
    HOT: tl.constexpr,
    CAP: tl.constexpr,
    Incoming=None,
    Position=None,
    SINKS: tl.constexpr = 4,
    RECENT: tl.constexpr = 16,
):
    # One program per K or V head. Search eight candidates per pair.
    h = tl.program_id(0)
    token = tl.program_id(1)
    if Position is not None:
        step = tl.load(Position).to(tl.int32)
        slot = tl.where(step < SINKS, step, SINKS + (step - SINKS) % RECENT)
        pos = step - HOT
    else:
        slot += token
        pos += token
    r = tl.arange(0, D // 2)
    base = (h * HOT + slot) * D
    x = tl.load(Hot + base + 2 * r, mask=pos >= 0, other=0.0).to(tl.float32)
    y = tl.load(Hot + base + 2 * r + 1, mask=pos >= 0, other=0.0).to(tl.float32)
    if Incoming is not None:
        tl.debug_barrier()
        tl.store(Hot + base + 2 * r, tl.load(Incoming + h * D + 2 * r))
        tl.store(Hot + base + 2 * r + 1, tl.load(Incoming + h * D + 2 * r + 1))
    rms = tl.sqrt(tl.sum(x * x + y * y, axis=0) / D)
    scale = tl.maximum(rms, 5.960464477539063e-8).to(tl.float16)
    tl.store(Scales + h * CAP + pos, scale, mask=pos >= 0)
    x = x / scale.to(tl.float32)
    y = y / scale.to(tl.float32)
    # Narrow the search using the certified Voronoi candidate grid.
    # Clamp the integer indices to guard against roundoff at cell edges.
    fine = (tl.abs(x) < 4.0) & (tl.abs(y) < 4.0)
    ix = tl.minimum(63, tl.maximum(0, (x * 8.0 + 32.0).to(tl.int32)))
    iy = tl.minimum(63, tl.maximum(0, (y * 8.0 + 32.0).to(tl.int32)))
    ox = tl.minimum(143, tl.maximum(0, (x * 4.0 + 72.0).to(tl.int32)))
    oy = tl.minimum(143, tl.maximum(0, (y * 4.0 + 72.0).to(tl.int32)))
    cell = tl.where(fine, iy * 64 + ix, 4096 + oy * 144 + ox)
    offsets = cell[:, None] * 8 + tl.arange(0, 8)[None, :]
    ids = tl.load(Grid + offsets).to(tl.int32)
    dx = x[:, None] - tl.load(Book + 2 * ids)
    dy = y[:, None] - tl.load(Book + 2 * ids + 1)
    best = tl.argmin(dx * dx + dy * dy, axis=1)
    idx = tl.load(Grid + cell * 8 + best)
    tl.store(Codes + (h * CAP + pos) * (D // 2) + r, idx.to(tl.uint8), mask=pos >= 0)


@triton.jit
def _pairs(
    Hot,
    Book,
    Codes,
    Scales,
    head,
    t,
    r,
    n,
    cold,
    D: tl.constexpr,
    HOT: tl.constexpr,
    CAP: tl.constexpr,
):
    ci = head * CAP + t
    code = tl.load(
        Codes + ci[:, None] * (D // 2) + r[None, :], mask=t[:, None] < cold, other=0
    ).to(tl.int32)
    scale = tl.load(Scales + ci, mask=t < cold, other=0.0).to(tl.float32)
    x = tl.load(Book + 2 * code) * scale[:, None]
    y = tl.load(Book + 2 * code + 1) * scale[:, None]
    addr = Hot + (head * HOT + t[:, None] - cold) * D + 2 * r[None, :]
    mask = (t[:, None] >= cold) & (t[:, None] < n)
    x += tl.load(addr, mask=mask, other=0.0).to(tl.float32)
    y += tl.load(addr + 1, mask=mask, other=0.0).to(tl.float32)
    return x, y


@triton.jit(do_not_specialize=["position"])
def _partial(
    Q,
    Hot,
    Book,
    Codes,
    Scales,
    Tmp,
    position,
    H: tl.constexpr,
    G: tl.constexpr,
    D: tl.constexpr,
    HOT: tl.constexpr,
    CAP: tl.constexpr,
    BLOCK: tl.constexpr,
    STRIDE: tl.constexpr,
    SHARE: tl.constexpr,
    DEVICE: tl.constexpr,
):
    # One program owns a KV tile and SHARE adjacent query heads.
    first = tl.program_id(0) * SHARE
    block = tl.program_id(1)
    h = first // G
    if DEVICE:
        n = tl.load(position).to(tl.int32) + 1
    else:
        n = position + 1
    cold = tl.maximum(n - HOT, 0)
    t = block * BLOCK + tl.arange(0, BLOCK)
    r = tl.arange(0, D // 2)
    kx, ky = _pairs(Hot, Book, Codes, Scales, h, t, r, n, cold, D, HOT, CAP)
    vx, vy = _pairs(Hot, Book, Codes, Scales, h + H, t, r, n, cold, D, HOT, CAP)
    for offset in tl.static_range(SHARE):
        j = first + offset
        qx = tl.load(Q + j * D + 2 * r).to(tl.float32)
        qy = tl.load(Q + j * D + 2 * r + 1).to(tl.float32)
        scores = tl.sum(kx * qx[None, :] + ky * qy[None, :], axis=1) * (
            1.0 / tl.sqrt(float(D))
        )
        scores = tl.where(t < n, scores, -float("inf"))
        mx = tl.max(scores, axis=0)
        # Fixed grids in graph mode include blocks beyond the current position.
        weights = tl.exp(scores - tl.where(block * BLOCK < n, mx, 0.0))
        base = Tmp + (j * STRIDE + block) * (D + 2)
        tl.store(base + D, mx)
        tl.store(base + D + 1, tl.sum(weights, axis=0))
        tl.store(base + 2 * r, tl.sum(weights[:, None] * vx, axis=0))
        tl.store(base + 2 * r + 1, tl.sum(weights[:, None] * vy, axis=0))


@triton.jit(do_not_specialize=["blocks"])
def _merge(
    Tmp,
    Out,
    blocks,
    D: tl.constexpr,
    STRIDE: tl.constexpr,
    B: tl.constexpr,
    TILE: tl.constexpr,
):
    j = tl.program_id(0)
    t = tl.arange(0, B)
    r = tl.program_id(1) * TILE + tl.arange(0, TILE)
    base = Tmp + (j * STRIDE + t) * (D + 2)
    mx = tl.load(base + D, mask=t < blocks, other=-float("inf"))
    scale = tl.exp(mx - tl.max(mx, axis=0))
    z = tl.load(base + D + 1, mask=t < blocks, other=0.0)
    acc = tl.load(base[:, None] + r[None, :], mask=t[:, None] < blocks, other=0.0)
    out = tl.sum(acc * scale[:, None], axis=0) / tl.sum(scale * z, axis=0)
    tl.store(Out + j * D + r, out)


def merge_tile(d, padded_blocks):
    # Bound the per-program accumulator to 4096 floats at long contexts.
    # A single [512,128] tile spills registers on sm_89.
    return min(d, 4096 // padded_blocks)


class GPUCodec:
    def __init__(self, d, device="cuda", mode="carry"):
        if d not in (64, 128) or mode not in ("carry", "residue4"):
            raise ValueError("expected D=64 or 128 and carry or residue4")
        codec = Codec(d, mode)
        self.book = torch.tensor(codec.book, device=device)
        self.grid = torch.tensor(candidate_grid(mode), device=device)
        self.rotation = torch.tensor(codec.rotation, device=device)
        self.d = d
        self.device = self.book.device


class GPUCache:
    """Use a shared codec across layers. K is already position-encoded."""

    block = 64

    def __init__(
        self, capacity, heads, query_heads, codec, sinks=4, recent=16, workspace=None
    ):
        if not (
            1 <= capacity <= 32768
            and heads > 0
            and query_heads > 0
            and query_heads % heads == 0
            and sinks >= 0
            and recent >= 1
        ):
            raise ValueError("invalid capacity, window or heads")
        self.capacity, self.h, self.qh, self.d = capacity, heads, query_heads, codec.d
        self.codec = codec
        self.sinks, self.recent = sinks, recent
        self.n = 0
        self.device_position = None
        self.a = min(capacity, sinks + recent)
        self.b = capacity - self.a
        self.stride = triton.cdiv(capacity, self.block)

        def alloc(shape, dtype):
            return torch.empty(shape, device=codec.device, dtype=dtype)

        self.hot = alloc((2, heads, self.a, self.d), torch.float16)
        self.codes = alloc((2, heads, self.b, self.d // 2), torch.uint8)
        self.scales = alloc((2, heads, self.b), torch.float16)
        # Consecutive layers on the same stream can reuse both buffers.
        if workspace is None:
            self.tmp = alloc((query_heads, self.stride, self.d + 2), torch.float32)
            self.out = alloc((query_heads, self.d), torch.float32)
        else:
            self.tmp, self.out = workspace
            for buf, shape in [
                (self.tmp, (query_heads, self.stride, self.d + 2)),
                (self.out, (query_heads, self.d)),
            ]:
                if (
                    buf.shape != shape
                    or buf.dtype != torch.float32
                    or not buf.is_contiguous()
                    or buf.device != codec.device
                ):
                    raise ValueError("invalid shared GPU workspace")

    @property
    def nbytes(self):
        return sum(
            x.numel() * x.element_size() for x in (self.hot, self.codes, self.scales)
        )

    @torch.inference_mode()
    def prefill(self, k, v):
        """Import a fresh prompt in one launch. Inputs are [kv_heads, tokens, d]."""
        if (
            self.n
            or k.ndim != 3
            or k.shape != v.shape
            or k.shape[0] != self.h
            or not 1 <= k.shape[1] <= self.capacity
            or k.shape[2] != self.d
            or any(x.device != self.codec.device for x in (k, v))
        ):
            raise ValueError("expected an empty cache and one compatible prompt")
        n = k.shape[1]
        x = (
            (torch.cat([k, v]).float() @ self.codec.rotation)
            .half()
            .view(2, self.h, n, self.d)
        )
        if n <= self.a:
            self.hot[:, :, :n].copy_(x)
        else:
            cold = n - self.a
            _encode[(2 * self.h, cold)](
                x,
                self.codec.book,
                self.codec.grid,
                self.codes,
                self.scales,
                self.sinks,
                0,
                self.h,
                self.d,
                n,
                self.b,
                num_warps=1 if self.d == 64 else 2,
            )
            self.hot[:, :, : self.sinks].copy_(x[:, :, : self.sinks])
            # The oldest live vector occupies the next eviction slot.
            self.hot[:, :, self.sinks :].copy_(
                torch.roll(x[:, :, -self.recent :], cold % self.recent, dims=2)
            )
        self.n = n

    @torch.inference_mode()
    def step(self, q, k, v):
        if self.n >= self.capacity:
            raise IndexError("cache full")
        if (
            q.shape != (self.qh, self.d)
            or k.shape != (self.h, self.d)
            or v.shape != k.shape
            or any(x.device != self.codec.device for x in (q, k, v))
        ):
            raise ValueError("unexpected device or shape")
        rotated_query = self._append(q, k, v)
        return self.attend(rotated_query).to(q.dtype)

    def _append(self, q, k, v):
        t = self.n
        slot = t if t < self.sinks else self.sinks + (t - self.sinks) % self.recent
        rotated = torch.cat([q, k, v]).float() @ self.codec.rotation
        if t >= self.a or self.device_position is not None:
            _encode[(2 * self.h,)](
                self.hot,
                self.codec.book,
                self.codec.grid,
                self.codes,
                self.scales,
                slot,
                t - self.a,
                self.h,
                self.d,
                self.a,
                self.b,
                rotated[self.qh :],
                self.device_position,
                self.sinks,
                self.recent,
                num_warps=self.d // 64,
            )
        else:
            self.hot[:, :, slot, :].copy_(rotated[self.qh :].view(2, self.h, self.d))
        self.n += 1
        return rotated[: self.qh]

    def attend(self, rotated_query, share_heads=True):
        device = self.device_position is not None
        blocks = self.stride if device else triton.cdiv(self.n, self.block)
        group = self.qh // self.h
        share = group if share_heads and group in (2, 3, 4) else 1
        _partial[(self.qh // share, blocks)](
            rotated_query,
            self.hot,
            self.codec.book,
            self.codes,
            self.scales,
            self.tmp,
            self.device_position if device else self.n - 1,
            self.h,
            group,
            self.d,
            self.a,
            self.b,
            self.block,
            self.stride,
            share,
            device,
            num_warps=8 if self.d == 128 else 4,
        )
        padded = triton.next_power_of_2(blocks)
        tile = merge_tile(self.d, padded)
        _merge[(self.qh, self.d // tile)](
            self.tmp,
            self.out,
            blocks,
            self.d,
            self.stride,
            padded,
            tile,
        )
        return self.out @ self.codec.rotation.T
