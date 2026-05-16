tags: [snippet, docker, devops, mlops]
created: 2026-05-15
# 📝 Snippet: Docker Compose with GPU Passthrough

> Standard template for deploying ML containers that require NVIDIA GPU access. Requires `nvidia-container-toolkit` on the host.

```yaml
version: '3.8'

services:
  inference-server:
    build:
      context: .
      dockerfile: Dockerfile
    container_name: ml-inference-prod
    restart: unless-stopped
    ports:
      - "127.0.0.1:8000:8000"
    environment:
      - MODEL_PATH=/models/production.onnx
      - CUDA_VISIBLE_DEVICES=0
      - OMP_NUM_THREADS=4
    volumes:
      - model_weights:/models
    deploy:
      resources:
        reservations:
          devices:
            - driver: nvidia
              count: 1
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:8000/health"]
      interval: 30s
      timeout: 10s
      retries: 3
    networks:
      - backend-tier

volumes:
  model_weights:

networks:
  backend-tier:
    driver: bridge

```

## Why this matters:
Without the `deploy.resources.reservations.devices` block, your ML container will silently fall back to CPU inference, causing latency to spike by 10-50x.

