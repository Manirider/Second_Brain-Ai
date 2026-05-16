tags: [diagram, architecture, rag]
created: 2026-05-15
# 📊 Diagram: Advanced RAG Flow

## The Query-to-Answer Pipeline

This diagram illustrates the full lifecycle of a query within the Second Brain Vault, highlighting the interactions between Obsidian, Smart Connections, Ollama, and the Vector Store.

```mermaid
sequenceDiagram
    participant User as 🧑‍💻 User
    participant Obsidian as 📝 Obsidian (UI)
    participant SC as 🧠 Smart Connections
    participant Nomic as 🔢 nomic-embed-text
    participant VectorDB as 🗄️ Embedded Vector Store
    participant Llama as 🦙 llama3.2 (8B)

    User->>Obsidian: "How do I fix Docker volumes?"
    Obsidian->>SC: Intercept Query
    SC->>Nomic: Embed Query (Text → 768d Vector)
    Nomic-->>SC: Return Query Vector
    
    rect rgb(35, 39, 56)
        Note over SC,VectorDB: Semantic Search Phase
        SC->>VectorDB: ANN Search (Cosine Similarity)
        VectorDB-->>SC: Top-K Context Chunks
        SC->>SC: Apply Metadata Filters (ex: status=resolved)
    end

    SC->>SC: Construct Grounded Prompt

    rect rgb(26, 28, 41)
        Note over SC,Llama: Generation Phase
        SC->>Llama: Prompt: [System Constraints] + [Context] + [Query]
        Llama-->>SC: Streamed Response Tokens
    end

    SC-->>Obsidian: Render Markdown Response
    Obsidian-->>User: "Based on your post-mortem..."

```

## Key Architectural Highlights
1. **Local Isolation**: The entire flow occurs locally. Notice that no internet-bound API gateways are present.
2. **Dimension Constraints**: `nomic-embed-text` operates strictly in 768 dimensions. Any mismatch here causes silent search failures (see [[06-Mistakes/Embedding_Dimension_Mismatch]]).
3. **Filtering**: Post-retrieval filtering in Smart Connections limits results to relevant files, increasing precision.

## 🔗 Related Notes
- [[01-Learning/RAG_Architecture|RAG Pipeline Deep Dive]]
- [[03-Projects/Life_OS|Vault Infrastructure]]

