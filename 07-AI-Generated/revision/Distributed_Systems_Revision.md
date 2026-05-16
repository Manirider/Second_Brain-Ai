tags: [ai, revision, distributed-systems]
created: 2026-05-15
source: [[01-Learning/Distributed_Systems]]
generated-by: llama3.2
review-date: 2026-06-15
# 🔄 Revision: Distributed Systems — Spaced Repetition Pack

## Source: [[01-Learning/Distributed_Systems]]

### 🧠 Flashcard 1
**Q**: What does the CAP theorem ACTUALLY say?

**A**: During a **network partition** (P — which always happens), you must choose between Consistency (C — all nodes see the same data) and Availability (A — every request gets a response). Outside of partitions, you can have all three. The real choice is CP vs AP.

### 🧠 Flashcard 2
**Q**: What is the Circuit Breaker pattern?

**A**: A proxy that monitors downstream failures. **CLOSED** (normal): requests pass through. **OPEN** (after threshold failures): requests fail fast without calling downstream. **HALF-OPEN** (after timeout): sends a probe request to test recovery. Prevents cascade failures.

### 🧠 Flashcard 3
**Q**: What is the Saga pattern and when is it used?

**A**: A Saga decomposes a distributed transaction into a sequence of local transactions, each with a compensating action. Used when you need ACID-like behavior across microservices but can't use 2PC (two-phase commit). Example: Book → Pay → Confirm, with Refund as compensation for Pay failure.

### 🧠 Flashcard 4
**Q**: What is the difference between Eventual Consistency and Linearizability?

**A**: **Linearizability**: Reads always return the most recent write. Strongest guarantee. Used for distributed locks. **Eventual Consistency**: Reads may return stale data, but all replicas converge to the same state *eventually*. Weaker but far more performant and available.

### 🧠 Flashcard 5
**Q**: Why is idempotency critical in distributed systems?

**A**: Network failures cause retries. Without idempotency, a retried `POST /charge` could charge the customer twice. Idempotent operations produce the same result regardless of how many times they're called. Implement via idempotency keys or natural idempotency (PUT, DELETE).

### 📊 Revision Stats
- Last Reviewed: 2026-05-15
- Next Review: 2026-06-15
- Confidence: ⭐⭐⭐⭐ (Strong on theory, need more Saga debugging practice)

