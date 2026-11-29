# `omega-nano`

**A `54 KiB` zero-dependency 4-bit Local AI Runtime powered by the Lean-4-sealed Omega Refinery — built in 100% pure seeded Omega (OM-2).**

---

## What This Unlocks for You

Shipping a small local AI feature inside a desktop app (like `M3 Code`), game, drone, or factory sensor shouldn't force users to download **8–15 GB of Python, PyTorch, and CUDA drivers**.

`omega-nano` compiles one pure seeded OM-2 codebase into a **`54.1 KiB` static Linux ARM64 ELF** (`98.0 KiB` Apple Silicon Mach-O) with **zero Python, zero PyTorch, zero CUDA, zero `libc`, and zero heap allocations**:
- **Powered by Refinery Track 1 (`Strassen-49` 4×4 exact GEMM):** Executes 4-bit nibble-packed matrix tiles using 49 exact integer multiplications instead of 64 (`RefinerySeal.strassen_2x2_exact`, `0 sorry`, `0 native_decide`).
- **Powered by Refinery Track 3 (`Carry Conservation`):** Integer residual-carry quantization (`RefinerySeal.carry_opt_step_conserves`) eliminates silent rounding drift.
- **Instant cold start & `174,484` inferences/sec (`5.73 µs/infer`)** on Apple Silicon, with FIPS 180-4 SHA-256 bit-exact logits digests.

---

## 30-Second Quick Start

```sh
./scripts/build.sh
./tests/nano_gate.sh

./bin/omega-nano-macos infer "fn add(a, b) { x = a + b; return x; }"
# -> INFER class=CODE_EDIT class_id=0 logits=[2280,-760,-760,-760] sha256=6bcc3e71...
```

## Verified Artifacts & Measurements (Apple Silicon Host, 2026-11-29)

| Artifact / Gate | Verified Result | Scope / Notes |
|---|---|---|
| `bin/omega-nano-linux-arm64` | `55,380 B` (`54.1 KiB`) static AArch64 ELF | Compiled via `omc`; Linux runtime `NOT_RUN` on macOS host |
| `bin/omega-nano-macos` | `100,400 B` (`98.0 KiB`) ARM64 Mach-O | Ad-hoc signed; executed & verified locally |
| `bin/omega-nano-linux-x86_64` | `428,908 B` static x86_64 ELF | Compiled via `omc`; x86_64 runtime `NOT_RUN` on macOS host |
| `selftest` + `tests/nano_gate.sh` | `ALL_NANO_GATES_PASS` | Refinery Strassen-49 `16/16` exact parity + corrupt negative control, Track 3 carry conservation + naive-drift negative control, 4-bit codec `16/16`, 4/4 live routes |
| `bench` (5,000 inferences) | `174,484 infer/sec` (`5,731 ns/infer`) | Single-core Apple Silicon via `monons` |

## Honest Boundaries

- **Model scope (v0.1):** Ships a compact `160 B` 4-bit nibble-packed `16→16→4` local intent router as a turnkey reference architecture for embedding 4-bit models without Python/CUDA; larger transformer layers use the same tiled Refinery Strassen-49 + 4-bit unpack primitives.
- **Cross-target execution:** All 3 targets compile cleanly from one `.om` codebase; live execution in this commit was verified on Apple Silicon (`bin/omega-nano-macos`), while Linux ARM64 and x86_64 execution is `NOT_RUN` until run on Linux hosts.

## License

Licensed under **Apache-2.0 WITH LLVM-exception** (`LICENSE`). See `NOTICE` for trademark reservations.
