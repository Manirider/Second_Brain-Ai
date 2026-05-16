tags: [project, mlops, pipeline]
created: 2026-05-15
status: active
priority: high
domain: mlops
related:
  - MLOps_Lifecycle
  - Docker_Networking
  - FastAPI_Production
# 🔬 Project: End-to-End MLOps Pipeline

## 📋 Problem Statement
Building an ML model is 20% of the work. Getting it into production reliably, monitoring it, and retraining it automatically is the remaining 80%. This project addresses the full lifecycle.

## 🏗️ Architecture

```
[GitHub Push] 
    → [CI/CD: GitHub Actions]
    → [Unit Tests + Integration Tests]
    → [Build Docker Image → Push to ECR]
    → [Trigger SageMaker Training Job]
    → [Evaluate Model: F1 > 0.85 gate]
    → [Register in MLflow]
    → [Deploy to FastAPI Endpoint on ECS]
    → [Monitoring: CloudWatch + Evidently AI]
    → [Drift Alert → Trigger Retraining Loop]
```

## 🛠️ Tech Stack
| Layer | Technology |
|:---|:---|
| **Experiment Tracking** | MLflow |
| **Data Versioning** | DVC + S3 |
| **Training Orchestration** | GitHub Actions |
| **Model Serving** | FastAPI + Uvicorn |
| **Containerization** | Docker + ECR |
| **Deployment** | ECS Fargate |
| **Monitoring** | Evidently AI + CloudWatch |
| **Feature Store** | Feast |

## 📐 Key Design Decisions

### Decision 1: DVC over Git-LFS
**Rationale**: Git-LFS pays storage per bandwidth. DVC points to S3/GCS and is free for data ops teams. The metadata file (`.dvc`) is committed to Git, keeping the repo clean.

### Decision 2: ECS Fargate over Lambda for Serving
**Rationale**: Lambda cold starts are unacceptable for a 2B-parameter model. Fargate keeps a warm container always running, giving consistent P50 latency.

### Decision 3: MLflow over W&B
**Rationale**: MLflow is self-hosted and open-source. For a team with sensitive financial data, keeping experiment data off third-party servers was non-negotiable.

## 📈 Scalability Considerations
- **Horizontal Scaling**: ECS auto-scales the serving containers on CPU % trigger.
- **Data Pipeline**: Apache Kafka handles real-time feature streaming to avoid batch lag.

## 🔒 Security Considerations
- All S3 buckets use VPC Endpoints (no public internet traversal for data).
- IAM roles follow least-privilege; containers never have root-level access.
- Model artifacts are KMS-encrypted at rest and in transit.

## 🛑 Bottlenecks
- **Training Time**: Full retraining takes 6 hours. Implemented incremental fine-tuning for daily updates.
- **Feast Serving Latency**: The Redis-backed online store adds ~5ms per request. Acceptable for our SLA.

## 💡 Lessons Learned
- Drift detection requires **domain-specific thresholds**. Generic thresholds trigger false alarms constantly.
- A model that passes offline evaluation can still degrade online. Shadow mode deployment is worth the infrastructure cost.

## 🔮 Future Improvements
- [ ] Implement RLHF loop for the NLP components.
- [ ] Add Prometheus + Grafana for a real-time inference dashboard.
- [ ] Evaluate Seldon Core for A/B testing support.

## 🔗 Related Notes
- [[01-Learning/MLOps_Lifecycle|The MLOps Theory]]
- [[01-Learning/FastAPI_Production|Serving Implementation]]
- [[06-Mistakes/Model_Hallucination_Production|Mistake: Model Hallucination in Prod]]

