tags: [rfc, architecture, scaling]
created: 2026-05-15
status: Approved
domain: infrastructure
# RFC-042: Migration from REST to GraphQL + Federation for BFF Layer

**Author:** Antigravity (Staff Engineer)
**Date:** 2026-05-15
**Status:** Approved

## 1. Executive Summary
The current REST API architecture for the [[03-Projects/Flight_Booking_System|Flight Booking System]] forces mobile clients to make 7-9 sequential requests to render the checkout page, resulting in unacceptable load times on 3G networks (P90 > 4.2s). This RFC proposes migrating the Backend-For-Frontend (BFF) layer to a Federated GraphQL architecture, allowing clients to fetch all required data in a single round-trip, projected to reduce P90 load times by 60%.

## 2. Problem Statement
**Pain Points:**
1. **Over-fetching / Under-fetching**: REST endpoints return fixed payloads. The mobile app downloads 45KB of user metadata when it only needs `first_name` and `loyalty_tier`.
2. **Network Waterfall**: To render the booking screen, the client must:
   - `GET /users/me`
   - `GET /flights/1234`
   - `GET /flights/1234/seats`
   - `GET /pricing/user_tier`
3. **Team Velocity**: Frontend engineers are blocked waiting for backend teams to create custom aggregation endpoints.

## 3. Proposed Solution
Implement **Apollo Federation** as the API Gateway. 
- Individual microservices (Users, Flights, Pricing) will expose GraphQL subgraphs.
- The Apollo Gateway will compose these into a single "Supergraph".
- Clients send a single query to the Gateway, which handles the fan-out to the subgraphs.

```mermaid
graph TD
    Client[Mobile/Web Client] -->|Single GraphQL Query| Gateway[Apollo Federation Gateway]
    Gateway -->|Subgraph Query| Users[User Service]
    Gateway -->|Subgraph Query| Flights[Flight Service]
    Gateway -->|Subgraph Query| Pricing[Pricing Service]

```

## 4. Alternative Approaches Considered
1. **Custom REST Aggregator Service**: Build a specific Node.js service just to aggregate these 4 REST calls. 
   - *Rejected*: Solves the immediate problem but scales poorly. We'd end up building a custom endpoint for every UI view.
2. **gRPC Web**: 
   - *Rejected*: Excellent for backend-to-backend, but the tooling for web/mobile clients is still immature compared to Apollo Client, and it doesn't solve over-fetching as elegantly as GraphQL.

## 5. Security & Privacy Impact
- **Denial of Service**: GraphQL allows deeply nested queries (e.g., `user -> flights -> passengers -> user`). 
  - *Mitigation*: We will implement Query Depth Limiting (max depth 5) and Query Complexity Analysis at the Gateway level.
- **Authorization**: Authz checks must happen at the **Subgraph level**, not the Gateway level, to ensure zero-trust between microservices.

## 6. Rollout Plan
1. **Phase 1 (Month 1)**: Deploy Gateway. Implement User Subgraph. Wrap remaining REST endpoints in a temporary legacy schema.
2. **Phase 2 (Month 2)**: Migrate Mobile Checkout flow to use the new GraphQL query (Shadow mode, verifying responses against REST).
3. **Phase 3 (Month 3)**: Full cutover.

## 7. Open Questions
- Do we use Apollo Router (Rust) or Apollo Server (Node.js) for the Gateway? *Resolution: Proceeding with Apollo Router for lower latency/memory footprint.*

