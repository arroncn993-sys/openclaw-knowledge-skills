# OpenClaw Knowledge Skills

Two self-contained OpenClaw skills for markdown knowledge workflows:

- `compile-skill`: compiles raw inbox markdown notes into structured transit documents and archives source material with auditable backlinks.
- `wiki-entry-skill`: merges compiled transit notes into domain wiki pages, updates source metadata, keeps the central index in sync, and verifies consistency.

Both skills are designed for local-first markdown knowledge bases. Obsidian is optional; ordinary markdown folders work.

## Safety Model

These skills write files, update metadata, and may move source documents. They are intentionally configured for manual invocation and should not be auto-triggered for generic summarization or editing.

## Quick Start

See each package for full setup and usage:

- [compile-skill/README.md](compile-skill/README.md)
- [wiki-entry-skill/README.md](wiki-entry-skill/README.md)

Chinese documentation is also included:

- [compile-skill/README_CN.md](compile-skill/README_CN.md)
- [wiki-entry-skill/README_CN.md](wiki-entry-skill/README_CN.md)

## Validation

Before publication:

- All shell scripts passed `bash -n`.
- Both skills passed isolated temporary-vault smoke tests.
- No API keys, credentials, local absolute paths, or private repository URLs are required.

## Author

Designed and developed by 强哥.
