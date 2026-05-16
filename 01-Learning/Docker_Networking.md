tags: [devops, docker, networking]
created: 2026-05-15
status: active
difficulty: intermediate
domain: infrastructure
related:
  - MLOps_Lifecycle
  - Distributed_Systems
# 🐳 Docker Networking: Connecting the Intelligence Layer

## 📖 Definition
Docker networking enables containers to communicate with each other and the outside world through isolated, virtual network interfaces. Understanding network drivers is critical for multi-service AI architectures.

## 🗺️ Network Driver Reference

| Driver | Scope | Use Case |
|:---|:---|:---|
| `bridge` | Single host | Default dev; inter-container comms |
| `host` | Single host | Low-latency, no NAT (prod with care) |
| `overlay` | Multi-host | Swarm / Kubernetes cross-node |
| `macvlan` | Single host | When containers need physical MACs |
| `none` | Single host | Fully isolated containers |

## 🏗️ This Vault's Network Design
```yaml
networks:
  ai-network:
    driver: bridge

```
The `ai-network` bridge allows the `ollama-brain` and `model-helper` containers to communicate via service name (e.g., `http://ollama:11434`), acting as an internal DNS system.

## 🔬 Container DNS Resolution
Docker's embedded DNS server (at `127.0.0.11`) resolves service names to container IPs:
```bash
curl http://ollama:11434/api/tags
curl http://172.17.0.2:11434/api/tags

```

## 📡 Port Mapping Deep Dive
```
Host:Port → Container:Port
11434:11434 (Ollama API exposed to host)
```
- The left side (11434) is the **host port** — what your local machine sees.
- The right side (11434) is the **container port** — what Ollama listens on internally.

## ⚠️ Common Production Mistakes
- **Exposing all ports publicly**: Always use `127.0.0.1:11434:11434` in production to bind only to localhost.
- **Hardcoding IP addresses**: Container IPs change on restart. Always use service names.
- **Missing network specification**: Containers on different default networks cannot communicate.

## 🛡️ Security Best Practice (Production Hardening)
```yaml
services:
  ollama:
    ports:
      - "127.0.0.1:11434:11434"

```

## 🧠 Human Insight
I spent an embarrassing 45 minutes debugging why two containers couldn't talk, only to realize they were on different networks (one used the default `bridge`, the other a custom named network). Docker's documentation makes this seem simple, but the implicit default network behavior is a frequent source of confusion.

## 🔗 Related Notes
- [[MLOps_Lifecycle|Orchestration in Production ML]]
- [[06-Mistakes/Docker_Volume_Persistence_Failure|Post-Mortem: Volume Failures]]

