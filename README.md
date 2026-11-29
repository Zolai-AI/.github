---
title: "Zolai-AI Organization"
description: "Open-source language technology for Tedim Zolai (ZVS 2018)"
created: 2026-09-04
last_updated: 2026-11-24
maintainer: "Peter Pau Sian Lian (@peterlianpi)"
license: MIT
---

# Zolai-AI

**Tedim Zolai language technology & AI research**

Zolai AI builds trustworthy language data, knowledge infrastructure, NLP tools, literacy
resources, and community-oriented applications for Tedim Zolai (ZVS 2018). Specialized model
training is later-stage when the foundation is reliable.

## Mission / Vision

Short form: practical, evidence-based Zolai language technology and a durable,
community-informed Zomi language-technology ecosystem. Canonical text:
[`docs/strategy/mission-vision.md`](docs/strategy/mission-vision.md).

> Data, evaluation, research, and community impact first; specialized model training
> follows when the foundation is reliable.

## Repositories

| Repo | Purpose | Status | Stars |
|------|---------|:------:|:-----:|
| [`.github`](https://github.com/Zolai-AI/.github) | Org profile + community files + workflows (this repo) | ✅ Active | — |
| [`zolai-core`](https://github.com/Zolai-AI/zolai-core) | Python toolkit + RAG Knowledge Brain; serves MCP at `/api/v1/mcp` | ✅ Active | — |
| [`zolai-web`](https://github.com/Zolai-AI/zolai-web) | Learner platform (Next.js + Hono + Prisma) | 🔄 Beta | — |
| [`zolai-tauri`](https://github.com/Zolai-AI/zolai-tauri) | Offline desktop app (Tauri 2) | 🔄 Early | — |
| [`zolai-datasets`](https://github.com/Zolai-AI/zolai-datasets) | Bilingual corpora & datasets (HF/Kaggle) | ✅ Active | — |
| [`zolai-training`](https://github.com/Zolai-AI/zolai-training) | LoRA/QLoRA fine-tuning + GGUF export | 🔄 Research | — |
| [`zolai-wiki`](https://github.com/Zolai-AI/zolai-wiki) | Knowledge base (grammar, vocab, curriculum) | ✅ Active | — |
| [`zolai-ai.github.io`](https://github.com/Zolai-AI/zolai-ai.github.io) | GitHub Pages org site | ✅ Live | — |
| [`zolai-mcp-server`](https://github.com/Zolai-AI/zolai-mcp-server) | Legacy MCP wrapper — live MCP server is a route in `zolai-core` | ⚠️ Legacy | — |
| [`zolai-landing`](https://github.com/Zolai-AI/zolai-landing) | Org landing page for zolai.space (React + Vite + Three.js) | ✅ Live | — |
| [`zolai-journey`](https://github.com/Zolai-AI/zolai-journey) | Cinematic history timeline at journey.zolai.space (React + Vite + Framer Motion) | ✅ Live | — |
| [`zolai-explorer`](https://github.com/Zolai-AI/zolai-explorer) | Studio workbench for the zolai-core API at studio.zolai.space (React + Vite + shadcn/ui) | ✅ Live | — |
| [`zolai-ai-kit`](https://github.com/Zolai-AI/zolai-ai-kit) | Shared TS client/types (`@zolai/ai-kit`) — linked into zolai-explorer (ADR-020, local-only) | 🔄 Early | — |
| [`zolai-tts`](https://github.com/Zolai-AI/zolai-tts) | Text-to-speech research and tooling (separate git repo) | 🔄 Early | — |
| `zolai-ai-local` (local-only) | Local Gemini research workspace; not an org repo | 🖥️ Local | — |

14 org repos are listed above, plus `zolai-ai-local` (local-only workspace).

## Live URLs

| Service | URL | Status |
|---------|-----|:------:|
| Landing page | https://zolai.space/ | ✅ LIVE (probed 2026-11-24: HTTP 200) |
| MCP server | https://mcp.zolai.space/mcp | ✅ LIVE (probed 2026-11-24: HTTP 405 for GET — POST-only endpoint) |
| Core API health | https://api.zolai.space/health | ✅ LIVE (probed 2026-11-24: HTTP 200) |
| Studio workbench | https://studio.zolai.space/ | ✅ LIVE (probed 2026-11-24: HTTP 200) |
| Journey timeline | https://journey.zolai.space/ | ⚠️ UNVERIFIED (2026-11-24 probe: DNS did not resolve) |

## Ecosystem Architecture

```
zolai-wiki (knowledge) → zolai-core (RAG retrieval + n-gram prediction)
                              ↓
                    zolai-web (online) + zolai-tauri (offline)

/data (4GB shared) → zolai-datasets (build/publish) → zolai-training (LoRA/QLoRA)

zolai-core (/api/v1/mcp, OAuth 2.1) → mcp.zolai.space (nginx) → ChatGPT, Gemini, Claude, Cursor, VS Code (MCP protocol)
zolai-landing → Cloudflare Pages → zolai.space (org landing page)
```

## Data

All data lives in the canonical `data/zolai.db` (SQLite WAL, ~132 tables; schema owned by `zolai-core`). Snapshot (2026-10-30): ~126 user tables / ~2.80 GB / ~3.27M rows. Canonical counts: [`docs/database/tables.md`](docs/database/tables.md).

| Table | Rows | Purpose |
|-------|------|---------|
| `dictionary` (ZO→EN) | 84,490 | Zolai→English (master, cleaned) |
| `dictionary_en_zo` (EN→ZO) | 64,025 | English→Zolai + Burmese |
| `bible_verses` | 31,102 | Parallel EN/ZO/MY verses |
| `translations` | 207,623 | EN↔ZO + EN→MY sentence pairs |
| `syllable_data` | 189,563 | Syllable segmentation |
| `vocabulary` | 104,906 | Vocabulary index with frequency |
| `training_exercises` | 82,159 | 5 exercise types |
| `word_alignments` | 385,120 | Word-level ZO↔EN alignment |

See [`zolai-datasets/docs/CREDITS.md`](https://github.com/Zolai-AI/zolai-datasets/blob/main/docs/CREDITS.md) for full attribution.

## Documentation

| Document | Location | Description |
|----------|----------|-------------|
| Project context | [`docs/context/project-context.md`](docs/context/project-context.md) | Canonical context for agents & contributors |
| Mission & Vision | [`docs/strategy/mission-vision.md`](docs/strategy/mission-vision.md) | Identity and strategic pillars |
| Source of Truth | [`docs/governance/source-of-truth.md`](docs/governance/source-of-truth.md) | Canonical doc owners by domain |
| Architecture status | [`docs/architecture/status.md`](docs/architecture/status.md) | Implemented / Experimental / Planned |
| Research | [`docs/research/`](docs/research/) | Agenda, gaps, literature (verify citations) |
| Grants | [`docs/grants/`](docs/grants/) | Strategy + opportunity tracker (`researching`) |
| Strategic Audit | [`docs/strategy/01-strategic-audit.md`](docs/strategy/01-strategic-audit.md) | Full ecosystem audit |
| OKRs | [`docs/strategy/okr.md`](docs/strategy/okr.md) | Annual + 90-day OKR entry |
| Advisors | [`docs/strategy/advisors-and-mentors.md`](docs/strategy/advisors-and-mentors.md) | Advisor position vacant; pending confirmation |
| Documentation Index | [`docs/README.md`](docs/README.md) | Master documentation index |
| AI Tools & Attribution | [`docs/AI_TOOLS_AND_ATTRIBUTION.md`](docs/AI_TOOLS_AND_ATTRIBUTION.md) | AI toolchain documentation |

## Roles

| Role | Status |
|------|--------|
| Founder & Technical Lead | Peter Pau Sian Lian (`@peterlianpi`) |
| Advisor / mentor | **VACANT** — see [`docs/strategy/advisors-and-mentors.md`](docs/strategy/advisors-and-mentors.md) |
| Whitepaper ideas contributor | **VACANT** |

## AI-Assisted Development

This project uses AI tools to accelerate development. All work is human-directed
and AI-assisted. See [AI Tools & Attribution](docs/AI_TOOLS_AND_ATTRIBUTION.md) for details.

| Tool | Role | Model |
|------|------|-------|
| Cursor | IDE Agent / Task / Auto | Cursor Models pool (Composer, Grok, Auto) |
| OpenCode | CLI / desktop coding assistant | Free models only |
| P-Core Orchestra | Multi-agent orchestration | Runs on Cursor or OpenCode |

**Author:** Peter Pau Sian Lian ([@peterlianpi](https://github.com/peterlianpi))

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

We especially need:
- **Zomi speakers** — Validate translations and cultural knowledge
- **Linguists** — Grammar analysis and documentation
- **ML Engineers** — NLP pipelines and evaluation
- **Developers** — Web, desktop, and mobile applications

## License

MIT License — See [LICENSE](LICENSE) for details.

---

**Lungdam!** (Thank you!) 🙏

*Built with ❤️ for the Zomi people*
