tags: [script, dataviewjs, maintenance]
# 🧹 Vault Maintenance: Orphaned Notes Finder

```dataviewjs
// Find all notes in the vault that have zero inlinks and zero outlinks.
// These are "orphaned" ideas that are disconnected from the knowledge graph.

const pages = dv.pages()
    .filter(p => p.file.inlinks.length === 0 && p.file.outlinks.length === 0)
    .filter(p => !p.file.path.includes("assets/")) // Exclude templates/scripts
    .filter(p => !p.file.path.includes("Dashboard")) // Exclude hub notes

dv.header(2, "⚠️ Disconnected Notes (" + pages.length + ")")

if (pages.length > 0) {
    dv.table(["Note", "Folder", "Created"], 
        pages.map(p => [
            p.file.link, 
            p.file.folder, 
            p.file.ctime.toFormat("yyyy-MM-dd")
        ])
    );
} else {
    dv.paragraph("✅ Perfect! Every note in your vault is connected to the knowledge graph.");
}

```

> **Why this matters:** In a Zettelkasten or Second Brain, an isolated note is a dead note. Knowledge emerges from connections. Use this script weekly to ensure new ideas are properly linked into the broader semantic web.

