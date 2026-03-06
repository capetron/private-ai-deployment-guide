# Inference Framework Comparison: Ollama vs vLLM vs llama.cpp

## Overview

| Feature | Ollama | vLLM | llama.cpp |
|---------|--------|------|-----------|
| **Primary language** | Go + C++ | Python + C++ | C/C++ |
| **License** | MIT | Apache 2.0 | MIT |
| **Install complexity** | Very easy | Moderate | Moderate (build from source) |
| **Model format** | GGUF (auto-convert) | HuggingFace (safetensors) | GGUF |
| **Multi-GPU** | No | Yes (tensor parallel) | Limited (layer split) |
| **Continuous batching** | No | Yes | Limited (llama-server) |
| **Memory efficiency** | Good | Excellent (PagedAttention) | Good (quantization) |
| **CPU inference** | Limited | No | Excellent |
| **NVIDIA CUDA** | Yes | Yes | Yes |
| **AMD ROCm** | Yes | Improving | Yes |
| **Apple Metal** | Yes | No | Yes |
| **Vulkan** | No | No | Yes |
| **OpenAI-compatible API** | Yes | Yes | Yes (llama-server) |
| **Web UI** | Via Open WebUI | Via Open WebUI | Via llama-server |
| **Model management** | Built-in (pull/push) | External | External |
| **Fine-tuning support** | No (inference only) | No (inference only) | No (inference only) |

## When to Use Each

### Use Ollama When:
- You want the fastest path to a working private AI setup
- Your team has 5-20 users
- You have a single GPU
- You want built-in model management (similar to Docker)
- Cross-platform support matters (Linux, macOS, Windows)

### Use vLLM When:
- You need maximum throughput for many concurrent users
- You have multiple GPUs (tensor parallelism)
- You are building production API services
- You need OpenAI API drop-in replacement
- You want continuous batching for efficiency

### Use llama.cpp When:
- You need to run on CPU (no GPU available)
- You want the smallest possible memory footprint
- You need to support unusual hardware (Vulkan, Metal, CPU)
- Single-user latency is more important than throughput
- You are deploying to edge devices or embedded systems

## Performance Benchmarks (Typical)

*Results vary by hardware, model, and configuration. These are representative numbers on an RTX 4090 with Llama 3.1 8B.*

| Metric | Ollama | vLLM | llama.cpp |
|--------|--------|------|-----------|
| **Tokens/sec (single user)** | 60-80 | 50-70 | 80-100 |
| **Tokens/sec (10 concurrent)** | 8-12/user | 30-50/user | 10-15/user |
| **Time to first token** | 200-400ms | 150-300ms | 100-250ms |
| **VRAM usage (FP16)** | ~9 GB | ~8.5 GB | N/A (uses GGUF) |
| **VRAM usage (Q4_K_M)** | ~5 GB | N/A | ~5 GB |

## API Compatibility

All three support the OpenAI chat completions API format:

```bash
curl http://localhost:PORT/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "llama3.1:8b",
    "messages": [{"role": "user", "content": "Hello!"}]
  }'
```

**Ollama**: Port 11434 (also supports `/api/chat` native format)
**vLLM**: Port 8000 (full OpenAI API compatibility including embeddings)
**llama.cpp**: Port 8080 via `llama-server` (subset of OpenAI API)

---

*Comparison by [Petronella Technology Group](https://petronellatech.com). For AI infrastructure consulting, contact 919-348-4912.*
