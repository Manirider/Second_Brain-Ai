tags: [ai, summary, rag]
created: 2026-05-15
source: 
  - [[01-Learning/Vector_Embeddings]]
  - [[01-Learning/Semantic_Search]]
  - [[01-Learning/Vector_Databases]]
generated-by: llama3.2
# 📝 Summary: The Embedding-to-Retrieval Pipeline

## Source Notes
Synthesized from [[01-Learning/Vector_Embeddings]], [[01-Learning/Semantic_Search]], and [[01-Learning/Vector_Databases]].

## Executive Summary
The path from raw text to intelligent retrieval follows three stages: **Encode → Index → Query**. Each stage has critical design decisions that compound into the overall retrieval quality.

## Stage-by-Stage Breakdown

### Stage 1: Encode (Text → Vector)
- **Model Choice**: `nomic-embed-text` (768 dimensions, 8K context)
- **Critical Insight**: The embedding model determines the "lens" through which the system sees meaning. A model trained on code will have different vector neighborhoods than one trained on legal text.
- **Decision Made**: nomic-embed-text was chosen over `all-MiniLM-L6-v2` (384 dims) for higher dimensional fidelity, despite ~40% more memory usage.

### Stage 2: Index (Vector → Searchable Structure)
- **Algorithm**: HNSW (Hierarchical Navigable Small World)
- **Critical Insight**: The index is not just storage — it's a **trade-off between speed and recall**. Higher `ef_construction` parameters improve recall but slow down index building.
- **Decision Made**: Smart Connections uses an embedded index (no external DB), trading scalability for zero-configuration simplicity.

### Stage 3: Query (User Input → Relevant Notes)
- **Method**: Cosine similarity over Top-K retrieval
- **Critical Insight**: Pure vector search fails on precise queries (error codes, model names). Hybrid search (BM25 + Vector) is the production standard.
- **Gap Identified**: This vault currently lacks hybrid search capability — a limitation of the Smart Connections plugin.

## Key Takeaway
> The quality of retrieval is the ceiling of RAG quality. A perfect LLM with poor retrieval will hallucinate. A modest LLM with excellent retrieval will ground correctly.

## Connections
- This pipeline feeds into [[01-Learning/RAG_Architecture|the RAG Architecture]] at the Retrieval Layer.
- The [[06-Mistakes/Embedding_Dimension_Mismatch|Embedding Mismatch Bug]] occurred at the Stage 1 → Stage 2 boundary.

> [!NOTE]
> Auto-generated summary. Human-reviewed on 2026-05-15. All claims verified.

