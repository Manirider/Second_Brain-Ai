tags: [backend, api, architecture]
created: 2026-05-15
status: active
difficulty: intermediate
domain: backend-engineering
related:
  - FastAPI_Production
  - System_Design_Fundamentals
  - Distributed_Systems
# 🌐 REST API Design: The Contract Layer

## 📖 Definition
REST (Representational State Transfer) is an architectural style for network-based software. A well-designed REST API acts as a **stable contract** between the producer and consumer, independent of either's internal implementation.

## 🏛️ The Richardson Maturity Model

| Level | Description | Example |
|:---|:---|:---|
| **Level 0** | HTTP as tunnel (RPC over POST) | `POST /api` with action in body |
| **Level 1** | Resources introduced | `POST /users`, `POST /orders` |
| **Level 2** | HTTP verbs used correctly | `GET /users/42`, `DELETE /orders/7` |
| **Level 3** | HATEOAS (Hypermedia) | Response includes navigable links |

> Most "REST" APIs in the wild are Level 2. True Level 3 (HATEOAS) is rare outside enterprise systems. Don't over-engineer to Level 3 unless your API is publicly consumed by thousands of teams.

## 📐 URL Design Principles

```
# Resources are NOUNS, not VERBS
✅ GET  /api/v1/users/42/orders
❌ GET  /api/v1/getUserOrders?userId=42

# Plural nouns for collections
✅ /users     → Collection
✅ /users/42  → Specific resource

# Nested resources for clear ownership
✅ /users/42/orders/7    → Order 7 belonging to User 42

# Query params for filtering, sorting, pagination
✅ GET /users?status=active&sort=created_at&page=2&limit=25
```

## 🔄 HTTP Methods & Idempotency

| Method | Idempotent? | Safe? | Use Case |
|:---|:---|:---|:---|
| `GET` | ✅ | ✅ | Read resource |
| `POST` | ❌ | ❌ | Create resource |
| `PUT` | ✅ | ❌ | Full replace |
| `PATCH` | ❌ | ❌ | Partial update |
| `DELETE` | ✅ | ❌ | Remove resource |

> [!IMPORTANT]
> **Idempotency in PUT/DELETE** means calling it 10 times has the same effect as calling it once. This is critical for retry safety in distributed systems. Always ensure DELETE returns 200/204 even if the resource is already gone.

## 📊 Response Design

### Consistent Envelope Pattern
```json
{
  "status": "success",
  "data": {
    "id": 42,
    "name": "Manav",
    "email": "manav@example.com"
  },
  "meta": {
    "request_id": "req_abc123",
    "timestamp": "2026-05-15T09:00:00Z"
  }
}

```

### Error Response Pattern
```json
{
  "status": "error",
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Email is required.",
    "details": [
      { "field": "email", "issue": "missing" }
    ]
  },
  "meta": {
    "request_id": "req_abc124"
  }
}

```

## 🔐 Authentication & Rate Limiting

### Token Authentication Flow
```
Client → POST /auth/login {credentials}
Server → 200 { access_token, refresh_token }
Client → GET /users/me  [Authorization: Bearer <token>]
```

### Rate Limiting Headers (RFC 6585)
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 67
X-RateLimit-Reset: 1620000000
Retry-After: 30
```

## 📖 API Versioning Strategies

| Strategy | Example | Pros | Cons |
|:---|:---|:---|:---|
| **URL Path** | `/api/v1/users` | Explicit, easy routing | URL pollution |
| **Query Param** | `/api/users?version=1` | Clean URLs | Easy to forget |
| **Header** | `Accept: application/vnd.api+json;version=1` | RESTful | Hidden, harder to test |

**My Preference**: URL path versioning. It's explicit, cacheable, and the easiest to debug in access logs. The theoretical purity of header versioning isn't worth the operational overhead.

## ⚠️ Common Mistakes
- **Using 200 for everything**: Returning `200 OK` with an error body is an anti-pattern. Use proper HTTP status codes.
- **Chatty APIs**: Making the client call 5 endpoints to render one page. Use aggregation endpoints or GraphQL for complex reads.
- **No pagination**: Returning 50,000 records in one response will crash clients and overwhelm memory.
- **Exposing internal IDs**: Returning database auto-increment IDs leaks information about your data volume and creation patterns. Use UUIDs externally.

## 🎤 Interview Angle
*"How would you design an API for a social media feed?"*
**Answer:** `GET /api/v1/feed?cursor=abc123&limit=20` — Use cursor-based pagination (not offset-based) because items are inserted in real-time. Include `next_cursor` in the response meta. Cache with `ETag` headers for unchanged feeds.

## 🧠 Human Insight
The best API documentation I've ever used was Stripe's. Their secret? **Every endpoint has a working curl example.** When I started designing APIs, I wrote the curl commands first, then implemented the routes. It forces you to think from the consumer's perspective.

## 🔗 Related Notes
- [[FastAPI_Production|FastAPI Implementation]]
- [[System_Design_Fundamentals|Load Balancing & Caching]]
- [[06-Mistakes/JWT_Not_Invalidated_on_Logout|JWT Auth Mistake]]

