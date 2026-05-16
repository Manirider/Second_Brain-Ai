tags: [mlops, devops, production-ai]
created: 2026-05-15
status: active
difficulty: advanced
domain: mlops
related:
  - Docker_Networking
  - RAG_Architecture
  - System_Design_Fundamentals
# ♾️ MLOps Lifecycle: From Experiment to Production

## 📖 Definition
MLOps is the practice of **applying DevOps principles to Machine Learning workflows**. The goal is to automate and monitor all aspects of ML production systems.

## 🔄 The Eight Stages of MLOps

```
[Data Ingestion] → [Feature Engineering] → [Model Training] →
[Evaluation] → [Registry] → [Deployment] → [Monitoring] → [Retraining]
       ↑_________________________________________________________|
```

### Stage 1: Data Ingestion
- **Tools**: Apache Kafka, Airflow, DVC.
- **Key Pattern**: Treat datasets like code — version them with DVC (`dvc add data/`).

### Stage 2: Feature Engineering
- **Tools**: Feast (Feature Store), Pandas, Spark.
- **Key Insight**: A Feature Store prevents **Training-Serving Skew** — one of the most insidious bugs in production ML.

### Stage 3: Model Training
- **Tools**: PyTorch, Hugging Face Transformers, Ray Train.
- **Distributed Training**: DDP (Distributed Data Parallel) for multi-GPU runs.

### Stage 4: Evaluation
- **Beyond Accuracy**: Track Precision, Recall, F1, AUC, Calibration.
- **Behavioral Testing**: Use Checklist/Metamorphic testing for edge cases.

### Stage 5: Model Registry
- **Tools**: MLflow, Weights & Biases.
- **Critical**: Every registered model must have a hash-locked dependency manifest.

### Stage 6: Deployment
- **Patterns**: Blue/Green, Canary (serve 5% traffic to new model), Shadow Mode.
- **This Vault's Approach**: Docker + Ollama for local deployment.

### Stage 7: Monitoring
- **Data Drift**: Is the input distribution shifting from training distribution?
- **Concept Drift**: Is the relationship between features and labels changing?
- **Tools**: Evidently AI, WhyLabs, Arize.

### Stage 8: Retraining
- **Trigger Types**: Scheduled, Threshold-based (drift score > 0.15), Event-based.

## ⚖️ Key Tradeoffs

| Tradeoff | Option A | Option B |
|:---|:---|:---|
| **Training Compute** | On-demand Cloud GPU | Reserved Instances |
| **Serving** | Serverless (low traffic) | Dedicated Container (high traffic) |
| **Retraining** | Full retrain | Fine-tuning / Adapters |

## 🏗️ My End-to-End MLOps Pipeline (Project)
See [[03-Projects/MLOps_Pipeline|Project: MLOps Pipeline]] for the production architecture I built.

## 🧠 Human Insight
The most underrated part of MLOps is **Monitoring**. Teams pour months into training and days into monitoring. But a model that drifts silently in production is more dangerous than one that was never deployed.

## 🚀 Future Learning
- [ ] Deep dive into RLHF (Reinforcement Learning from Human Feedback) in the context of production fine-tuning.
- [ ] Implement a live drift detection dashboard with Evidently AI.

## 🔗 Related Notes
- [[Docker_Networking|Container Orchestration for ML]]
- [[RAG_Architecture|LLM-Serving Patterns]]

