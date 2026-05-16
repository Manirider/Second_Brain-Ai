tags: [career, interview, system-design]
created: 2026-05-15
status: active
difficulty: advanced
domain: career
related:
  - System_Design_Fundamentals
  - Distributed_Systems
# System Design Interview Framework

## What is it?
A structured, reproducible framework for answering open-ended system design interview questions at the Senior/Staff level, typically dividing the 45-minute interview into constraints, API design, high-level architecture, deep dives, and tradeoffs.

## Why it matters in production
Without a framework, candidates ramble, miss hidden constraints, or dive into database schemas before defining the read/write volume. A framework ensures you drive the conversation and demonstrate architectural maturity.

## The Concept
Designing a system is like architecting a city. You don't start by picking the color of the traffic lights (database schemas); you start by estimating the population (load), defining the major highways (APIs/data flow), and then zooming in on specific intersections (bottlenecks).

## Under the Hood
The RADIO framework (Requirements, Architecture, Data, Interfaces, Optimization):
1. **Requirements (5 mins)**: Functional (what it does) and Non-Functional (availability, latency, scale). Calculate back-of-the-envelope estimations (QPS, storage).
2. **Interfaces (5 mins)**: Define REST/gRPC APIs. What is the contract?
3. **Data Model (5 mins)**: Relational vs NoSQL? What does the schema look like?
4. **High-Level Architecture (10 mins)**: Draw the boxes. Load balancers, API gateways, microservices, caches, DBs.
5. **Deep Dive / Optimization (20 mins)**: Identify bottlenecks. Where does it break? Add partitioning, replication, circuit breakers, and rate limiters.

## Implementation Example
```python
users = 10_000_000
daily_active = users * 0.5
reads_per_sec = (daily_active * 20) / 86400
writes_per_sec = (daily_active * 2) / 86400


```

## Where things go wrong
- **Jumping to architecture too fast**: Not asking about read/write ratios.
- **Dropping buzzwords**: Saying "I'll use Kafka" without explaining *why* async messaging is needed.
- **Ignoring failures**: Not discussing what happens when a node dies.

## How to discuss this in interviews
As a Staff candidate, the interviewer is looking for you to lead. You should be the one pointing out the flaws in your own design before they do. "This cache will suffer from the thundering herd problem if a celebrity tweets, so we need cache jitter."

## Related Concepts
- [[01-Learning/Distributed_Systems]]
- [[01-Learning/System_Design_Fundamentals]]

## My Experience
I used to fail these interviews because I tried to design the "perfect" system. I learned that interviewers prefer a flawed system where the candidate explicitly understands and articulates the tradeoffs.

## What I'm exploring next
Deepen knowledge on consensus algorithms (Raft/Paxos) to handle interviewer questions about distributed lock managers.

## TL;DR
A structured methodology for system design interviews that shifts the candidate from a reactive answering mode to a proactive architectural leadership mode, focusing heavily on requirements gathering, component interaction, and tradeoff analysis.

