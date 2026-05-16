tags: [ai, summary]
created: 2026-05-15
source: [[01-Learning/RAG_Architecture]]
# 🤖 AI Insight: Context Injection Strategies

## Summary
Context injection is the "A" in RAG. The quality of the prompt context directly determines the accuracy of the LLM output.

## Key Observations
- Providing a "Negative Constraint" (e.g., "If you don't know, say I don't know") significantly reduces hallucinations.
- The order of chunks matters (Lost in the Middle phenomenon).

## Action Items
- [ ] Research "LongContextReorder" algorithms.

