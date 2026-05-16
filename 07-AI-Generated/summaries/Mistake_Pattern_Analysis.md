tags: [ai, summary, engineering-patterns]
created: 2026-05-15
source:
  - [[06-Mistakes/Docker_Volume_Persistence_Failure]]
  - [[06-Mistakes/Model_Hallucination_Production]]
  - [[06-Mistakes/Distributed_Transaction_Failure]]
  - [[06-Mistakes/Embedding_Dimension_Mismatch]]
  - [[06-Mistakes/JWT_Not_Invalidated_on_Logout]]
  - [[06-Mistakes/API_Latency_Model_Loading]]
  - [[06-Mistakes/Docker_DNS_Resolution_Failure]]
generated-by: llama3.2
# 📝 Summary: Mistake Pattern Analysis (Cross-Vault)

## Source
All notes from `06-Mistakes/` (7 post-mortems analyzed).

## Pattern Classification

### 🔴 Pattern A: "The Invisible Default" (3 occurrences)
**Description**: A system default or implicit behavior was assumed to be safe, but was actually dangerous.
**Instances**:
- Docker bind mount to `/tmp` → data loss (default wasn't persistent)
- JWT statelessness → no revocation (default wasn't secure)
- Docker default bridge → no DNS resolution (default wasn't connected)

**Meta-Lesson**: Defaults are optimized for getting started, not for production. Every infrastructure default must be consciously evaluated.

### 🟠 Pattern B: "Silent Corruption" (2 occurrences)
**Description**: The system continued operating normally but produced incorrect results without any error signal.
**Instances**:
- Embedding dimension mismatch → garbage retrieval results, no error
- LLM hallucination → confident wrong answers, no error

**Meta-Lesson**: The most dangerous systems are those that fail silently. Correctness monitoring (not just uptime monitoring) is essential.

### 🟡 Pattern C: "The Untested Failure Path" (2 occurrences)
**Description**: The happy path worked perfectly. The failure/compensation path was either not tested or had a bug.
**Instances**:
- Saga compensation retry exhaustion → ghost bookings
- Model loading on every request → periodic latency spikes (no startup verification test)

**Meta-Lesson**: Test the failure path with the same rigor as the success path. Compensation logic IS the product in distributed systems.

## Severity Distribution
```
Critical: ██████████ 2 (29%)
High:     ██████████████ 3 (43%)
Medium:   ██████████ 2 (29%)
```

## Prevention Framework (Born from Patterns)

| Pattern | Prevention | Automation |
|:---|:---|:---|
| Invisible Default | Infrastructure-as-Code review | CI lint for known anti-patterns |
| Silent Corruption | Benchmark datasets with ground truth | Scheduled accuracy tests |
| Untested Failure | Chaos engineering practices | Fault injection in staging |

## 🧠 Vault-Level Insight
> The common thread across all 7 mistakes is **a gap between what I assumed and what the system actually did**. Every mistake was caused by an unverified assumption. The antidote is not more testing — it's more **observability**. If I can see what the system is doing, I can catch the assumption gaps before users do.

> [!NOTE]
> Auto-generated cross-vault analysis. Human-reviewed and validated on 2026-05-15.

