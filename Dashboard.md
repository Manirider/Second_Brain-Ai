tags: [hub, dashboard]
created: 2026-05-15
status: active
# Brain Analytics & Control Dashboard

> Last Updated: 2026-05-15 | Total Notes: 30+ | Vault Health: 🟢 Excellent


## Vault Velocity
![[assets/scripts/Activity_Heatmap]]


## Vault Maintenance
![[assets/scripts/Orphaned_Notes_Finder]]
![[assets/scripts/System_Auditor]]


## Critical Lessons (Mistake Tracker)
> [!CAUTION]
> The highest-ROI folder in this vault. Review weekly.

```dataview
TABLE severity as "⚡", status as "Status", file.mtime as "Last Reviewed"
FROM "06-Mistakes"
WHERE file.name != "Mistake_Tracker"
SORT severity DESC

```

## Active Projects
```dataview
TABLE status as "Status", priority as "Priority", domain as "Domain"
FROM "03-Projects"
WHERE (status = "active" OR status = "in-progress") AND file.name != "Project_Roadmap"
SORT priority ASC

```

## Learning Pipeline
```dataview
TABLE difficulty as "Level", status as "Status", domain as "Domain"
FROM "01-Learning"
WHERE file.name != "Learning_Index"
SORT file.mtime DESC

```


## Idea Backlog
```dataview
LIST FROM "05-Ideas"
SORT file.mtime DESC

```

## Recent AI Insights
```dataview
LIST FROM "07-AI-Generated"
SORT file.mtime DESC
LIMIT 5

```

## Recently Modified (Last 7 Days)
```dataview
LIST FROM ""
WHERE file.mtime > date(today) - dur(7 days)
SORT file.mtime DESC
LIMIT 10

```


## 90-Day Roadmap Progress
```dataview
TASK FROM "02-Career-Interview/90_Day_Roadmap"
WHERE !completed
LIMIT 10

```


## Quick Navigation
| Hub | Link |
|:---|:---|
|  Semantic Map | [[Knowledge_Map]] |
|  All Learning | [[01-Learning/Learning_Index]] |
|  All Projects | [[03-Projects/Project_Roadmap]] |
|  All Mistakes | [[06-Mistakes/Mistake_Tracker]] |
|  Career Track | [[02-Career-Interview/FAANG_Preparation]] |

