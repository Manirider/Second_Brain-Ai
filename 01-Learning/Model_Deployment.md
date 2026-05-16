tags: [ai, mlops, deployment]
created: 2026-05-15
status: active
difficulty: advanced
domain: mlops
related:
  - MLOps_Lifecycle
  - FastAPI_Production
  - Docker_Networking
# 🚢 Model Deployment: From Weights to Production

## 📖 Definition
Model deployment is the process of taking a trained ML model and making it available for real-time or batch predictions in a production environment. It is the **critical bridge** between data science and software engineering.

## 🗺️ Deployment Patterns

### 1. Real-Time Serving (Online Inference)
```
Client Request → [API Gateway] → [Model Server] → Prediction Response
                                        ↑
                                  [Model Registry]
```
- **Latency Target**: < 100ms (P99)
- **Use Case**: Chatbots, recommendation systems, fraud detection.
- **Tools**: FastAPI + Uvicorn, Triton Inference Server, TorchServe.

### 2. Batch Inference
```
[Scheduler (Airflow)] → [Read from Data Lake] → [Model] → [Write Predictions to DB]
```
- **Latency**: Hours (scheduled nightly/weekly).
- **Use Case**: Credit scoring, email campaign targeting, churn prediction.
- **Tools**: Apache Spark MLlib, SageMaker Batch Transform.

### 3. Streaming Inference
```
[Kafka Topic] → [Flink Consumer + Embedded Model] → [Output Kafka Topic]
```
- **Latency**: Seconds (near real-time).
- **Use Case**: IoT anomaly detection, live content moderation.
- **Tools**: Apache Flink, KServe with Kafka.

## 🏗️ Containerized Deployment Architecture (This Vault's Approach)

```dockerfile
# Multi-stage build for production
FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.11-slim AS runtime
COPY --from=builder /install /usr/local
COPY app/ /app/
WORKDIR /app
EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
  CMD curl -f http://localhost:8000/health || exit 1
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]

```

> [!IMPORTANT]
> **Multi-stage builds** cut image size by 60-80%. The builder stage has gcc/build tools; the runtime stage only has the wheel artifacts. For ML images, this can save gigabytes.

## ⚡ Optimization Techniques

### Quantization
Reduce model precision from FP32 → INT8:
```python
import torch
model_int8 = torch.quantization.quantize_dynamic(
    model, {torch.nn.Linear}, dtype=torch.qint8
)

```

### ONNX Runtime
Export and serve via ONNX for cross-platform optimization:
```python
import onnxruntime as ort
session = ort.InferenceSession("model.onnx", providers=["CUDAExecutionProvider"])
output = session.run(None, {"input_ids": input_array})

```

### KV Cache for Autoregressive Models
LLMs use **KV cache** to avoid recomputing attention for previous tokens:
```
Without cache: Generate token N requires O(N²) attention computation
With cache:    Generate token N requires O(N) (reuse prior K,V)
```
This is why Ollama uses GPU VRAM proportional to context length.

## 📊 Deployment Strategies

| Strategy | Rollback Speed | Risk | Use Case |
|:---|:---|:---|:---|
| **Blue/Green** | Instant (DNS swap) | Low (full duplicate env) | Critical services |
| **Canary** | Fast (traffic shift) | Medium (partial exposure) | Gradual confidence |
| **Shadow** | N/A (no user impact) | Lowest | Validation before release |
| **A/B Testing** | Medium | Medium | Measuring business impact |

### Canary Deployment Example
```yaml
apiVersion: networking.istio.io/v1alpha3
kind: VirtualService
spec:
  http:
    - route:
        - destination:
            host: model-v1
          weight: 95
        - destination:
            host: model-v2
          weight: 5

```

## 🔍 Production Monitoring Essentials

| Metric | Tool | Alert Threshold |
|:---|:---|:---|
| **Latency** (P50/P95/P99) | Prometheus + Grafana | P99 > 500ms |
| **Error Rate** | CloudWatch / Datadog | > 1% in 5-min window |
| **GPU Utilization** | NVIDIA DCGM | < 30% (over-provisioned) or > 90% |
| **Data Drift** | Evidently AI | PSI > 0.2 |
| **Throughput** | Custom counter | < expected QPS |

## ⚠️ Common Mistakes
- **Loading model on every request**: The classic cold-start disaster. Always load at startup (see [[FastAPI_Production|Lifespan Pattern]]).
- **No model versioning**: Deploying "model.pkl" without versioning means you can't roll back. Use `model-v1.2.3.onnx` naming or a model registry.
- **Ignoring hardware**: A 7B-parameter model requires ~14GB RAM (FP16). Deploying on a 8GB machine causes silent OOM kills.
- **No graceful shutdown**: Terminating mid-inference corrupts responses. Implement SIGTERM handlers to drain in-flight requests.

## 🧠 Human Insight
The most important thing I learned about model deployment: **the model is the easy part**. Getting the data pipeline, the monitoring, the rollback strategy, the scaling policy, and the security right — that's the actual engineering. The model is just a binary artifact sitting in a container.

I once spent 3 days getting a model into production and 3 weeks getting the production infrastructure around it to be reliable. The ratio should have been a signal.

## 🚀 Future Learning
- [ ] Deep dive into vLLM for high-throughput LLM serving.
- [ ] Study Speculative Decoding for inference speedup.
- [ ] Implement continuous fine-tuning pipeline with human feedback.

## 🔗 Related Notes
- [[MLOps_Lifecycle|Full MLOps Pipeline Context]]
- [[Docker_Networking|Container Infrastructure]]
- [[FastAPI_Production|Serving Framework]]
- [[06-Mistakes/Model_Hallucination_Production|When Deployment Goes Wrong]]

