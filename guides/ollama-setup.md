# Ollama Setup Guide

Ollama is the simplest way to run LLMs locally. It manages model downloads, quantization, and a REST API automatically.

## Installation

### macOS / Linux
```bash
curl -fsSL https://ollama.com/install.sh | sh
```

### Windows
Download from https://ollama.com/download

## Running Your First Model

```bash
# Download and run Llama 3.2 (2GB)
ollama pull llama3.2
ollama run llama3.2
```

You are now in an interactive chat. Type `/bye` to exit.

## Using the API

Ollama exposes an OpenAI-compatible REST API at `http://localhost:11434`.

```python
import requests

response = requests.post(
    "http://localhost:11434/api/chat",
    json={
        "model": "llama3.2",
        "messages": [{"role": "user", "content": "Explain recursion simply."}],
        "stream": False,
    }
)
print(response.json()["message"]["content"])
```

## Using with the OpenAI Python SDK

```python
from openai import OpenAI

client = OpenAI(base_url="http://localhost:11434/v1", api_key="ollama")
resp = client.chat.completions.create(
    model="llama3.2",
    messages=[{"role": "user", "content": "Hello!"}]
)
print(resp.choices[0].message.content)
```

## Useful Commands

```bash
ollama list                  # List downloaded models
ollama ps                    # Show running models
ollama rm llama3.2           # Delete a model
ollama show llama3.2         # Model info
```

## Popular Models

```bash
ollama pull mistral           # 4GB — great for general use
ollama pull codellama         # 4GB — code generation
ollama pull phi3              # 2GB — fast, good for summarization
ollama pull llava             # 4GB — multimodal (text + images)
ollama pull deepseek-coder    # 4GB — coding tasks
```

## Custom System Prompts (Modelfile)

Create a file called `Modelfile`:
```
FROM llama3.2

SYSTEM "You are a helpful assistant who always responds in concise bullet points."
```

Then:
```bash
ollama create my-concise-bot -f Modelfile
ollama run my-concise-bot
```
