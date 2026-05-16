tags: [project, flight-booking, distributed-systems]
created: 2026-05-15
status: active
priority: medium
domain: backend-engineering
related:
  - System_Design_Fundamentals
  - Distributed_Systems
  - FastAPI_Production
# ✈️ Project: Flight Booking System

## 📋 Problem Statement
Design and build a high-availability flight booking platform that handles concurrent seat reservations without double-booking, processes payments atomically, and scales to peak demand (holiday periods, flash sales).

## 🏗️ Architecture

```
[Client] → [CDN + WAF]
    ↓
[API Gateway (Kong + Rate Limiter)]
    ↓
[BFF: Backend-for-Frontend (GraphQL Aggregator)]
    ├── [Flight Search Service] ← [Elasticsearch Cluster]
    ├── [Booking Service] ← [PostgreSQL + Redis Lock]
    ├── [Payment Service] ← [Stripe API + Saga Orchestrator]
    ├── [Notification Service] ← [RabbitMQ + SendGrid]
    └── [Auth Service] ← [OAuth 2.0 + JWT]
    ↓
[Kafka: Event Bus for saga choreography]
```

## 🛠️ Tech Stack
| Service | Technology |
|:---|:---|
| **Search** | Elasticsearch (fuzzy match + geo-filtering) |
| **Booking** | PostgreSQL + Redis (distributed lock) |
| **Payment** | Stripe with idempotency keys |
| **Cache** | Redis Cluster (seat availability) |
| **Events** | Apache Kafka |
| **API** | FastAPI + GraphQL (Strawberry) |

## 📐 Key Design Decisions

### The Double-Booking Problem
The critical challenge: two users book the last seat simultaneously.

**Solution**: Optimistic Locking with PostgreSQL:
```sql
UPDATE seats
SET status = 'BOOKED', version = version + 1
WHERE id = $seat_id AND status = 'AVAILABLE' AND version = $expected_version;

-- If 0 rows affected → version mismatch → someone else booked it → reject

```

### Distributed Saga for Payment Flow
```
Book(PENDING) → Reserve(Inventory) → Charge(Payment) → Confirm(Booking)
      ↑____________Compensate____________↑___________↑
```
If payment fails, a compensation transaction is triggered to release the seat reservation.

### Seat Cache Strategy
Seat availability is cached in Redis (TTL: 10 seconds) to absorb the read traffic from the search page. Writes always go to PostgreSQL first, then invalidate the cache (Cache-Aside pattern).

## 📈 Scale Targets
- **Search QPS**: 10,000 requests/second (Elasticsearch horizontal scaling)
- **Booking TPS**: 500 transactions/second
- **Availability**: 99.95% SLA (4.38 hours downtime/year)

## 🔒 Security Considerations
- **Idempotency Keys** on all payment requests (prevents double-charges on retry).
- **PCI DSS Compliance**: Card data is never stored; tokenized by Stripe.
- **DDoS Protection**: Cloudflare WAF + rate limiting per IP.

## 🛑 Major Bottlenecks & Resolutions
- **Elasticsearch Fan-Out**: Multi-city search queries were hitting 47 shards. Fixed with routing keys based on origin airport.
- **Kafka Consumer Lag**: During peak demand, notification consumers fell behind. Fixed by adding consumer partitions (scaled horizontally).

## 💡 Lessons Learned
- Idempotency is not optional in financial systems. I discovered this after a network timeout caused a user to be charged twice. The fix was a 10-line idempotency key check — the debugging was 6 hours.
- Read and write paths should be separated early. The read-heavy seat search and the write-heavy booking flow have completely different optimization strategies.

## 🔗 Related Notes
- [[Distributed_Systems|Saga Pattern & CAP Theorem]]
- [[System_Design_Fundamentals|Core Architecture Patterns]]
- [[06-Mistakes/Distributed_Transaction_Failure|Post-Mortem: Saga Failure]]

