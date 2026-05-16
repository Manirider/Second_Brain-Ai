tags: [system-design, architecture, scalability]
created: 2026-05-15
status: active
difficulty: intermediate
domain: systems-design
related:
  - Distributed_Systems
  - MLOps_Lifecycle
  - FastAPI_Production
# 🗺️ System Design Fundamentals

## 📖 The Design Interview Framework
Good system design answers follow a structured approach: **RADIO** — Requirements, API, Data Model, Infrastructure, Optimization.

## 📋 Phase 1: Requirements Clarification
*Never jump to solutions. Spend 5-10 minutes here.*

**Functional Requirements** (What should it do?):
- Which APIs does the system expose?
- What are the user-facing features?

**Non-Functional Requirements** (How well should it do it?):
- **Scale**: 100 users vs. 100 million users changes everything.
- **Latency**: P50, P95, P99 targets.
- **Consistency**: Is eventual consistency acceptable?
- **Durability**: What is the data loss tolerance (RPO)?

## 📐 Phase 2: Estimation (Back-of-Envelope)
```
Twitter-scale example:
- 300M MAU → 100M DAU
- 100M users × 10 tweets/day = 1B writes/day
- 1B / 86,400s ≈ 11,600 tweets/second
- Storage: 1B × 280 bytes = 280 GB/day
```

## 🏗️ Phase 3: Core Design Patterns

### Load Balancing
```
Clients → [Load Balancer] → [App Server 1]
                          → [App Server 2]
                          → [App Server 3]
```
Algorithms: Round Robin, Least Connections, IP Hash, Weighted.

### Caching Strategy
- **Cache-Aside (Lazy Loading)**: App reads from cache; on miss, reads from DB and populates cache.
- **Write-Through**: Write to cache and DB simultaneously.
- **Write-Behind**: Write to cache; async write to DB.

### Database Sharding
- **Horizontal Sharding**: Split rows across nodes (User IDs 1-1M → Shard A, 1M-2M → Shard B).
- **Vertical Sharding**: Split columns/tables (User table on Node A, Order table on Node B).

## ⚖️ Key Tradeoffs

| Decision | Option A | Option B | When to Choose A |
|:---|:---|:---|:---|
| SQL vs NoSQL | Relational | Document/Column | Strong consistency needed |
| Sync vs Async | Request/Response | Message Queue | Low latency required |
| Monolith vs Microservices | Simple | Complex | Early stage, small team |

## 🎤 Interview Angle (Design a URL Shortener)
1. **API**: `POST /shorten` → returns short code. `GET /{code}` → 301 redirect.
2. **Data Model**: `{id, long_url, short_code, created_at, user_id}`.
3. **Scale**: 100M URLs → use consistent hashing for sharding.
4. **Optimization**: Cache hot URLs in Redis with LRU eviction.

## 🧠 Human Insight
The single most important skill in system design is **knowing what to leave out**. Every feature you add has a cost — in complexity, in maintenance, in failure surface area. The art is subtraction.

## 🔗 Related Notes
- [[Distributed_Systems|Reliability Patterns]]
- [[FastAPI_Production|API Layer Design]]

