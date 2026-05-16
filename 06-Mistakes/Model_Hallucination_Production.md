tags: [mistake, ai, production]
created: 2026-05-15
status: resolved
severity: critical
related:
  - RAG_Architecture
  - MLOps_Pipeline
# ⚠️ Mistake: LLM Hallucination in Production

### Goal
Deploy a document Q&A chatbot over internal HR policy documents. Users should receive accurate answers about leave policies, benefits, and processes.

### Problem
After 2 weeks in production, users reported that the chatbot was confidently stating incorrect leave allowances (e.g., "You have 30 days of annual leave" when the policy stated 20). One employee made a formal leave request based on the chatbot's incorrect answer, creating an HR incident.

### Root Cause
A **cascade of three failures**:
1. **Chunking Overlap**: The leave policy document was split such that "30 days" (appearing in the context of a contractor policy) bled into a chunk retrieved for an employee query.
2. **Missing Grounding Prompt**: The original prompt did not include the instruction "Only answer based on the provided context. If the context doesn't contain the answer, say 'I don't have that information.'"
3. **No Confidence Scoring**: The system returned all answers with equal presentation weight, giving no signal about retrieval confidence.

### Fix
**Immediate (24h):**
- Added a hard grounding constraint to the system prompt.
- Implemented confidence-threshold filtering: if the top-K cosine similarity score is below 0.75, respond with "I couldn't find reliable information on this topic."

**Structural (1 week):**
- Rewrote chunking strategy to use **document-aware splitting** (split on section headers, never mid-sentence).
- Added chunk metadata (`source_section`, `document_version`) to every retrieved chunk.
- Implemented a `grounding_score` field in the API response, logged to the monitoring dashboard.

**Validation:**
- Created a 50-question benchmark dataset from the HR policy documents.
- Before fix: 78% accuracy. After fix: 96% accuracy.

### Lesson Learned
**Grounding is not optional in production RAG.** A model will always generate *something*. Without explicit constraints and confidence thresholds, it will hallucinate confidently on topics it doesn't know. The RAG pipeline is only as good as its retrieval quality + its prompt constraints.

### Prevention Strategy
1. Every RAG deployment must have a grounding instruction in the system prompt.
2. Every deployment must have a benchmark dataset with ground truth Q&A pairs.
3. Confidence-based fallbacks are mandatory, not optional.
4. See updated [[03-Projects/Life_OS|Vault Infrastructure Checklist]] for the RAG deployment checklist.

### 🧠 Human Reflection
This incident taught me the difference between a **demo** and a **production system**. In a demo, a confident wrong answer makes you look smart. In production, it creates HR incidents. The gap between "it works on my laptop" and "it works responsibly at scale" is the entire discipline of MLOps.

