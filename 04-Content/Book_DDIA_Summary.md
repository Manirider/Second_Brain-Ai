tags: [book, system-design, distributed-systems]
created: 2026-05-15
status: active
domain: systems-design
related:
  - Distributed_Systems
  - System_Design_Fundamentals
# 📖 Book Summary: Designing Data-Intensive Applications (DDIA)

## 📑 Metadata
- **Author**: Martin Kleppmann
- **Focus**: The definitive guide to distributed systems and database architecture.
- **Rating**: ⭐⭐⭐⭐⭐

## 💡 Core Insights

### Part 1: Foundations of Data Systems
- **Reliability, Scalability, and Maintainability**: The three pillars of any modern application. 
  - *Reliability*: Continuing to work correctly, even when things go wrong (fault tolerance).
  - *Scalability*: Coping with increased load. Describe load with *load parameters* (requests/sec, db read/write ratio).
  - *Maintainability*: Operability, simplicity, and evolvability.
- **Data Models**: Relational vs. Document vs. Graph. Use Document databases when data has a natural tree structure. Use Graph for highly interconnected data.

### Part 2: Distributed Data
- **Replication**:
  - *Single-Leader*: All writes go to leader, reads to followers. Risk of replication lag.
  - *Multi-Leader*: Good for multi-datacenter operations, but conflict resolution is incredibly hard.
  - *Leaderless*: Dynamo-style (Cassandra, Riak). Uses Quorum reads/writes ($W + R > N$).
- **Partitioning**: 
  - Splitting data to scale out. Hash-based partitioning prevents hot spots but makes range queries inefficient.

### Part 3: Derived Data
- **Batch Processing**: MapReduce as a foundation. Treating data processing as a pipeline.
- **Stream Processing**: Event sourcing, Kafka, and continuous state updates.

> [!CAUTION]
> Reading DDIA without building systems is like reading about swimming. Apply these concepts to the [[Flight_Booking_System]] architecture.

