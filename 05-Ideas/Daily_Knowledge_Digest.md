tags: [idea, productivity, automation]
created: 2026-05-15
status: raw
priority: medium
# 💡 Idea: Daily Knowledge Digest

## Concept
Every morning, an automated script scans the vault and generates a personalized "Knowledge Digest" that:
1. **Surfaces notes not reviewed in > 30 days** (memory decay prevention).
2. **Highlights connections between recent notes** (serendipity engine).
3. **Suggests notes to link** based on semantic similarity but no existing links (bridge detection).

## Why This Matters
The biggest failure mode of a Second Brain is **write-only usage** — you create notes but never revisit them. A daily digest turns the vault from an archive into a **living memory system**.

## Implementation Approach
```python
stale_notes = vault.query("modified < 30 days ago AND status != archived")
recent_notes = vault.query("created in last 7 days")

for recent in recent_notes:
    similar = vector_search(recent.embedding, top_k=3, exclude=recent.links)
    if similar and similar[0].score > 0.8:
        digest.add_suggestion(f"Consider linking {recent.name} → {similar[0].name}")

digest.add_section("Stale Notes to Revisit", stale_notes[:5])
digest.write(f"07-AI-Generated/reports/Daily_Digest_{today}.md")

```

## Technical Challenges
- **Performance**: Embedding comparison for the entire vault could be slow (> 1000 notes). Solution: Pre-compute embedding matrix and use FAISS for batch similarity.
- **Noise**: Too many suggestions become spam. Need a quality threshold and a "dismiss" mechanism.

## 🔗 Related Notes
- [[Autonomous_Research_Agent|Research Agent Idea]]
- [[Self_Correcting_Knowledge_Graph|Contradiction Detection Idea]]
- [[01-Learning/Vector_Databases|Infrastructure for Similarity Search]]

