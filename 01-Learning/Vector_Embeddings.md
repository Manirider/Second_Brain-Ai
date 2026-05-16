tags: [ai, math, embeddings]
created: 2026-05-15
status: active
difficulty: intermediate
domain: machine-learning
related:
  - RAG_Architecture
  - Semantic_Search
# 🔢 Vector Embeddings: The Geometry of Meaning

## 📖 Definition
Embeddings are a way of representing data (text, images, audio) as points in a high-dimensional space. The distance between points represents semantic similarity.

## 📐 Mathematical Foundation
The most common metric for similarity is **Cosine Similarity**:
$$\text{similarity} = \cos(\theta) = \frac{\mathbf{A} \cdot \mathbf{B}}{\|\mathbf{A}\| \|\mathbf{B}\|}$$

## 🛠️ The `nomic-embed-text` Choice
In this vault, we use `nomic-embed-text` because:
1. **Long Context**: Supports up to 8k tokens.
2. **Local Performance**: Optimized for CPU/GPU local inference.
3. **Open Source**: Ensures data privacy (no cloud leakage).

## 🏢 Use Cases
- **Semantic Search**: Finding "dog" when searching for "puppy".
- **Recommendation Systems**: Finding similar papers based on abstract content.
- **Anomaly Detection**: Identifying outliers in a data stream.

## 🧠 Human Reflection
When I first started using embeddings, I treated them like black boxes. But visualizing them with T-SNE or UMAP helped me realize that the "meaning" is literally just spatial position. It's beautiful that language can be mapped to geometry.

## ⚠️ Limitations
- **Polysemy**: Words with multiple meanings (e.g., "bank") can be tricky without enough context.
- **Dimension Overhead**: Higher dimensions (e.g., 1536) provide more nuance but require more memory and slower search.

## 🔗 Related Notes
- [[RAG_Architecture|RAG Pipeline Integration]]
- [[06-Mistakes/Embedding_Dimension_Mismatch|Mistake: Dimension Mismatch]]

