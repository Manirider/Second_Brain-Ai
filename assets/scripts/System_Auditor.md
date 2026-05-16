tags: [script, dataviewjs, maintenance, auditor]
# 🔎 Vault Auditor: Quality Control

> This script scans the vault for notes that are missing crucial frontmatter metadata expected by our enterprise structure.

```dataviewjs
// Identify Learning Notes without 'difficulty' or 'domain'
const learningNotes = dv.pages('"01-Learning"')
    .filter(p => !p.file.path.includes("Learning_Index"))
    .filter(p => !p.difficulty || !p.domain);

dv.header(2, "⚠️ Learning Notes Missing Metadata (" + learningNotes.length + ")");
if (learningNotes.length > 0) {
    dv.table(["Note", "Missing Field"], 
        learningNotes.map(p => {
            let missing = [];
            if (!p.difficulty) missing.push("difficulty");
            if (!p.domain) missing.push("domain");
            return [p.file.link, missing.join(", ")];
        })
    );
} else {
    dv.paragraph("✅ All learning notes have valid metadata.");
}

// Identify Projects missing 'status' or 'priority'
const projectNotes = dv.pages('"03-Projects"')
    .filter(p => !p.file.path.includes("Project_Roadmap") && !p.file.path.includes("Project_Kanban"))
    .filter(p => !p.status || !p.priority);

dv.header(2, "⚠️ Project Notes Missing Metadata (" + projectNotes.length + ")");
if (projectNotes.length > 0) {
    dv.table(["Note", "Missing Field"], 
        projectNotes.map(p => {
            let missing = [];
            if (!p.status) missing.push("status");
            if (!p.priority) missing.push("priority");
            return [p.file.link, missing.join(", ")];
        })
    );
} else {
    dv.paragraph("✅ All project notes have valid metadata.");
}

// Identify Mistakes missing 'severity' or 'status'
const mistakeNotes = dv.pages('"06-Mistakes"')
    .filter(p => !p.file.path.includes("Mistake_Tracker"))
    .filter(p => !p.severity || !p.status);

dv.header(2, "⚠️ Mistake Notes Missing Metadata (" + mistakeNotes.length + ")");
if (mistakeNotes.length > 0) {
    dv.table(["Note", "Missing Field"], 
        mistakeNotes.map(p => {
            let missing = [];
            if (!p.severity) missing.push("severity");
            if (!p.status) missing.push("status");
            return [p.file.link, missing.join(", ")];
        })
    );
} else {
    dv.paragraph("✅ All mistake notes have valid metadata.");
}

```

