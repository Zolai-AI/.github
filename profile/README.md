<p align="center"><img src="https://avatars.githubusercontent.com/u/324700055?s=400&u=d543083e81eb710dd047f69a6515d5314879ac9b&v=4" alt="Zolai-AI" width="120"></p>

# Zolai-AI

**Tedim Zolai language technology & AI research**

Zolai AI builds trustworthy language data, knowledge infrastructure, NLP tools, literacy
resources, and community-oriented applications for Tedim Zolai (ZVS 2018) — with specialized
model training as a later stage when the foundation is reliable.

---

## Mission / Vision

Short form: practical, evidence-based Zolai language technology and a durable,
community-informed Zomi language-technology ecosystem. Canonical text:
[Mission & vision](https://github.com/Zolai-AI/.github/blob/main/docs/strategy/mission-vision.md).

---

## What We Build

Status labels: **Implemented** · **Experimental** · **Planned** · **Live**

| Category | Focus | Status |
|----------|-------|:------:|
| **Language data** | Dictionary, Bible parallel corpus (where permitted), grammar, syllables | Implemented (ongoing quality) |
| **NLP** | Syllable segmentation strong; POS, morphology, MT, etc. | Mixed — see notes |
| **Applications** | Web learner, desktop (early), MCP for AI assistants | Live / Early |
| **Education** | Vocab, curriculum, exercises | Experimental → Planned |
| **Research** | Low-resource NLP, evaluation, community validation | Planned / in progress |

**NLP honesty note:** Syllable tooling has the strongest evidence. Broader NLP modules exist in
code but many claims remain only partially verified — see
[claims audit](https://github.com/Zolai-AI/.github/blob/main/docs/audits/05-v2-claims-audit.md).

## Data

We credit **source materials** used to build the Zolai learning system. Source corpora
(Bible translations, TongDot/TongSan dictionaries, and other corpora) are processed into a
cleaned, ZVS-2018-aligned canonical database (`data/zolai.db`, SQLite WAL) —
**~132 tables (schema owned by `zolai-core`); snapshot 2026-10-30: ~126 user tables / ~2.80 GB / ~3.27M rows.**
See `zolai-datasets` CREDITS for attribution. Public accessibility ≠ unrestricted reuse.

### Key resources

| Resource | Entries | Purpose |
|----------|---------|---------|
| `dictionary` (ZO→EN) | 84,490 | Cleaned master Zolai→English |
| `dictionary_en_zo` (EN→ZO) | 64,025 | English→Zolai (+ related fields) |
| `bible_verses` | 31,102 | Parallel EN/ZO/MY verses |
| `translations` | 207,623 | Sentence pairs |
| `syllable_data` | 189,563 | Syllable segmentation |
| `training_exercises` | 82,159 | Exercise types |

## Live URLs

| Service | URL | Probe (2026-11-24) |
|---------|-----|-------------------|
| Landing | https://zolai.space/ | HTTP 200 |
| MCP Server | https://mcp.zolai.space/mcp | HTTP 405 for GET (POST-only endpoint) |
| Core API health | https://api.zolai.space/health | HTTP 200 |
| Studio workbench | https://studio.zolai.space/ | HTTP 200 |
| Journey timeline | https://journey.zolai.space/ | UNVERIFIED — DNS did not resolve |
| Documentation | https://github.com/Zolai-AI/.github/tree/main/docs | — |

## Repos

| Repo | Purpose | Status |
|------|---------|:------:|
| `.github` | Org profile + community files + workflows (this repo) | Active |
| `zolai-core` | Python toolkit + RAG Knowledge Brain; serves MCP at `/api/v1/mcp` | Active |
| `zolai-web` | Learner platform (Next.js + Hono + Prisma) | Beta |
| `zolai-tauri` | Offline desktop app (Tauri 2) | Early |
| `zolai-datasets` | Bilingual corpora & datasets (HF/Kaggle) | Active |
| `zolai-training` | LoRA/QLoRA fine-tuning + GGUF export | Research |
| `zolai-wiki` | Knowledge base (grammar, vocab, curriculum) | Active |
| `zolai-ai.github.io` | GitHub Pages org site | Live |
| `zolai-mcp-server` | Legacy MCP wrapper — live MCP server is a route in `zolai-core` | Legacy |
| `zolai-landing` | Org landing page for zolai.space (React + Vite + Three.js) | Live |
| `zolai-journey` | Cinematic history timeline at journey.zolai.space (React + Vite + Framer Motion) | Live |
| `zolai-explorer` | Studio workbench for the zolai-core API at studio.zolai.space (React + Vite + shadcn/ui) | Live |
| `zolai-tts` | Text-to-speech research and tooling (separate git repo) | Early |
| `zolai-ai-kit` | Shared TS client/types (`@zolai/ai-kit`) — linked into zolai-explorer (ADR-020, local-only) | Early |
| `zolai-ai-local` (local-only) | Local Gemini research workspace; not an org repo | Local |

14 org repos are listed above, plus `zolai-ai-local` (local-only, not published under the org).

## Bible corpus

Parallel Bible text is a major EN/ZO resource used as a *language learning / research corpus*,
not for religious advocacy. License and permission status must be documented before redistribution
or commercial reuse.

## People

| Role | Name | Notes |
|------|------|-------|
| Founder & Technical Lead | Peter Pau Sian Lian (`@peterlianpi`) | Architecture, engineering, execution |
| Advisor / mentor |  | **VACANT** — pending confirmation |
| Whitepaper Ideas Contributor |  | Ideas for whitepaper only — **role vacant** |

## Research & documentation

| Document | Description |
|----------|-------------|
| [Project context](https://github.com/Zolai-AI/.github/blob/main/docs/context/project-context.md) | Canonical context for agents & contributors |
| [Mission & vision](https://github.com/Zolai-AI/.github/blob/main/docs/strategy/mission-vision.md) | Identity and pillars |
| [Source of truth](https://github.com/Zolai-AI/.github/blob/main/docs/governance/source-of-truth.md) | Canonical doc owners |
| [OKRs](https://github.com/Zolai-AI/.github/blob/main/docs/strategy/okr.md) | Annual + 90-day objectives |
| [Strategic audit](https://github.com/Zolai-AI/.github/blob/main/docs/strategy/01-strategic-audit.md) | Full ecosystem audit |
| [Docs index](https://github.com/Zolai-AI/.github/blob/main/docs/README.md) | Master documentation index |

## How we work

- **Open source code** — application code MIT-licensed where stated per-repo; **data is not blanket-open** (Bible/dictionary sources often RESTRICTED — see `docs/governance/credits-license-inventory.md`)
- **Evidence first** — data, evaluation, and community impact before model hype
- **Community-aware** — Zomi speakers as stakeholders, not only data sources
- **ZVS 2018** — orthography ground truth; SOV; ergative `in`
- **AI-assisted development** — human-directed; see [AI Tools & Attribution](https://github.com/Zolai-AI/.github/blob/main/docs/AI_TOOLS_AND_ATTRIBUTION.md)

## Get involved

| Role | How to help |
|------|-------------|
| **Zomi speaker** | Validate translations, test tools, contribute cultural knowledge |
| **Linguist** | Grammar, dialect documentation, morphology |
| **ML engineer** | NLP pipelines, evaluation, careful training experiments |
| **Developer** | Web / desktop / API / infrastructure |
| **Educator** | Curriculum, exercises, pedagogical grammar |

See [CONTRIBUTING.md](https://github.com/Zolai-AI/.github/blob/main/CONTRIBUTING.md).

## Contact

- **GitHub Issues** — bugs, features
- **GitHub Discussions** — questions, ideas
- **Email** — peterpausianlian2020@gmail.com

---

**Lungdam!** (Thank you!)

<p align="center">
  <i>Built for the Zomi people</i><br>
  <sub>Led by Peter Pau Sian Lian (@peterlianpi) · AI-assisted with Cursor + OpenCode</sub>
</p>
