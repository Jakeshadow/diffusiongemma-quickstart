#!/usr/bin/env bash
set -euo pipefail

# Test DiffusionGemma with a few prompts covering different tasks.
# Requires: running @ http://localhost:8000 (docker compose up -d first)

BASE="http://localhost:8000/v1/chat/completions"
MODEL="google/diffusiongemma-26B-A4B-it"

prompt() {
  echo ""
  echo "=== $1 ==="
  curl -s "$BASE" \
    -H "Content-Type: application/json" \
    -d "{
      \"model\": \"$MODEL\",
      \"messages\": [{\"role\": \"user\", \"content\": \"$2\"}],
      \"max_tokens\": 200,
      \"temperature\": 0.7
    }" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['choices'][0]['message']['content'])" 2>/dev/null || echo "(error or model not ready yet)"
}

prompt "Code Generation" \
  "Write a Python function that computes SHA256 hashes of all files in a directory recursively. Return a dict of {filename: hash}."

prompt "Text Generation" \
  "Explain the transformer architecture to a developer who knows Python but has never touched ML."

prompt "Creative" \
  "Write a haiku about debugging a segfault at 2 AM."
