tags: [script, dataviewjs]
# 📈 Vault Activity Heatmap

```dataviewjs
// Render a simple activity list counting creations and modifications by date
const pages = dv.pages();
const activityByDate = {};

// Process creations
for (let page of pages) {
    if (!page.file.ctime) continue;
    const dateStr = window.moment(page.file.ctime.toMillis()).format("YYYY-MM-DD");
    if (!activityByDate[dateStr]) activityByDate[dateStr] = 0;
    activityByDate[dateStr]++;
}

// Convert to sortable array
const sortedActivity = Object.keys(activityByDate)
    .map(date => ({ date, count: activityByDate[date] }))
    .sort((a, b) => b.date.localeCompare(a.date))
    .slice(0, 14); // Last 14 active days

dv.table(
    ["Date", "Notes Created/Modified", "Activity Level"],
    sortedActivity.map(row => {
        let level = "🟢 Low";
        if (row.count > 3) level = "🟡 Medium";
        if (row.count > 7) level = "🔥 High";
        
        return [
            row.date,
            "█".repeat(row.count) + ` (${row.count})`,
            level
        ];
    })
);

```

> [!NOTE] 
> This is a custom DataviewJS script that aggregates vault-wide file creation timestamps to produce a Github-style activity indicator.

