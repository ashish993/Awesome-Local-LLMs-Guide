# Quantization Explained

Quantization reduces the number of bits used to store each model weight, making models smaller and faster.

## Why Quantize?

A 7B parameter model stored in full 32-bit float takes ~28GB. Most consumer hardware can't fit that.

| Precision | Bits per weight | 7B model size |
|-----------|----------------|--------------|
| FP32 | 32 | 28GB |
| FP16 | 16 | 14GB |
| INT8 (Q8) | 8 | 7GB |
| INT4 (Q4) | 4 | 3.5GB |
| INT2 (Q2) | 2 | 1.8GB |

## How It Works

Quantization maps a range of floating point values to a smaller set of integers.

```
Original weights:  [0.3241, -1.2341, 0.8823, -0.4412]  (32-bit each)
                         ↓ Quantize to INT4
Quantized weights: [3, -12, 9, -4]  (4-bit each)
Scale factor:       0.1 (stored once per block)
```

Dequantize for computation: `value = quantized * scale`

## GGUF Format (llama.cpp / Ollama)

GGUF is the most common local LLM format. Name decoding:

```
mistral-7b-instruct.Q4_K_M.gguf
               │    │ │ │
               │    │ │ └─ M = medium (balanced accuracy/size)
               │    │ └─── K = K-quant (smarter grouping)
               │    └───── Q4 = 4 bits per weight
               └────────── model name
```

### Variant Guide

| Name | Description | Use When |
|------|-------------|---------|
| Q8_0 | 8-bit, simple | You have VRAM to spare |
| Q6_K | 6-bit K-quant | High quality, still fits |
| Q5_K_M | 5-bit K-quant medium | Best quality under 6GB |
| Q4_K_M | 4-bit K-quant medium | **Sweet spot** — start here |
| Q3_K_M | 3-bit K-quant medium | VRAM constrained |
| Q2_K | 2-bit | Absolute minimum — noticeable quality loss |

## AWQ (Activation-aware Weight Quantization)

AWQ identifies which weights matter most and keeps them at higher precision.
Better quality than naive Q4 at the same size. Used by vLLM and HuggingFace.

```python
from transformers import AutoModelForCausalLM, AutoTokenizer

model = AutoModelForCausalLM.from_pretrained(
    "TheBloke/Mistral-7B-Instruct-v0.2-AWQ",
    device_map="auto",
)
```

## GPTQ

Post-training quantization that minimizes weight error layer by layer.
Good for NVIDIA GPUs. Available on HuggingFace as `*-GPTQ` variants.

## bitsandbytes (NF4)

4-bit NormalFloat quantization, tightly integrated with HuggingFace:

```python
from transformers import BitsAndBytesConfig
import torch

bnb_config = BitsAndBytesConfig(
    load_in_4bit=True,
    bnb_4bit_compute_dtype=torch.bfloat16,
    bnb_4bit_quant_type="nf4",
    bnb_4bit_use_double_quant=True,
)
model = AutoModelForCausalLM.from_pretrained("mistralai/Mistral-7B-v0.1",
                                             quantization_config=bnb_config)
```
