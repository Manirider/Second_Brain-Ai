tags: [mistake, docker, networking]
created: 2026-05-15
status: resolved
severity: medium
related:
  - Docker_Networking
  - FastAPI_Production
# ⚠️ Mistake: Docker Container DNS Resolution Failure

### Goal
Connect a FastAPI application container to the Ollama inference container using Docker Compose's built-in service discovery (e.g., `http://ollama:11434`).

### Problem
The FastAPI container kept throwing `ConnectionRefusedError` when trying to reach the Ollama API at `http://ollama:11434/api/generate`. Direct `curl` from the host machine to `http://localhost:11434` worked perfectly fine.

### Root Cause
Two separate issues compounding:

1. **Network Isolation**: The FastAPI service was on the default `bridge` network, and the Ollama service was on a custom `ai-network`. Containers on different Docker networks **cannot resolve each other's service names**.

2. **Hardcoded `localhost`**: The FastAPI code used `http://localhost:11434` instead of `http://ollama:11434`. Inside a container, `localhost` refers to the container itself, not the host machine.

### Fix
```yaml
services:
  ollama:
    networks:
      - ai-network

  fastapi-app:
    networks:
      - ai-network
    environment:
      - OLLAMA_URL=http://ollama:11434

networks:
  ai-network:
    driver: bridge

```

```python
import os
OLLAMA_URL = os.getenv("OLLAMA_URL", "http://localhost:11434")

```

### Lesson Learned
**Docker networking has three traps for newcomers:**
1. `localhost` inside a container = the container itself (not the host).
2. Containers on different networks are completely isolated.
3. Service name DNS resolution only works on **custom networks**, not the default bridge.

### Prevention Strategy
1. Always explicitly define a shared network in `docker-compose.yml`.
2. Never hardcode `localhost` for inter-container communication. Use environment variables pointing to service names.
3. Test inter-container connectivity with `docker exec <container> ping <service_name>` before debugging application code.

### 🧠 Human Reflection
I lost an hour on this because I kept debugging the Python code (checking timeouts, retries, async patterns) when the actual problem was infrastructure-level. The mental model shift — "inside a container, the network is different" — takes time to internalize. Now I always verify network connectivity first before touching application code.

