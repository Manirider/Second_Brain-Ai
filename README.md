# Second_Brain-Ai

![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=flat-square&logo=powershell&logoColor=white) ![License](https://img.shields.io/github/license/Manirider/Second_Brain-Ai?style=flat-square) ![Last Commit](https://img.shields.io/github/last-commit/Manirider/Second_Brain-Ai?style=flat-square) ![Issues](https://img.shields.io/github/issues/Manirider/Second_Brain-Ai?style=flat-square)

`portfolio-project`

## Project Overview

A personal knowledge base system that indexes and searches local markdown vaults. Using semantic search models, the tool creates connections between private notes, helping users find relevant information without relying on exact keyword matches.

## Problem Statement

Traditional implementations in this domain often suffer from scalability limits, complex runtime configurations, and poor modular structure. When scaling codebases, developer workflows slow down due to overlapping concerns, untracked dependencies, and insufficient validation boundaries.

## Motivation & Objectives

This repository is designed as a template for professional codebases, focusing on:
- **Separation of Concerns:** Clear separation between ingestion pipelines, business modules, and delivery targets.
- **Developer Experience:** Clean configurations, predefined testing structures, and quick local setup steps.
- **Production Readiness:** Configured CI checks, robust logging formats, and clean dependency version pinning.

## Core Features

- Local file indexer scanning and parsing markdown vaults.
- Semantic embedding generator creating vector representations of document chunks.
- Command-line search tool matching user queries against notes using distance metrics.
- Privacy-focused architecture keeping all calculations, models, and notes local.
- Automated folder tagging rules categorizing incoming documents.

## System Design & Architecture

The application is structured to decouple core business logic from outer delivery layers. This ensures that:
- Modules are independent and can be tested in isolation.
- Storage adapters, API endpoints, and user interfaces can be replaced without modifying core rules.
- Input data flows through strict validation gates to prevent malformed structures from entering the application context.

## Technical Flow & Execution

The indexer scans a directory of notes, extracts text, generates embeddings, and saves them to a local vector catalog. When a user runs a search query, the system ranks and retrieves the most relevant note chunks using semantic similarity.

## Performance & Scalability

This codebase is designed with resource utilization boundaries in mind:
- **Memory Footprint:** Efficient collection loops prevent data leaks when processing large payloads.
- **Runtime Optimization:** Network requests and storage queries utilize optimized connection pooling and caching layers where applicable.
- **Concurrency Management:** Asynchronous components execute tasks without blocking core threads.

## Getting Started

### Setup Guide

```bash
# Clone the repository
git clone https://github.com/Manirider/Second_Brain-Ai.git
cd Second_Brain-Ai
```

Check the project files for specific execution settings.

## Testing and Quality Assurance

We maintain code stability through automated verification routines:
- **Linting Verification:** All commits are checked against styling rules using standard code formatting checkers.
- **Unit Verification:** Test suites validate core execution paths, mocking external resource targets.
- **Coverage Audits:** Ensure new files follow unit test coverage standards before requesting pull request reviews.

Execute checks using the following commands:
- **Python Lints:** `flake8 . --count --select=E9,F63,F7,F82 --show-source --statistics`
- **Python Tests:** `pytest tests/ --tb=short`
- **JS/TS Lints:** `npm run lint`
- **JS/TS Tests:** `npm run test`

## Troubleshooting Guide

### Common Configuration Errors

1. **Dependency Installation Mismatch:**
   - **Problem:** Installation conflicts between lock files and newer runtime environment updates.
   - **Resolution:** Rebuild virtual environments or delete `node_modules`, verifying package-lock or requirements ranges match target versions.
   
2. **Missing Environment Keys:**
   - **Problem:** Access errors on startup due to unconfigured secret paths.
   - **Resolution:** Ensure `.env` config variables are created in the project root following template guidelines.

3. **Database Connection Terminated:**
   - **Problem:** Connection timeouts or database access errors.
   - **Resolution:** Verify Postgres/Redis instances are running in the background and confirm port configurations are accessible.

## Frequently Asked Questions (FAQ)

- **How is project configuration managed?**
  Settings are loaded dynamically from environment variables and config files to keep parameters separated from code logic.
  
- **Can I run this project in a containerized environment?**
  Yes, a Dockerfile setup is provided to build container images for isolated execution.
  
- **What is the contribution review turnaround SLA?**
  Pull requests are evaluated and reviewed by maintainers within 3 business days.

## Directory Layout

```
Second_Brain-Ai/
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── SECURITY.md
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.md
│   │   └── feature_request.md
│   └── PULL_REQUEST_TEMPLATE.md
└── (source files)
```

## Contributing to the Project

I welcome issues and pull requests to make this project better. Please see the detailed guidelines in the [Contributing Guide](CONTRIBUTING.md).

## Project License

This repository is distributed under the MIT License. For complete terms, see the [LICENSE](LICENSE) file.

Developed by [S. Manikanta Suryasai](https://github.com/Manirider)
