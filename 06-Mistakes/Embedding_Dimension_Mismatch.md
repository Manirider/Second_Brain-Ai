tags: [mistake, ai, embeddings]
created: 2026-05-15
status: resolved
severity: medium
related:
  - Vector_Embeddings
  - RAG_Architecture
# ⚠️ Mistake: Embedding Dimension Mismatch

### Goal
Switch the embedding model from `all-MiniLM-L6-v2` (384 dimensions) to `nomic-embed-text` (768 dimensions) to improve retrieval accuracy in the Vault's RAG pipeline.

### Problem
After swapping the embedding model in Smart Connections configuration, all semantic searches returned completely irrelevant results — every query returned the same 5 unrelated notes.

### Root Cause
The **existing vector index was built with 384-dimensional embeddings**, but the new model generates **768-dimensional vectors**. The cosine similarity calculations between vectors of incompatible dimensions were mathematically meaningless (the vector store was silently padding/truncating without error).

The issue was compounded by the fact that the Smart Connections plugin had a cached embedding state that was not invalidated when the model was changed, so it appeared to be "working" (returning results) but was computing distances on corrupted vectors.

### Fix
1. **Force full re-index**: Deleted the `.smart-env` cache folder to invalidate all stored embeddings.
2. **Verify before trusting**: After re-indexing, ran 5 known-good semantic queries and manually verified the top-3 results made sense.
3. **Documented the model change** in `README_VAULT.md` alongside the embedding dimension.

### Lesson Learned
**Embeddings are model-specific artifacts.** You cannot mix embeddings from different models in the same index. A vector index is only valid for the exact model + version used to create it. Changing the model requires a complete re-index.

This applies equally to any vector database in production (Pinecone, Weaviate, Chroma). If you upgrade your embedding model, plan a full re-indexing downtime window.

### Prevention Strategy
1. Store the `embedding_model` name and `dimension` as index metadata.
2. On startup, validate that the configured model matches the index metadata.
3. Automate index versioning: `vault-index-v1-minilm384`, `vault-index-v2-nomic768`.

### 🧠 Human Reflection
This was a surprisingly subtle bug because the system didn't crash — it just returned garbage results confidently. Silent corruption is often more dangerous than a loud failure. A system that fails silently requires you to already know what "correct" looks like to detect the problem.

