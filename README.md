<div align="center">
  <img src="assets/screenshots/dashboard.png" alt="Second Brain AI Dashboard" width="100%" style="border-radius: 10px; margin-bottom: 20px;" />
  
  <h1>🧠 Second Brain AI</h1>
  <h3>Local Knowledge Operating System & Semantic RAG Pipeline</h3>
  
  <p>
    <b>A fully local, privacy-first AI-powered semantic knowledge operating system implementing Retrieval-Augmented Generation (RAG), vector embeddings, semantic search, and contextual AI reasoning over a structured personal knowledge graph.</b>
  </p>

  <p>
    <img src="https://img.shields.io/badge/Architecture-RAG-7c3aed?style=for-the-badge" alt="Architecture" />
    <img src="https://img.shields.io/badge/LLM-Llama_3.2-0466c8?style=for-the-badge" alt="LLM" />
    <img src="https://img.shields.io/badge/Embeddings-Nomic_Text-00b4d8?style=for-the-badge" alt="Embeddings" />
    <img src="https://img.shields.io/badge/Orchestration-Docker_Compose-2496ed?style=for-the-badge" alt="Docker" />
    <img src="https://img.shields.io/badge/Frontend-Obsidian-483699?style=for-the-badge" alt="Frontend" />
  </p>
</div>

---

## 🚀 Overview

**Second Brain AI** is not a typical note-taking project. It is an enterprise-grade, localized AI infrastructure built to act as a hyper-personalized engineering assistant. 

By orchestrating **Dockerized Ollama**, **LiteLLM** (as an API Gateway), and dense vector embeddings (`nomic-embed-text`), this system transforms a static markdown repository into a dynamic, queryable vector database. It leverages **DataviewJS** for automated data governance and telemetry, providing strict structural integrity across a dense, 80+ node semantic graph.

Whether performing root-cause analysis on production mistakes, synthesizing system design fundamentals, or generating FAANG-level interview questions based strictly on historical engineering notes, this system operates entirely locally with **zero internet-bound API dependencies**.

---

## ⚡ Key Features

- **Local Retrieval-Augmented Generation (RAG):** Contextual AI generation grounded *strictly* in personal engineering notes to eliminate model hallucination.
- **Dense Vector Search:** High-dimensional semantic search using `nomic-embed-text` (768d), enabling natural language queries over technical documentation.
- **API Gateway Orchestration:** Integrated `LiteLLM` proxy to standardize local model inference into OpenAI-compatible endpoints with native load-balancing and observability.
- **Automated Data Governance:** CI/CD-like telemetry dashboards built with `DataviewJS` to flag orphaned notes, missing YAML metadata, and track vault velocity.
- **Privacy-First Inference:** 100% offline, locally-hosted `llama3.2` models orchestrated via Docker Compose.

---

## 🏗 Architecture & System Design

<div align="center">
  <img src="assets/screenshots/rag_chat.png" alt="RAG Chat Interface" width="80%" style="border-radius: 10px; margin-bottom: 20px;" />
</div>

### 1. The RAG Pipeline
The query lifecycle involves precise coordination between the frontend UI, the vector database, and the LLM inference engine:
1. **Query Interception:** User submits a natural language query in the Smart Connections UI.
2. **Vectorization:** Query is embedded into a 768-dimensional space using `nomic-embed-text`.
3. **Semantic Search:** Approximate Nearest Neighbor (ANN) search retrieves the top-K semantically similar markdown chunks (Cosine Similarity).
4. **Prompt Construction:** Retrieved context is injected into a strict system prompt.
5. **Generation:** `llama3.2` streams a context-aware, cited response back to the user.

### 2. Local Infrastructure Orchestration (`docker-compose.yml`)
- `ollama-brain`: The core GPU/CPU inference server.
- `litellm-proxy`: The enterprise API gateway routing traffic and authenticating requests via `sk-litellm-second-brain`.
- `ollama-model-puller`: An ephemeral initialization container that declaratively ensures models are pulled and cached on startup.

---

## 📂 Repository Structure

```text
📦 Second-Brain-Ai
 ┣ 📂 01-Learning/           # Technical deep-dives (System Design, MLOps, DSA)
 ┣ 📂 02-Career-Interview/   # FAANG prep, behavioral stories, roadmaps
 ┣ 📂 03-Projects/           # Active engineering project architecture docs
 ┣ 📂 06-Mistakes/           # Production post-mortems & error tracking
 ┣ 📂 assets/                
 ┃ ┣ 📂 scripts/             # DataviewJS automation (Auditors, Heatmaps)
 ┃ ┣ 📂 screenshots/         # UI Mockups
 ┃ ┗ 📂 diagrams/            # Architecture & RAG Flow diagrams
 ┣ 📜 docker-compose.yml     # Local orchestration infrastructure
 ┣ 📜 litellm_config.yaml    # API Gateway routing rules
 ┗ 📜 Dashboard.md           # Master telemetry and system control center
```

---

## 🛠 Setup & Installation

### Prerequisites
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [Obsidian](https://obsidian.md/)

### 1. Spin up the AI Infrastructure
Boot the localized model ecosystem:
```bash
# Start the orchestration stack in the background
docker-compose up -d

# Verify the API Gateway is routing correctly
curl -H "Authorization: Bearer sk-litellm-second-brain" http://localhost:4000/models
```

### 2. Configure the Frontend
1. Open this repository as a Vault in **Obsidian**.
2. Open Settings -> Community Plugins and ensure **Dataview** and **Smart Connections** are enabled.
3. Open **Smart Connections** settings and verify both the Chat and Embedding models point to:
   - Host: `http://localhost:4000/v1`
   - Key: `sk-litellm-second-brain`
4. Run `Smart Connections: Rebuild Smart Connections` from the command palette to generate the initial vector embeddings.

---

## 🧪 Semantic Testing & AI Workflows

Once the vector index is built, you can run complex analytical prompts against the knowledge graph:

| Objective | Prompt Example | System Action |
| :--- | :--- | :--- |
| **Root Cause Analysis** | *"Analyze my '06-Mistakes' folder. What common patterns exist?"* | Aggregates disparate post-mortems into a cohesive engineering weakness report. |
| **Generative Review** | *"Generate 3 hard revision questions based strictly on my Binary Search notes."* | Acts as a strict FAANG interviewer referencing edge cases you personally documented. |
| **Graph Exploration** | *"Which concepts are semantically related to System Design but lack direct links?"* | Discovers "hidden" knowledge bridges in the high-dimensional vector space. |

---

## 🔮 Future Roadmap
- [ ] **GraphRAG Integration:** Upgrade the semantic index to include knowledge graph relationships for multi-hop reasoning.
- [ ] **Agentic Background Workflows:** Implement a local Python agent to auto-tag and categorize orphaned notes overnight.
- [ ] **Hybrid Search:** Combine sparse (BM25 keyword) and dense (Vector) search for optimal retrieval precision.

---

## 👨‍💻 Author

**Manikanta Surysai**  
*AI/ML Developer | Software Engineer*

Architected with a passion for **Distributed Systems**, **Local AI**, and **Developer Productivity**. This repository serves as a functional portfolio demonstrating end-to-end AI platform engineering.
