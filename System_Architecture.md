tags: [architecture, diagram, system-design]
created: 2026-05-15
# 🏗️ System Architecture

## Overview
The Second Brain v2.0 is a local-first, privacy-preserving AI Knowledge Operating System. It implements a Retrieval-Augmented Generation (RAG) architecture without relying on external cloud providers.

## Component Diagram

```mermaid
graph TD
    subgraph Frontend [Obsidian Interface]
        A[Markdown Files] -->|Metadata| B(Dataview JS)
        B -->|Renders| C[Dashboards]
        A -->|Text| D(Smart Connections Plugin)
    end

    subgraph API Gateway [Docker Network]
        D -->|Authenticated REST /v1| E[LiteLLM Proxy :4000]
        E -->|LITELLM_MASTER_KEY Validation| E
    end

    subgraph Intelligence Engine [Ollama Container]
        E -->|Raw JSON requests| F[Ollama Server :11434]
        F -->|Embeddings| G[(nomic-embed-text)]
        F -->|Inference| H[(llama3.2)]
    end

    subgraph Storage Layer
        G -->|Vectors| I[(SQLite Local Vector DB)]
        I -->|Semantic Search| D
    end

    classDef obsidian fill:#483699,stroke:#fff,stroke-width:2px,color:#fff;
    classDef docker fill:#2496ED,stroke:#fff,stroke-width:2px,color:#fff;
    classDef ollama fill:#000,stroke:#fff,stroke-width:2px,color:#fff;

    class A,B,C,D,I obsidian;
    class E docker;
    class F,G,H ollama;

```

## Data Flow: Semantic Query
1. The user types a query in the Obsidian Chat sidebar.
2. The Smart Connections plugin converts the query to a vector using the local SQLite index.
3. The plugin retrieves the top-K chunks of relevant markdown notes.
4. A system prompt is constructed combining the user's query and the retrieved chunks.
5. The prompt is sent to `http://localhost:4000/v1/chat/completions`.
6. LiteLLM intercepts, validates the `.env` API key, and forwards the payload to Ollama.
7. `llama3.2` streams the grounded response back to the Obsidian UI.

## Tradeoff Analysis
- **Why LiteLLM instead of raw Ollama?** Ollama runs unauthenticated. LiteLLM provides a zero-trust wrapper, standardizes the API to OpenAI specs, and provides request logging.
- **Why Local SQLite for Vectors instead of Pinecone?** Privacy. All engineering notes, architectural designs, and career strategies remain physically on the host machine.
- **Why Docker?** Ensures the inference environment is perfectly reproducible across workstations without dealing with conflicting CUDA drivers or OS-specific paths.

