.PHONY: up down logs check download clean

up:
	docker compose up -d
	@echo "Waiting for model to load (up to 120s)..."
	@docker compose logs -f --tail 10

down:
	docker compose down

logs:
	docker compose logs -f --tail 50

check:
	@curl -s http://localhost:8000/health && echo "  Model ready" || echo "  Model not ready yet"

download:
	@echo "Pulling latest vLLM image..."
	docker pull vllm/vllm-openai:latest
	@echo "Starting model download (first run only)..."
	docker compose up -d

clean:
	docker compose down -v
	rm -rf ./logs/*
