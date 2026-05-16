tags: [content, research, ai]
created: 2026-05-15
status: active
# 📖 Research Summary: "Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks" (Lewis et al., 2020)

## 📑 Paper Metadata
- **Authors**: Patrick Lewis, Ethan Perez, Aleksandra Piktus et al. (Facebook AI Research)
- **Venue**: NeurIPS 2020
- **Link**: [arxiv.org/abs/2005.11401](https://arxiv.org/abs/2005.11401)
- **Impact**: The foundational paper that coined and formalized the term "RAG."

## 🎯 Core Contribution
Proposed a general-purpose fine-tuning recipe that combines a **parametric model** (BART) with a **non-parametric memory** (Wikipedia index via DPR). During generation, the model retrieves relevant passages and conditions its output on them.

## 🏗️ Architecture (From the Paper)

```
Query x
    ↓
[DPR Retriever] → Top-K documents {z₁, z₂, ..., zₖ} from Wikipedia
    ↓
[BART Generator] → Conditions on x + {z₁..zₖ} → Output y
```

Two variants:
- **RAG-Sequence**: Uses the same retrieved documents for the entire output sequence.
- **RAG-Token**: Can use different documents for each output token (more flexible but slower).

## 🔬 Key Findings
1. RAG outperformed pure parametric models on knowledge-intensive tasks (Open-Domain QA, Fact Verification).
2. RAG's knowledge can be **updated without retraining** — just swap the document index.
3. RAG generates more **factual, specific, and diverse** responses than seq2seq baselines.

## 💡 Why This Matters for This Vault
This vault's architecture is a direct descendant of this paper:
- **Our retriever**: Smart Connections (nomic-embed-text) → analogous to DPR.
- **Our generator**: Ollama (Llama 3.2) → analogous to BART.
- **Our index**: Obsidian markdown files → analogous to Wikipedia.

The key difference: we operate at **personal knowledge scale** (hundreds-thousands of notes) vs. Wikipedia scale (millions of articles). This changes the retrieval dynamics — at small scale, precision matters more than recall.

## 🧠 Critical Assessment
**Strengths**:
- Elegant decomposition of knowledge into parametric (model weights) and non-parametric (index) components.
- Practical and reproducible.

**Limitations**:
- DPR retriever was trained on Natural Questions — domain-specific retrieval requires fine-tuning the retriever.
- No re-ranking step. Modern RAG systems add a Cross-Encoder for top-K refinement.
- Assumes a static corpus. Real-world knowledge bases change continuously.

## 🔗 Related Notes
- [[01-Learning/RAG_Architecture|Our RAG Implementation]]
- [[01-Learning/Semantic_Search|Modern Retrieval Beyond DPR]]
- [[01-Learning/Vector_Embeddings|Embedding Theory]]

