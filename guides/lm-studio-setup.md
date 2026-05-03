# LM Studio Setup Guide

LM Studio provides a graphical interface for running LLMs locally with no command line required.

## Installation

Download from: https://lmstudio.ai (macOS, Windows, Linux)

## Finding and Downloading Models

1. Open LM Studio
2. Click the **Discover** tab (magnifying glass icon)
3. Search for a model (e.g., "mistral 7b")
4. Click **Download** next to a quantized variant (Q4_K_M recommended)

## Running a Chat

1. Click the **Chat** tab (speech bubble icon)
2. Click the model selector at the top
3. Select your downloaded model
4. Start chatting

## Local Server Mode

LM Studio can serve an OpenAI-compatible API:

1. Click the **Local Server** tab (lightning bolt icon)
2. Select your model
3. Click **Start Server** — runs on `http://localhost:1234`

```python
from openai import OpenAI

client = OpenAI(base_url="http://localhost:1234/v1", api_key="lm-studio")
resp = client.chat.completions.create(
    model="local-model",   # any string works
    messages=[{"role": "user", "content": "Hello!"}],
    temperature=0.7,
)
print(resp.choices[0].message.content)
```

## Choosing a Quantization Level

| Variant | File Size | Quality |
|---------|-----------|---------|
| Q8_0 | ~7GB (7B) | Highest |
| Q5_K_M | ~5GB | Very good |
| Q4_K_M | ~4GB | Good (sweet spot) |
| Q3_K_M | ~3GB | Acceptable |
| Q2_K | ~2.5GB | Lower quality |

## Tips

- Use **GPU offload** slider for partial GPU acceleration (Apple Silicon / NVIDIA)
- Enable **Flash Attention** for faster inference on supported hardware
- The **Context Length** setting controls how much conversation history the model remembers
