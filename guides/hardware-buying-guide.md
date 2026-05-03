# Hardware Buying Guide for Local LLMs

A practical guide for choosing hardware based on what models you want to run.

## The #1 Constraint: VRAM

GPU VRAM is the critical bottleneck. If the model does not fit in VRAM, it falls back to RAM+CPU which is 5-20x slower.

## Budget Tiers

### Tier 1: Entry ($0 — use what you have)
- Intel integrated graphics / Apple M1/M2 base
- Can run 3B-7B models Q4 quantized in RAM
- Expect 5-15 tokens/second

### Tier 2: Mid-range ($200-$500)
- NVIDIA RTX 3060 12GB — runs 7B FP16, 13B Q4
- NVIDIA RTX 4060 8GB — runs 7B Q4 very fast
- AMD RX 7900 XTX 24GB — runs 13B-34B Q4

### Tier 3: High-end ($500-$1500)
- NVIDIA RTX 3090/4090 24GB — runs 13B FP16, 34B Q4
- NVIDIA RTX 4090 24GB — fastest consumer GPU

### Tier 4: Workstation ($1500-$5000)
- 2x RTX 3090 48GB combined — runs 70B Q4
- NVIDIA A6000 48GB — enterprise reliability

## Apple Silicon (Best Value for the Price)

Apple M-series chips use unified memory shared between CPU and GPU — no VRAM separate from RAM.

| Chip | Unified Memory | Max Model |
|------|--------------|-----------|
| M2 8GB | 8GB | 7B Q4 |
| M2 Pro 16GB | 16GB | 13B Q4 |
| M2 Max 32GB | 32GB | 34B Q4 |
| M2 Ultra 64GB | 64GB | 70B Q4 |

Inference speed is about half that of a comparable NVIDIA GPU but the value and efficiency are excellent.

## RAM (System Memory)

When models exceed VRAM, they offload to RAM. Fast RAM helps.
- 16GB: Fine for pure-GPU setups
- 32GB: Comfortable for CPU offloading 13B models
- 64GB+: Needed to run 70B with CPU offloading

## Storage

- Models range from 1.5GB to 40GB+
- SSD strongly preferred — models load much faster
- 1TB SSD gives you room for 10-20 models

## Quick Recommendation

| Goal | Recommended Hardware |
|------|---------------------|
| Try local LLMs cheaply | Mac M2 with 16GB RAM |
| Serious dev work | RTX 4090 24GB |
| Run 70B models | Mac M2 Ultra 64GB |
| Production serving | 2-4x A100 80GB |
