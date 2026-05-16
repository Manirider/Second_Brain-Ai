tags: [architecture, security, api-gateway]
created: 2026-05-15
status: active
domain: security
related:
  - RAG_Architecture
  - REST_API_Design
# 🛡️ Architecture Decision: API Gateway for Local LLMs

## 📝 Context
By default, **Ollama runs unauthenticated**. While this is acceptable for isolated local development, exposing a local inference engine without authentication is an anti-pattern for a production-grade infrastructure, especially if the internal network is accessible by other devices or if we want to selectively route different agents to the engine.

The user provided an API key: `-5cff7318e4b2489bbcb772ceb3ea6482.MWBbg5fX0nQGUfqvOnyOHYGd`. 
Since Ollama natively does not support bearer tokens, we must introduce an **API Gateway / Proxy Layer**.

## 🏗️ Decision: LiteLLM Proxy
We have deployed **LiteLLM** alongside Ollama in the `docker-compose.yml`.

### Why LiteLLM?
1. **Security (Zero-Trust Local)**: It wraps the raw Ollama endpoint and forces all traffic through an authentication layer. We map the provided API key to the `LITELLM_MASTER_KEY`.
2. **OpenAI Compatibility**: Plugins like Obsidian's *Smart Connections* expect an OpenAI-formatted REST API. LiteLLM dynamically translates OpenAI-formatted `/v1/chat/completions` requests into Ollama's native JSON schema.
3. **Observability**: It gives us standardized logging, cost tracking (if we add external APIs later), and request load balancing if we decide to run multiple Ollama nodes.

## 🔌 Connection Details for Obsidian
To connect the vault to the local brain securely, configure the plugin as follows:
- **API Host**: `http://localhost:4000`
- **API Key**: The provided Ollama key (now stored in `.env` and ingested by Docker)
- **Model Name**: `llama3.2`

> **Engineering Principle:** Local does not mean insecure. Always wrap raw inference engines in an API gateway.

