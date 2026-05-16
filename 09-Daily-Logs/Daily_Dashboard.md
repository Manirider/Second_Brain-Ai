tags: [hub, daily]
created: 2026-05-15
# 📅 Daily Execution Dashboard

> "We are what we repeatedly do. Excellence, then, is not an act, but a habit."

## 🎯 Today's Focus
- What is the ONE thing that makes everything else easier or unnecessary today?
- *Answer:* ...

## 🕒 Recent Activity (Last 48 Hours)

### Notes Created
```dataview
TABLE status, tags
FROM ""
WHERE file.ctime > date(today) - dur(2 days) AND file.name != this.file.name
SORT file.ctime DESC
LIMIT 10

```

### Notes Modified
```dataview
TABLE status, tags
FROM ""
WHERE file.mtime > date(today) - dur(2 days) AND file.name != this.file.name AND file.ctime <= date(today) - dur(2 days)
SORT file.mtime DESC
LIMIT 10

```

## ⚠️ Unresolved Post-Mortems
```dataview
TABLE severity, created
FROM "06-Mistakes"
WHERE status = "investigating"
SORT severity DESC

```

## 🔄 Spaced Repetition Due Today
```dataview
TABLE source, confidence
FROM "07-AI-Generated/revision"
WHERE review-date <= date(today)
SORT review-date ASC

```

## 📝 Quick Reflection
*What did I learn today that I didn't know yesterday?*
- ...

*Did I repeat any mistakes from the `06-Mistakes` tracker?*
- ...

