# DiffusionGemma Quickstart

Run Google's DiffusionGemma 26B locally in 5 minutes with Docker.

## Prerequisites

- NVIDIA GPU with ≥24 GB VRAM (RTX 3090, 4090, A5000, A6000, A100)
- Docker + nvidia-container-toolkit
- Ubuntu 22.04/24.04 (or WSL2 on Windows)

## Quickstart

```bash
# 1. Clone and enter
git clone https://github.com/Jakeshadow/diffusiongemma-quickstart.git
cd diffusiongemma-quickstart

# 2. Download the model and start serving
docker compose up -d

# 3. Test it
curl http://localhost:8000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "google/diffusiongemma-26B-A4B-it",
    "messages": [{"role": "user", "content": "Explain how a diffusion LLM works in 3 sentences."}],
    "max_tokens": 256,
    "temperature": 0.7
  }'
```

First run downloads ~16 GB of model weights. Subsequent starts skip the download. Model loading takes 60-90 seconds.

## What You Get

- vLLM serving DiffusionGemma 26B-A4B on `localhost:8000`
- OpenAI-compatible `/v1/chat/completions` endpoint
- Automatic restart after reboot (`unless-stopped`)
- Log rotation (50 MB × 3 files)
- Health check that waits for model load (120s start period)

## GPU Troubleshooting

```bash
# Check GPU is visible to Docker
docker run --rm --gpus all nvidia/cuda:12.6-base-ubuntu22.04 nvidia-smi

# Check nvidia-container-toolkit version
nvidia-ctk --version

# Reset GPU if container fails to start
sudo nvidia-smi -r
```

## Next Steps

This gets you running. For production deployment (multi-user serving, TLS, monitoring, 20+ error fixes), see the full manual:

**https://diffrun.dev/production-guide/**

For other inference backends (Ollama, llama.cpp, LM Studio, GGUF conversion):

**https://diffrun.dev**

## License

MIT. This is an unofficial community resource. Not affiliated with Google.
