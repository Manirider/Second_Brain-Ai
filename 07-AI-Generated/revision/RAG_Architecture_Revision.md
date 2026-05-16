tags: [ai, revision, rag]
created: 2026-05-15
source: [[01-Learning/RAG_Architecture]]
generated-by: llama3.2
review-date: 2026-06-15
# 🔄 Revision: RAG Architecture — Spaced Repetition Pack

## Source: [[01-Learning/RAG_Architecture]]

### 🧠 Flashcard 1
**Q**: What are the four layers of a RAG pipeline?

**A**: Ingestion → Retrieval → Augmentation → Generation.

### 🧠 Flashcard 2
**Q**: What is the difference between a bi-encoder and a cross-encoder in RAG?

**A**: A bi-encoder embeds query and document *separately* (fast, used for initial retrieval). A cross-encoder processes query and document *together* (slow, used for re-ranking top-K results for precision).

### 🧠 Flashcard 3
**Q**: What is the "Lost in the Middle" problem in RAG?

**A**: LLMs have difficulty attending to information placed in the *middle* of a long context window. The most important context should be placed at the beginning or end of the injected prompt.

### 🧠 Flashcard 4
**Q**: What is a grounding constraint and why is it critical?

**A**: A grounding constraint is an instruction in the system prompt (e.g., "Only answer based on the provided context") that prevents the LLM from drawing on parametric knowledge. Without it, the model will hallucinate confidently when the retrieved context is insufficient.

### 📊 Revision Stats
- Last Reviewed: 2026-05-15
- Next Review: 2026-06-15
- Confidence: ⭐⭐⭐⭐ (Strong, needs cross-encoder practice)

> [!NOTE]
> This revision pack was auto-generated. Human review on 2026-05-15 — all flashcards verified correct.

