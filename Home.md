tags: [hub]
created: 2026-05-15
status: active
# 🏠 Terminal: Second Brain v2.0

> *"A note not connected is a note forgotten. A note connected is knowledge."*

## 🧭 Navigation Control
| Destination | Action |
|:---|:---|
| [[Dashboard|📊 Analytics Dashboard]] | View all metrics and Dataview dashboards |
| [[Knowledge_Map|🗺️ Semantic Knowledge Map]] | Explore the concept graph |
| [[System_Architecture|🏗️ System Architecture]] | View the local RAG diagram |
| [[01-Learning/Learning_Index|📚 Learning Hub]] | All technical deep dives |
| [[03-Projects/Project_Roadmap|🚀 Project Hub]] | All project documentation |
| [[06-Mistakes/Mistake_Tracker|⚠️ Mistake Tracker]] | Post-mortems and lessons |
| [[02-Career-Interview/FAANG_Preparation|🎯 Career Strategy]] | Growth roadmap |
| [[README|📖 Root Documentation]] | The main project README |

## 🚀 Quick Capture
> [!TIP]
> When you have a new idea, mistake, or learning — use the templates in `assets/templates/` to create a note immediately. Friction is the enemy of a living second brain.

## 🧠 Today's Semantic Context
> AI Focus: **Local RAG Architecture & MLOps Reliability**
> Career Focus: **Staff Engineer Leadership Principles**
> Project Focus: **MLOps Pipeline + NLP Platform**

## 📅 Recently Added
```dataview
LIST FROM ""
WHERE file.name != "Home"
SORT file.ctime DESC
LIMIT 7

```

## 🔥 Priority Queue
```dataview
TABLE priority as "Priority", status as "Status"
FROM "03-Projects"
WHERE priority = "high" AND file.name != "Project_Roadmap"

```

