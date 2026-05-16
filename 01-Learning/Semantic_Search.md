tags: [ai, search, information-retrieval]
created: 2026-05-15
status: active
difficulty: intermediate
domain: ai-engineering
related:
  - RAG_Architecture
  - Vector_Embeddings
  - MLOps_Lifecycle
# 🔍 Semantic Search: Beyond Keyword Matching

## 📖 Definition
Semantic Search understands the **intent and contextual meaning** of a query, rather than just looking for string matches. It operates in the space of **ideas**, not characters.

## 🆚 Keyword vs. Semantic Search

| Dimension | Keyword Search (BM25) | Semantic Search (ANN) |
|:---|:---|:---|
| **Query** | "dog bite" | Finds "canine attack", "puppy scratch" |
| **Speed** | O(1) inverted index | O(log n) with HNSW graphs |
| **Accuracy** | Literal match only | Intent-aware |
| **Infra Cost** | Low | Medium (GPU beneficial) |
| **Best For** | Exact lookups, logs | Research, Q&A, exploration |

## 🧮 How It Works
1. **Offline**: Embed all documents → store in vector DB.
2. **Online**: Embed the user query → compute cosine similarity → return top-K.

## ⚡ HNSW Graphs (The Secret Weapon)
Hierarchical Navigable Small World (HNSW) is the indexing algorithm behind fast ANN (Approximate Nearest Neighbor) search. It builds a layered graph where each node connects to its "neighborhood," enabling sub-millisecond lookups at billion-scale.

```
Layer 2 (coarse):  [A] -------> [Z]
Layer 1 (medium):  [A] -> [G] -> [P] -> [Z]
Layer 0 (fine):    [A]-[B]-[C]...[X]-[Y]-[Z]
```

## 🏢 Production-Grade Architecture (Hybrid Search)
In production, **never use semantic search alone**. Use **Hybrid Search**:
```python
final_score = alpha * semantic_score + (1 - alpha) * bm25_score

```

## ⚠️ Common Mistakes
- Relying purely on L2 distance (Euclidean) instead of Cosine for text embeddings.
- Forgetting to normalize embeddings before indexing.
- Not handling multi-lingual queries in a multilingual embedding space.

## 🎤 Interview Angle
*"How would you handle a semantic search system that gives irrelevant results for very specific technical queries?"*
**Answer:** Add a **Re-ranking step**. Use a Cross-Encoder model (e.g., `cross-encoder/ms-marco-MiniLM`) to re-score the top-K results from the bi-encoder (vector search). This adds precision at the cost of slightly more latency.

## 🧠 Human Insight
I initially dismissed BM25 as "legacy" tech. After deploying a pure vector search in production and watching it fail on precise technical queries (model names, version numbers, exact error codes), I deeply respect hybrid search. Never dismiss a tool without understanding its failure modes.

## 🔗 Related Notes
- [[RAG_Architecture|How Semantic Search fits into RAG]]
- [[Vector_Embeddings|The Maths Behind It]]
- [[06-Mistakes/Embedding_Dimension_Mismatch|Mistake: Embedding Mismatch Bug]]

