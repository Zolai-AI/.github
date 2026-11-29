# Zolai-AI — Project Overview

**Organization:** [Zolai-AI](https://github.com/Zolai-AI) | **Owner:** peterlianpi
**Mission:** Preserve & teach Tedim Zolai (ZVS 2018) with a RAG-first bilingual AI toolkit for the Zomi people.

## Scope

Fourteen independent component repositories under one org. The workspace root is the `.github` org-profile git repo that coordinates shared docs, context, and governance; each component also has its own git repo.

| Repo | Path | Role | Status |
|------|------|------|--------|
| `.github` | `.` (root) | Org profile + community files + workflows | ✅ Active |
| `zolai-core` | `zolai-core/` | Python toolkit + RAG Knowledge Brain; serves MCP at `/api/v1/mcp` | ✅ Active |
| `zolai-web` | `zolai-web/` | Learner platform (Next.js + Hono + Prisma) | 🔄 Beta |
| `zolai-tauri` | `zolai-tauri/` | Offline desktop app (Tauri 2) | 🔄 Early |
| `zolai-datasets` | `zolai-datasets/` | Bilingual corpora & datasets (HF/Kaggle) | ✅ Active |
| `zolai-training` | `zolai-training/` | LoRA/QLoRA fine-tuning + GGUF export | 🔄 Research |
| `zolai-wiki` | `zolai-wiki/` | Knowledge base (grammar, vocab, curriculum) | ✅ Active |
| `zolai-ai.github.io` | `zolai-ai.github.io/` | GitHub Pages org site | ✅ Live |
| `zolai-mcp-server` | `zolai-mcp-server/` | Legacy MCP wrapper (Cloudflare Worker) — live MCP is served by `zolai-core` | ⚠️ Legacy |
| `zolai-landing` | `zolai-landing/` | Org landing page for zolai.space (React + Vite + Three.js) | ✅ Live |
| `zolai-journey` | `zolai-journey/` | Cinematic history timeline at journey.zolai.space (React + Vite + Framer Motion) | 🔄 Early (DNS unverified) |
| `zolai-explorer` | `zolai-explorer/` | Studio workbench for the zolai-core API at studio.zolai.space (React + Vite + shadcn/ui) | ✅ Live |
| `zolai-tts` | `zolai-tts/` | Text-to-speech research and tooling (separate git repo, ignored by root) | 🔄 Early |
| `zolai-ai-kit` | `zolai-ai-kit/` | Shared TS client/types (`@zolai/ai-kit`), linked into zolai-explorer (ADR-020, local-only) | 🔄 Early |

## Live URLs

| Service | URL | Status |
|---------|-----|--------|
| Landing page | https://zolai.space/ | ✅ LIVE |
| MCP server | https://mcp.zolai.space/mcp | ✅ LIVE (POST-only; served by `zolai-core`) |
| Core API health | https://api.zolai.space/health | ✅ LIVE |
| Studio workbench | https://studio.zolai.space/ | ✅ LIVE |
| Journey timeline | https://journey.zolai.space/ | ⚠️ UNVERIFIED (2026-11-24 probe: DNS did not resolve) |

## Ecosystem Architecture

```
zolai-wiki (knowledge) ──→ zolai-core (RAG ingest/retrieve/ngram) ──→ zolai-web + zolai-tauri
/data (shared, git-ignored) ──→ zolai-datasets (build/publish) ──→ zolai-training (LoRA/QLoRA)
zolai-core (/api/v1/mcp, OAuth 2.1) ──→ mcp.zolai.space (nginx) ──→ ChatGPT, Gemini, Claude, Cursor, VS Code
zolai-landing ──→ Cloudflare Pages ──→ zolai.space
zolai-journey ──→ Cloudflare Pages ──→ journey.zolai.space
zolai-explorer ──→ studio.zolai.space (API studio workbench)
zolai-ai-kit (@zolai/ai-kit) ──→ shared TS client/types for explorer/web consumers
```

## Key Principles

1. **RAG-first** — Ground AI in verified Tedim sources; prevent hallucination.
2. **ZVS 2018** — All content follows Zolai Vowel System 2018 standard.
3. **Community validation** — Community feedback is a first-class quality input.
4. **Open source** — Public where legally and ethically appropriate; MIT for org code.
5. **Offline-first** — Desktop/mobile must work without internet.
6. **Data sovereignty** — Community owns linguistic data; Zomi contexts respected.

## Design Patterns

| Pattern | Where | Purpose |
|---------|-------|---------|
| RAG-first retrieval | zolai-core, web, tauri | Ground answers in verified sources |
| Dual-database ZO↔EN | all repos | Separate direction-optimized tables/indices |
| Microservice brain | zolai-core `/api/v1/*` | One RAG service for web/desktop/MCP |
| Offline-first | zolai-tauri | Full functionality without internet |
| Monorepo data layer | `/data` (git-ignored) | Single source for corpora, models, cache |

## Data Layer Standard

- **No personal paths.** Never hardcode `/home/<user>/...`. Use `$ZOLAI_WORKSPACE`, `$ZOLAI_PROJECTS`, `$ZOLAI_BACKUPS`, or resolve from `Path(__file__)` / env vars.
- **Storage selected by configuration, never by code.** SQLite for local/dev/offline; PostgreSQL for server. Switching engines must not require editing source.
- **Builders must not target the shared core DB.** Scripts that rebuild their own schema must write to scratch files, not `data/zolai.db` (schema owned by `zolai-core`, 132 tables).
- **Frontend data layer is config-driven.** One adapter seam, explicit DTOs, canonical query keys, no storage-shaped UI. See `context/architecture.md` and ADR-021.

## Current Data (CONFIRMED)

`data/zolai.db` is the canonical SQLite Knowledge Brain (schema owned by `zolai-core`; ~132 tables). Representative content tables:

| Table | Rows (approx.) | Status |
|-------|----------------:|--------|
| dictionary (ZO→EN) | 84,490 | ✅ |
| dictionary_en_zo (EN→ZO) | 64,025 | ✅ |
| bible_verses | 31,102 | ✅ |
| vocabulary | 104,906 | ✅ |
| translations | 207,623 | ✅ |
| word_usage | 269,903 | ✅ |
| word_alignments | 385,120 | ✅ |
| syllable_data | 189,563 | ✅ |
| training_exercises | 82,159 | ✅ |
| grammar_patterns | 5,560 | ✅ |
| phrases | 10,722 | ✅ |
| proverbs | 8,203 | ✅ |

> Row counts drift as ingestion runs. Treat `data/zolai.db` and the `zolai-core` schema as authoritative; refresh counts via the core data layer rather than hardcoding them in code.

## Data Quality

- **ZVS compliance (sampled, 2026-10):** 92.6% compliant, 7.4% need normalization.
- **Critical patterns:** `ou→au` (3,077), `^aw→au` (219), `^oo→o` (189), `aa→a` (17).
- **Known gap:** POS coverage is low (~2.3% in older snapshots); enrichment is ongoing.

## Key Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| RAG-first AI | Retrieval before generation | Prevent hallucination, ground in sources |
| Dual-database | Separate ZO→EN and EN→ZO | Direction-optimized lookup & embeddings |
| `zolai.db` as brain | Single canonical SQLite DB | Simple, portable, offline-capable |
| Org-split repos | 14 repos under Zolai-AI | Clear ownership, independent CI/CD |
| MCP via zolai-core | `/api/v1/mcp` on core API | One live service, not a separate wrapper |

## ZVS 2018 Quick Reference

| Rule | Wrong | Correct |
|------|-------|---------|
| `aa` not used | `taang`, `saan` | `tang`, `san` |
| `ou` → `au` | `nou`, `toun` | `nau`, `taun` |
| `aw` → `au` (initial) | `awn`, `awl` | `aun`, `aul` |
| `oo` → `o` (initial) | `oom`, `oong` | `om`, `ong` |

### Dialectal Mappings (Preserve in Dialect Tables)

| Tedim | Pau Cin Hau | English |
|-------|-------------|---------|
| `Pasian` | `Pathian` | God |
| `inn` | `in` | house/home |
| `im` | `eim` | my (possessive) |
| `kei` | `keimah` | I (1st person) |
| `ong` | `hung` | come (motion) |
| `aa` | `ah` | at (locative) |
| `na` | `nong` | you/your |
| `lo` | `lo` | not (negation) |
| `hi` | `hi` | this/is |
| `le` | `leh` | and/with |
| `in` | `in` | in/at (postposition) |
| `pen` | `pen` | topic marker |
| `teng` | `te` | plural marker |
| `Kha Siangtho` | `Kha Siangtho` | Holy Spirit |
| `Topa` | `Pasian` | God |
| `ram` | `gam` | earth/land |
| `fapa` | `tapa` | life/son |
| `bawipa` | `topa` | Lord |
| `siangpahrang` | `kumpipa` | king |
| `suah` | `suahtakna` | salvation/redemption |
| `nunnak` | `nuntakna` | life (Stem II nominalization) |

> **Dialect intrusion (not Zolai):** `cu`/`cun` are Hakha/Lai forms, not Zolai words. Do not use them in Zolai text; use the appropriate Zolai form (e.g., `tua` for "that/when" where context fits).

## Where to Look Next

| Need | File |
|------|------|
| Agent entry point | `AGENTS.md` |
| Canonical project context | `docs/context/project-context.md` |
| Architecture | `context/architecture.md` |
| Code standards | `context/code-standards.md` |
| Data governance | `context/DATA_GOVERNANCE.md` |
| Data management | `context/DATA_MANAGEMENT_PLAN.md` |
| Source-of-truth matrix | `docs/governance/source-of-truth.md` |
