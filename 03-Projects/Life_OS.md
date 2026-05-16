tags: [project, product, productivity]
created: 2026-05-15
status: in-progress
priority: high
# 🚀 Project: Life OS (Second Brain v2)

## 📋 Problem Statement
Information overload is the default state. Most "Second Brains" are just digital graveyards where notes go to die. I need a system that **thinks with me**, not just stores for me.

## 🏗️ Architecture
- **Core**: Obsidian for long-term storage.
- **Intelligence**: Ollama + Smart Connections for RAG.
- **Automation**: GitHub Actions for auto-archiving.
- **Visualization**: Dataview for dynamic dashboards.

## 🛠️ Tech Stack
- **Knowledge Base**: Markdown
- **AI Inference**: Dockerized Ollama
- **Database**: Filesystem + Vector Store
- **Frontend**: Obsidian UI

## 📐 Design Decisions
- **Local-First**: No data leaves the machine. Privacy is a feature.
- **Semantic Linking**: Moving away from folders and towards a graph-based structure.
- **Mistake-First**: Prioritizing the "Mistakes" folder to maximize the rate of learning.

## 🚀 Scalability Considerations
- **Vector Search Latency**: As the vault grows to 10,000+ notes, indexing will slow down. Plan: Implement sub-vault indexing.
- **Disk Usage**: LLMs and vector indices take space. Using a dedicated external SSD for Docker volumes.

## 🛑 Bottlenecks
- **Context Window**: Llama 3.2 (8B) has limits. Need to implement better summarization for long project logs.

## 🛡️ Security Considerations
- **PII Leakage**: Even if local, need to ensure backups aren't uploaded to public clouds without encryption.

## 💡 Lessons Learned
- Folders are for organization, but **Links** are for discovery.
- Automated dashboards (Dataview) reduce the friction of maintaining the system.

## 🔮 Future Improvements
- [ ] Voice-to-text integration for raw idea capture.
- [ ] Multi-agent RAG for cross-referencing research papers.

### 🔗 Related
- [[01-Learning/RAG_Architecture|RAG Architecture Implementation]]
- [[06-Mistakes/Docker_Volume_Persistence_Failure|Infrastructure Fixes]]

