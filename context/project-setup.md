# Project Setup & Lifecycle Guide — Zolai-AI Workspace

## Workspace Model

- **Root (`.github`)**: org-profile git repo. Holds shared docs, context, governance, and profile.
- **Component repos**: 14 independent git repos under `/home/peter/Documents/Projects/zolai-ai/`.
- **Shared data**: `data/` at workspace root (gitignored). Canonical DB is `data/zolai.db`.

## Getting Started (agent or contributor)

1. Read `AGENTS.md` at workspace root.
2. Read `docs/context/project-context.md` for quick org context.
3. Read the six-file set in `context/` as needed: `project-overview.md`, `architecture.md`, `code-standards.md`, `ai-workflow-rules.md`, `progress-tracker.md`, `ui-context.md`.
4. Read the target repo's `AGENTS.md` before editing that repo.
5. Check `docs/governance/source-of-truth.md` when facts conflict.

## Working Rules

- **Scope:** stay inside the repo you are changing; avoid cross-repo edits unless requested.
- **Language law:** ZVS 2018, SOV, ergative `in`; never use deprecated forms.
- **Data:** `data/zolai.db` is canonical truth; do not create parallel DBs.
- **Git:** Conventional Commits; do not commit secrets, binaries, or personal paths.
- **Validation:** run the repo's documented checks before claiming done.

## Key References

| Resource | Location |
|----------|----------|
| Workspace rules | `AGENTS.md` |
| Project context | `docs/context/project-context.md` |
| Source-of-truth matrix | `docs/governance/source-of-truth.md` |
| Architecture | `context/architecture.md` |
| Code standards | `context/code-standards.md` |
| Data governance | `context/DATA_GOVERNANCE.md` |
