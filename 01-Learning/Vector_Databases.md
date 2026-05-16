tags: [ai, vector-databases, infrastructure]
created: 2026-05-15
status: active
difficulty: intermediate
domain: ai-engineering
related:
  - Vector_Embeddings
  - Semantic_Search
  - RAG_Architecture
# 🗄️ Vector Databases: Infrastructure for Semantic Memory

## 📖 Definition
A Vector Database is a specialized database optimized for storing, indexing, and querying **high-dimensional vectors** (embeddings). While traditional databases search by equality or range, vector databases search by **similarity** — finding the nearest neighbors in embedding space.

## 🏗️ Architecture of a Vector Database

```
[Embedding Input (768-dim float array)]
    ↓
[Index Layer]
    ├── HNSW Graph (default for most DBs)
    ├── IVF (Inverted File Index)
    └── PQ (Product Quantization for compression)
    ↓
[Storage Layer]
    ├── Vector Data (binary float arrays)
    └── Metadata (JSON/key-value pairs)
    ↓
[Query Engine]
    ├── ANN Search (Approximate Nearest Neighbor)
    ├── Metadata Filtering (pre/post-filter)
    └── Hybrid Search (vector + keyword)
```

## 📊 The Landscape (2025-2026)

| Database | Type | Best For | Pricing Model |
|:---|:---|:---|:---|
| **Pinecone** | Managed SaaS | Fast start, no ops | Per-vector pricing |
| **Weaviate** | Self-hosted/Cloud | Hybrid search, multi-modal | Open source + managed |
| **Chroma** | Embedded (in-process) | Prototyping, small scale | Free (OSS) |
| **Qdrant** | Self-hosted/Cloud | Performance, Rust-based | Open source + managed |
| **Milvus** | Self-hosted | Large-scale, GPU-accelerated | Open source |
| **pgvector** | PostgreSQL extension | Existing Postgres users | Free (extension) |
| **FAISS** | Library (Meta) | Research, offline batch | Free (library) |

## 🎯 Decision Matrix: How to Choose

```
Do you need a managed service?
├── Yes → Pinecone (simplest) or Weaviate Cloud
└── No
    ├── Already using PostgreSQL? → pgvector
    ├── Need < 100K vectors? → Chroma (embedded)
    ├── Need > 10M vectors? → Milvus or Qdrant
    └── Research/offline? → FAISS
```

## 🧮 Index Types Deep Dive

### HNSW (Hierarchical Navigable Small World)
- **Pros**: Highest recall, sub-millisecond latency.
- **Cons**: High memory usage (stores full graph in RAM).
- **When**: Default choice for < 10M vectors with RAM budget.

### IVF (Inverted File Index)
- **Pros**: Lower memory, works with disk-based storage.
- **Cons**: Requires training step; recall depends on `nprobe` parameter.
- **When**: Large-scale datasets where RAM is constrained.

### PQ (Product Quantization)
- **Pros**: 10-50x compression of vector storage.
- **Cons**: Lossy compression; reduces recall by 2-5%.
- **When**: Billion-scale datasets where storage cost matters.

## 💻 Practical: pgvector Setup
```sql
-- Enable extension
CREATE EXTENSION vector;

-- Create table with embedding column
CREATE TABLE documents (
    id SERIAL PRIMARY KEY,
    content TEXT,
    metadata JSONB,
    embedding vector(768)  -- nomic-embed-text dimension
);

-- Create HNSW index
CREATE INDEX ON documents USING hnsw (embedding vector_cosine_ops)
WITH (m = 16, ef_construction = 200);

-- Query: find 5 most similar documents
SELECT content, 1 - (embedding <=> $query_vector) AS similarity
FROM documents
ORDER BY embedding <=> $query_vector
LIMIT 5;

```

## ⚠️ Common Mistakes
- **No metadata filtering**: Retrieving the "most similar" note from 2 years ago when the user asked about this week's work. Always combine vector search with metadata filters (date, category, status).
- **Ignoring index build time**: HNSW index construction on 1M vectors takes 10-30 minutes. Plan for re-indexing windows.
- **Not benchmarking recall**: ANN search is *approximate*. Measure recall@10 against brute-force to know your accuracy.

## 🧠 Human Insight
I spent a week evaluating Pinecone vs Chroma vs pgvector for a RAG project. My conclusion: **for teams already running PostgreSQL, pgvector wins on operational simplicity.** One fewer database to manage, monitor, backup, and secure. The performance difference at < 1M vectors is negligible. Operational complexity is the hidden cost that benchmarks don't measure.

For this vault (Smart Connections), the vector store is embedded within the plugin — a pragmatic choice that trades scalability for zero-config simplicity.

## 🔗 Related Notes
- [[Vector_Embeddings|How Vectors Are Created]]
- [[Semantic_Search|How Vectors Are Queried]]
- [[RAG_Architecture|The Full RAG Pipeline]]

