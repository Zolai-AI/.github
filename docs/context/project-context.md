---
title: "Zolai AI — Project Context (canonical for agents)"
description: "Concise context for coding/research agents; link out for detail"
created: 2026-09-18
last_updated: 2026-11-25
status: CONFIRMED
---

# Zolai AI — Project Context

Supply this to Claude/ChatGPT/Gemini/Cursor when working on Zolai. For deep detail, follow the links.

## Quick ref

| Field | Value |
|---|---|
| **Mission** | Preserve & teach Tedim Zolai (ZVS 2018) via a RAG-first bilingual AI toolkit. |
| **Live web** | https://zolai.space/ |
| **Live MCP** | https://mcp.zolai.space/mcp (39 tiered tools: 8 public / 31 member / 39 admin) |
| **Live API** | https://api.zolai.space/ (FastAPI, zolai-core) |
| **Live Studio** | https://studio.zolai.space/ (zolai-explorer) |
| **Live Journey** | https://journey.zolai.space/ (zolai-journey) |
| **Workspace root** | `.github` org-profile git repo; coordinates shared docs/context/governance. |
| **Component repos** | 14 repos (see table below). |
| **Language law** | ZVS 2018, SOV, ergative `in`; never use `pathian/ram/fapa/bawipa/cuang/siangpahrang`. |
| **Data layer** | SQLite `data/zolai.db` (132 tables) is canonical truth. Do not create parallel/competing DBs. |

## Component repositories (14)

| Repo | Purpose | Status |
|------|---------|--------|
| `.github` | Org profile + shared docs/context/governance | Active |
| `zolai-core` | Python toolkit + RAG Knowledge Brain + FastAPI + native MCP | Active |
| `zolai-web` | Learner platform (Next.js + Hono + Prisma) | Active |
| `zolai-tauri` | Offline desktop app (Tauri 2) | Active |
| `zolai-datasets` | Bilingual corpora & dataset build/mirror scripts | Active |
| `zolai-training` | LoRA/QLoRA fine-tuning + GGUF export | Active |
| `zolai-wiki` | Grammar, vocabulary, curriculum, culture knowledge base | Active |
| `zolai-ai.github.io` | GitHub Pages org landing site | Active |
| `zolai-mcp-server` | Legacy Cloudflare Worker MCP wrapper (deprecated) | Deprecated |
| `zolai-landing` | Marketing landing site (zolai.space) | Active |
| `zolai-journey` | Animated org history timeline (journey.zolai.space) | Active |
| `zolai-explorer` | Read-mostly studio over Core API (studio.zolai.space) | Active |
| `zolai-tts` | Tedim Zolai TTS research/development | Active (research) |
| `zolai-ai-kit` | Shared source-ESM TS types/client helpers (draft, private) | Draft |

## Where to read more

| Topic | Canonical file |
|---|---|
| Current state | `context/ZOLAI_V2_CURRENT_STATE.md` |
| Architecture | `context/architecture.md` |
| Code standards | `context/code-standards.md` |
| Repo map | `context/project-overview.md` |
| Source-of-truth matrix | `docs/governance/source-of-truth.md` |
| Data governance | `context/DATA_GOVERNANCE.md` |
| Data management | `context/DATA_MANAGEMENT_PLAN.md` |

## Status labels

CONFIRMED · PROPOSED · UNDER REVIEW · EXPERIMENTAL · PLANNED · DEPRECATED · UNKNOWN
