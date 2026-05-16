tags: [distributed-systems, architecture, reliability]
created: 2026-05-15
status: active
difficulty: advanced
domain: systems-design
related:
  - System_Design_Fundamentals
  - MLOps_Lifecycle
  - Docker_Networking
# 🌐 Distributed Systems: Reliability Engineering

## 📖 Definition
A distributed system is a network of independent computers that appears as a single coherent system to the user. The core challenge is handling **partial failure** — when some nodes fail while others continue working.

## 🔺 The CAP Theorem (And Why It's Misunderstood)

The theorem states you can only guarantee 2 of 3 properties simultaneously:
- **C**onsistency: Every read gets the most recent write.
- **A**vailability: Every request receives a (non-error) response.
- **P**artition Tolerance: The system continues despite network partitions.

> **The real insight**: Network partitions *always* occur. The actual choice is between CP and AP *during a partition*. Outside of partitions, you get all three.

### Practical Examples
- **CP**: HBase, ZooKeeper (Bank transactions — correctness over availability)
- **AP**: Cassandra, CouchDB (Shopping cart — availability over consistency)
- **CA (impossible at scale)**: Single-node SQL

## 🔄 Consistency Models

| Model | Guarantee | Use Case |
|:---|:---|:---|
| **Linearizability** | Real-time ordering | Distributed locks |
| **Eventual Consistency** | Converges eventually | DNS, S3 |
| **Read-Your-Writes** | You see your own updates | User profiles |
| **Causal Consistency** | Causally related ops ordered | Collaboration tools |

## 🛡️ Reliability Patterns

### Circuit Breaker
```
Request → [Circuit Breaker] → Service
                 ↓
      CLOSED (normal) | OPEN (fail fast) | HALF-OPEN (probing)
```

### Bulkhead Pattern
Isolate failures to prevent cascade:
```python
user_service_pool = ThreadPoolExecutor(max_workers=10)
payment_service_pool = ThreadPoolExecutor(max_workers=5)

```

### Saga Pattern (Distributed Transactions)
```
Order Service → Reserve Inventory → Charge Payment → Send Confirmation
      ↑__Compensate (Refund)___↑___Restore Inventory__↑
```

## ⚠️ Common Mistakes
- **Treating the network as reliable**: Always assume messages can be lost, duplicated, or reordered.
- **Missing idempotency**: Non-idempotent API calls cause double-charges in retry scenarios.
- **Ignoring clock skew**: `System.currentTimeMillis()` is not monotonic across distributed nodes.

## 🎤 Interview Angle
*"How would you design a distributed rate limiter?"*
**Answer:** Use a Redis cluster with a sliding window log algorithm. Each node increments a key with TTL. For cross-region consistency, use a gossip protocol to sync counts with acceptable eventual consistency (a few extra requests is acceptable; blocking a user entirely is not).

## 🧠 Human Insight
The first time I debugged a split-brain scenario in a staging cluster, I spent 4 hours before realizing two ZooKeeper nodes had inconsistent views due to a misconfigured firewall rule. Distributed debugging is more about **reasoning about what you cannot see** than what you can.

## 🔗 Related Notes
- [[System_Design_Fundamentals|System Design Core Patterns]]
- [[MLOps_Lifecycle|Reliability in ML Production]]
- [[06-Mistakes/Distributed_Transaction_Failure|Post-Mortem: Saga Failure]]

