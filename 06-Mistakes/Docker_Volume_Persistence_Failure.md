tags: [mistake, docker, devops]
created: 2026-05-15
status: resolved
severity: high
# ⚠️ Mistake: Docker Volume Persistence Failure

### Goal
Persist Ollama model data across container restarts and updates.

### Problem
After running `docker-compose down` and `docker-compose up`, all pulled models (Llama 3.2, etc.) were missing. I had to re-download 10GB of data every time I modified the compose file.

### Root Cause
I used a **bind mount** to a temporary directory instead of a **named volume**. Specifically:
```yaml
volumes:
  - /tmp/ollama:/root/.ollama

```
In Windows/WSL2, `/tmp` is cleared on reboot, leading to total data loss.

### Fix
Implemented a named volume in `docker-compose.yml`:
```yaml
volumes:
  ollama_data:

services:
  ollama:
    volumes:
      - ollama_data:/root/.ollama

```

### Lesson Learned
Always prefer **Named Volumes** for application data that must persist across lifecycle events, especially for large assets like LLM models. Bind mounts are better for code mirroring in dev, but volumes are superior for managed data.

### Prevention Strategy
- Use `docker volume ls` to verify volume existence.
- Implement a health check script that verifies the presence of model files in the volume.
- Added this to the [[03-Projects/Life_OS|Infrastructure Checklist]].

### 🧠 Human Insight
This wasted 2 hours of my time during a crunch period. It reminded me that "Infrastructure as Code" is only as good as your understanding of the underlying storage drivers. Don't take persistence for granted.

