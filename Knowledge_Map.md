tags: [hub]
created: 2026-05-15
# 🗺️ Semantic Knowledge Map

## 🧬 AI Systems Hub
```
Embeddings → Vector Search → Semantic Search → RAG Architecture → AI Memory
     ↘                                               ↗
      Model Deployment → MLOps Lifecycle → Monitoring
```
- [[01-Learning/Vector_Embeddings|📐 Vector Mathematics]]
- [[01-Learning/Semantic_Search|🔍 Semantic Search & HNSW]]
- [[01-Learning/RAG_Architecture|🏗️ RAG Pipeline Design]]
- [[01-Learning/MLOps_Lifecycle|♾️ MLOps Full Lifecycle]]
- [[01-Learning/API_Gateway_Local_LLM|🛡️ Local LLM API Gateway]]

## 🛠️ Backend Engineering Hub
```
FastAPI → Docker Networking → System Design → Distributed Systems
                                                    ↓
                                              Flight Booking
                                              DAO Governance
```
- [[01-Learning/FastAPI_Production|⚡ FastAPI Production Patterns]]
- [[01-Learning/Docker_Networking|🐳 Container Networking]]
- [[01-Learning/System_Design_Fundamentals|🗺️ System Design Core]]
- [[01-Learning/Distributed_Systems|🌐 CAP, Saga, Circuit Breaker]]
- [[01-Learning/Binary_Search|🔎 Binary Search & Algorithm Thinking]]

## 🚀 Projects Hub
- [[03-Projects/Life_OS|🧠 Life OS (This Vault)]]
- [[03-Projects/MLOps_Pipeline|🔬 End-to-End MLOps Pipeline]]
- [[03-Projects/Multitask_NLP_Platform|🗣️ Multitask NLP Platform]]
- [[03-Projects/DAO_Governance_Platform|⛓️ DAO Governance Platform]]
- [[03-Projects/Flight_Booking_System|✈️ Flight Booking System]]

## ⚠️ Mistake Patterns Hub
```
Missing Validation → [Volume Bug, Embedding Bug, JWT Bug]
No Grounding → [Hallucination Bug]
Untested Compensation → [Saga Failure Bug]
```
- [[06-Mistakes/Docker_Volume_Persistence_Failure|Docker Volume]]
- [[06-Mistakes/Model_Hallucination_Production|LLM Hallucination (Critical)]]
- [[06-Mistakes/Distributed_Transaction_Failure|Saga Rollback (Critical)]]
- [[06-Mistakes/Embedding_Dimension_Mismatch|Embedding Mismatch]]
- [[06-Mistakes/JWT_Not_Invalidated_on_Logout|JWT Security Flaw]]

## 📝 Code Snippets Hub
- [[10-Snippets/PyTorch_Lightning_Boilerplate|🧠 PyTorch Lightning Template]]
- [[10-Snippets/Docker_Compose_GPU_Template|🐳 GPU Docker Compose]]
- [[10-Snippets/FastAPI_Async_SQLAlchemy|⚡ FastAPI + Asyncpg]]
- [[10-Snippets/GitHub_Actions_CI_CD_Pipeline|🚀 Production GitHub Actions]]
- [[10-Snippets/Kubernetes_Pod_GPU|☸️ K8s GPU NodeSelector]]

## 📖 Content & Research
- [[04-Content/Research_RAG_Original_Paper|📑 RAG Original Paper (Lewis et al.)]]
- [[04-Content/Book_DDIA_Summary|📚 DDIA Book Summary]]
- [[04-Content/Article_RAG_Production_Failures|✍️ Draft: RAG Production Failures]]

## 📈 Career Growth Hub
- [[02-Career-Interview/FAANG_Preparation|🎯 Strategy & North Star]]
- [[02-Career-Interview/Behavioral_Stories|🗣️ STAR Story Bank]]
- [[02-Career-Interview/90_Day_Roadmap|🗓️ 90-Day Execution Plan]]

## 🔄 Conceptual Bridges (Cross-Domain Links)
| Connection | Domain A | Domain B | Insight |
|:---|:---|:---|:---|
| HNSW ↔ Binary Search | AI Search | DSA | Layered approximation is binary search in graph form |
| PoS ↔ Raft | Blockchain | Distributed Systems | Both are consensus with different incentive mechanisms |
| Saga ↔ Compensation | DB Transactions | Booking Systems | Rollback logic IS the feature |
| Embedding ↔ Geometry | ML Math | Information Theory | Semantic meaning has spatial coordinates |

> [!NOTE]
> This map grows with the vault. When you notice a new conceptual connection, materialize it here.

