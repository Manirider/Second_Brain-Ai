tags: [project, caching, golang, distributed-systems]
created: 2026-05-15
status: active
priority: high
domain: systems-design
related:
  - Distributed_Systems
  - Binary_Search
# Project: Distributed Cache Engine in Go

## What is it?
A custom-built, in-memory distributed caching system written in Go (similar to Memcached), implementing consistent hashing for node routing and an LRU (Least Recently Used) eviction policy.

## Why it matters in production
Building a cache from scratch forces a deep understanding of memory management, network protocols, concurrency, and distributed routing—concepts essential for Staff-level backend engineering.

## The Concept
It's like a library with multiple branches. If a book (data) isn't at the main desk, the librarian uses a specialized directory (consistent hashing) to immediately know which branch holds it, preventing them from having to call every single branch.

## Under the Hood
The engine consists of:
1. **LRU Cache (Local Node)**: A doubly linked list coupled with a hash map. O(1) reads and O(1) evictions.
2. **Consistent Hashing**: A hash ring maps keys to virtual nodes. When a node is added/removed, only `1/N` keys are remapped, avoiding massive cache invalidation.
3. **gRPC Communication**: Nodes communicate peer-to-peer using Protocol Buffers to fetch keys that belong to other nodes.
4. **Concurrency**: `sync.RWMutex` protects the cache map from data races during simultaneous API requests.

## Implementation Example
```go
type Cache struct {
    capacity int
    ll       *list.List
    cache    map[string]*list.Element
    mu       sync.RWMutex
}

func (c *Cache) Get(key string) (value string, ok bool) {
    c.mu.Lock()
    defer c.mu.Unlock()
    
    if ele, hit := c.cache[key]; hit {
        c.ll.MoveToFront(ele)
        return ele.Value.(*entry).value, true
    }
    return "", false
}

```

## Where things go wrong
- **Global Mutex Contention**: Locking the entire cache on every read/write destroys performance. Use a read-write mutex (`sync.RWMutex`) or shard the cache map into smaller segments with independent locks.
- **Thundering Herd**: If a popular key expires, 10,000 requests hit the database simultaneously. Fix by implementing singleflight (only one goroutine fetches from DB, others wait for the result).

## How to discuss this in interviews
Implementing LRU cache is a classic FAANG coding round question. Building it as a distributed system elevates it to a System Design round topic. Understanding consistent hashing is mandatory.

## Related Concepts
- [[01-Learning/Distributed_Systems]]
- [[01-Learning/System_Design_Fundamentals]]

## My Experience
Concurrency bugs in Go are brutal. I initially used a standard `sync.Mutex` and the cache maxed out at 2,000 QPS. Switching to `sync.RWMutex` and sharding pushed it to 45,000 QPS. Profiling (`pprof`) is magic.

## What I'm exploring next
Implement Raft consensus algorithm so the cache cluster can elect a leader for dynamic cluster membership changes.

## TL;DR
A high-performance distributed caching system written in Go, utilizing consistent hashing for horizontal scalability, an LRU eviction policy, and gRPC for inter-node communication, designed to demonstrate mastery of concurrency and distributed architectures.

