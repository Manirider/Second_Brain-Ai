tags: [project, streaming, kafka, machine-learning]
created: 2026-05-15
status: complete
priority: high
domain: data-engineering
related:
  - System_Design_Fundamentals
  - Distributed_Systems
# Project: Real-Time Fraud Detection Pipeline

## What is it?
An event-driven architecture designed to ingest financial transactions, extract features, and run machine learning inference within sub-50ms latency to block fraudulent credit card swipes in real-time.

## Why it matters in production
Fraud detection cannot be a batch process. If the ML model takes 2 seconds to infer, the physical point-of-sale terminal times out. It requires extreme low-latency engineering.

## The Concept
It's like a bouncer at a club checking IDs. The bouncer (ML model) must instantly verify the ID against a mental database (feature store) while the person is at the door, without slowing down the line.

## Under the Hood
The architecture:
1. **Ingestion**: Transaction payload hits an API Gateway and is pushed to an Apache Kafka topic `tx-incoming`.
2. **Stream Processing**: Apache Flink consumes the stream, querying a Redis-based Feature Store to get historical user behavior (e.g., "count of transactions in last 10 mins").
3. **Inference**: Flink calls a deployed XGBoost model (via gRPC for speed, not REST) with the aggregated feature vector.
4. **Decision**: Result is published to `tx-decisions` Kafka topic. If score > 0.85, the API Gateway actively blocks the transaction.

## Implementation Example
```python
import grpc
import fraud_model_pb2
import fraud_model_pb2_grpc

def get_fraud_score(feature_vector):
    with grpc.insecure_channel('localhost:50051') as channel:
        stub = fraud_model_pb2_grpc.FraudPredictorStub(channel)
        request = fraud_model_pb2.PredictionRequest(features=feature_vector)
        response = stub.Predict(request)
        return response.fraud_probability

```

## Where things go wrong
- **Using REST for inference**: HTTP overhead adds 10-20ms. Use gRPC.
- **Database queries in the critical path**: Querying PostgreSQL for historical features per transaction will destroy latency. Use a low-latency in-memory feature store like Redis.

## How to discuss this in interviews
If asked to design this in an interview, immediately identify the constraint: Latency. Spend 80% of the time discussing the Feature Store and how to keep it updated via Change Data Capture (CDC) without blocking the read path.

## Related Concepts
- [[01-Learning/Distributed_Systems]]
- [[03-Projects/MLOps_Pipeline]]

## My Experience
I initially tried to do this with a standard FastAPI + PostgreSQL setup and the latency was atrocious (400ms). Refactoring to Kafka + Redis + gRPC taught me the true meaning of "event-driven architecture."

## What I'm exploring next
Explore Apache Flink state management and how it handles late-arriving events in the stream.

## TL;DR
A low-latency, event-driven machine learning architecture utilizing Apache Kafka, Flink, Redis, and gRPC to process and score financial transactions for fraud in under 50 milliseconds.

