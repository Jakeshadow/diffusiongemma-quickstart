#!/usr/bin/env python3
"""Chat with DiffusionGemma from the terminal."""

import requests
import sys
import readline  # noqa: enables arrow-key history

MODEL = "google/diffusiongemma-26B-A4B-it"
URL = "http://localhost:8000/v1/chat/completions"

messages = []
print("DiffusionGemma 26B Chat (type /clear to reset, /exit to quit)\n")

while True:
    try:
        user = input("You> ").strip()
    except (EOFError, KeyboardInterrupt):
        break

    if not user:
        continue
    if user == "/exit":
        break
    if user == "/clear":
        messages.clear()
        print("(conversation cleared)\n")
        continue

    messages.append({"role": "user", "content": user})

    try:
        r = requests.post(
            URL,
            json={
                "model": MODEL,
                "messages": messages,
                "max_tokens": 512,
                "temperature": 0.7,
            },
            timeout=120,
        )
        r.raise_for_status()
        reply = r.json()["choices"][0]["message"]["content"]
        messages.append({"role": "assistant", "content": reply})
        print(f"\nDG> {reply}\n")
    except requests.exceptions.ConnectionError:
        print("(model not reachable — is docker compose up?)")
    except Exception as e:
        print(f"(error: {e})")
