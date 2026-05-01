# OpenClaw Knowledge Skills

![GitHub Stars](https://img.shields.io/github/stars/arroncn993-sys/openclaw-knowledge-skills?style=flat-square)
![GitHub Forks](https://img.shields.io/github/forks/arroncn993-sys/openclaw-knowledge-skills?style=flat-square)
![GitHub License](https://img.shields.io/badge/license-MIT-blue?style=flat-square)
![Status](https://img.shields.io/badge/status-active-green?style=flat-square)

OpenClaw Knowledge Skills is a pair of local-first workflow skills for maintaining Markdown knowledge bases with AI agents.

It contains:

- `compile-skill`: compiles raw inbox Markdown notes into structured transit documents.
- `wiki-entry-skill`: merges compiled transit notes into domain wiki pages while keeping metadata, index records, and document status in sync.

The goal is simple: turn AI-assisted summarization into a traceable, auditable, and repeatable knowledge workflow.

## Why This Exists

AI agents are good at summarizing documents, but long-term knowledge-base maintenance needs more than a good summary.

In a real Markdown vault, every processed note usually needs:

- source traceability
- stable frontmatter
- consistent status transitions
- backlinks between raw material and compiled notes
- wiki source tables
- index updates
- final audits before a task is considered complete

Without workflow guardrails, an agent can easily skip steps, update only part of the system, or leave behind notes that look useful but cannot be traced back to their source.

This repository packages those guardrails as two OpenClaw skills.

## Who It Is For

This project is designed for:

- OpenClaw users building local AI-agent workflows
- Obsidian or plain Markdown knowledge-base maintainers
- teams that process large volumes of clipped articles, notes, research, or project documents
- builders who want AI agents to participate in a durable knowledge pipeline instead of producing one-off summaries

Obsidian is optional. The skills operate on ordinary local Markdown folders.

## Repository Structure

```text
openclaw-knowledge-skills/
├── compile-skill/
│   ├── SKILL.md
│   ├── README.md
│   ├── README_CN.md
│   ├── references/
│   └── scripts/
├── wiki-entry-skill/
│   ├── SKILL.md
│   ├── README.md
│   ├── README_CN.md
│   ├── references/
│   └── scripts/
├── README.md
└── LICENSE
```

## Skills

### compile-skill

`compile-skill` handles the first stage of the workflow: turning raw Markdown notes into structured transit documents.

It can:

- scan an inbox folder for raw `.md` notes
- create required folders when starting from an empty Markdown workspace
- generate standard frontmatter
- check duplicates by normalized title and source URL
- optionally use QMD for local history recall
- archive raw material and assets
- write reversible backlinks between raw notes and compiled notes
- run a deterministic 27-check final audit

### wiki-entry-skill

`wiki-entry-skill` handles the second stage: merging compiled transit notes into domain wiki pages.

It can:

- scan transit notes by workflow status
- support A/B/reject entry decisions
- update source tables and evolution records
- recompute `sources_count`
- update the central `_INDEX.md`
- write `graduated_to` metadata
- move completed source notes into a graduated directory
- run consistency audits across wiki pages, source notes, index rows, and wikilinks

## Safety Model

Both skills can write files, update metadata, and move documents. They are intentionally designed for manual invocation and should not be auto-triggered for generic summarization or editing tasks.

The agent performs semantic work, while deterministic scripts protect the fragile operations:

- precheck
- checkpointing
- frontmatter generation
- archiving
- metadata writeback
- index updates
- final audit

This keeps the workflow recoverable and easier to inspect.

## Configuration

All local paths are environment-driven.

Common variables:

- `OPENCLAW_VAULT`
- `COMPILE_INBOX_DIR`
- `COMPILE_TRANSIT_DIR`
- `COMPILE_RAW_DIR`
- `COMPILE_STATE_DIR`
- `WIKI_ENTRY_TRANSIT_DIR`
- `WIKI_ENTRY_DOMAIN_DIR`
- `WIKI_ENTRY_GRADUATED_DIR`
- `WIKI_ENTRY_INDEX_FILE`
- `WIKI_ENTRY_STATE_DIR`

QMD local recall is optional. If QMD is not configured, the history-search step degrades gracefully and the workflow continues.

See each package for full setup details:

- [compile-skill README](compile-skill/README.md)
- [compile-skill 中文说明](compile-skill/README_CN.md)
- [wiki-entry-skill README](wiki-entry-skill/README.md)
- [wiki-entry-skill 中文说明](wiki-entry-skill/README_CN.md)

## Validation

Before publication:

- all shell scripts passed `bash -n`
- both skills passed isolated temporary-vault smoke tests
- no API keys, credentials, private repository URLs, or local absolute paths are required
- the package does not modify the author's running local skill installation

## License

MIT

## Author

Designed and developed by 强哥.
