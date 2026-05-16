tags: [hub]
created: 2026-05-15
status: active
# ⚠️ Mistake Tracker

> [!CAUTION]
> Reviewing mistakes regularly is the highest-ROI activity in this vault. Each mistake note represents real engineering experience.

## 🔴 Critical Severity
```dataview
TABLE severity as "Severity", created as "Date", status as "Status"
FROM "06-Mistakes"
WHERE severity = "critical"
SORT created DESC

```

## 🟠 High Severity
```dataview
TABLE severity as "Severity", created as "Date", status as "Status"
FROM "06-Mistakes"
WHERE severity = "high"
SORT created DESC

```

## 📊 Mistake Patterns (Manual Analysis)

| Root Cause Pattern | Count | Example |
|:---|:---|:---|
| Missing validation step | 3 | Volume bug, Embedding bug, JWT bug |
| Untested failure path | 1 | Saga rollback bug |
| Missing grounding constraint | 1 | Hallucination bug |

## 🛡️ Pre-Production Checklist (Born from Mistakes)
- [ ] All storage volumes use named volumes (not bind mounts to `/tmp`)
- [ ] Embedding model name + dimension stored as index metadata
- [ ] All JWTs have short expiry + denylist for revocation
- [ ] All LLM endpoints have grounding constraint in system prompt
- [ ] All Saga compensation paths have integration test coverage
- [ ] All compensation retry policies have sufficient attempt count

## 🔗 All Mistake Notes
- [[Docker_Volume_Persistence_Failure|Docker Volume (Medium)]]
- [[Model_Hallucination_Production|LLM Hallucination (Critical)]]
- [[Distributed_Transaction_Failure|Saga Failure (Critical)]]
- [[Embedding_Dimension_Mismatch|Embedding Mismatch (Medium)]]
- [[JWT_Not_Invalidated_on_Logout|JWT Security (High)]]

