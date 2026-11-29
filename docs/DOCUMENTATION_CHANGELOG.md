---
title: "Documentation Architecture v2 — Changelog"
description: "History of major documentation restructures"
created: 2026-09-18
last_updated: 2026-11-25
status: CONFIRMED
---
## 2026-11-29 — NVIDIA model evaluation + gap evidence (G-T3, G-R2)

- Created [`architecture/09-nvidia-model-evaluation.md`](architecture/09-nvidia-model-evaluation.md) — full evaluation of all 30 models from `https://integrate.api.nvidia.com/v1/models`, probed at `/v1/chat/completions` with 5 Zolai language questions, with and without ZVS 2018 knowledge context (commit 3f9dc9c, 2026-11-29).
- Updated [`strategy/gap-register.md`](strategy/gap-register.md) — G-T3 and G-R2 marked MITIGATING with evaluation evidence (10 chat-capable models × 5 task families, baselines with commit/env/date).
- Updated [`research/gaps.md`](research/gaps.md) — RG-2 and RG-3 updated with evaluation evidence.
- Updated [`planning/GAP_FIX_PLAN.md`](planning/GAP_FIX_PLAN.md) — G-T3 and G-R2 acceptance criteria marked met.
- Updated [`context/progress-tracker.md`](context/progress-tracker.md) — session entry for model evaluation work.
- Regenerated [`zolai-journey/src/data/journey.json`](zolai-journey/src/data/journey.json) — new milestone for 2026-11-29.

| Field | Value |
|-------|-------|
| Version | Documentation Architecture v2.8 |
| What changed | NVIDIA model evaluation doc + gap evidence + journey regeneration |
| Why | Close G-T3 (evaluation coverage) and G-R2 (benchmark baselines) with reproducible model baselines |
| Source | `docs/architecture/09-nvidia-model-evaluation.md` |
| Reviewer | Pending (Founder) |



# Documentation Changelog

## 2026-11-25 — Gap register rewrite + versions/roadmap + GAP_FIX_PLAN

- Rewrote [`strategy/gap-register.md`](strategy/gap-register.md) with milestone columns, fix-plan references, and acceptance criteria per gap
- Created [`strategy/versions-and-roadmap.md`](strategy/versions-and-roadmap.md) defining versioning scheme, milestones P0–P5, gap-to-milestone map, release checklist, and review cadence
- Created [`planning/GAP_FIX_PLAN.md`](planning/GAP_FIX_PLAN.md) with per-gap fix plans, owners, and verification steps
- Aligned `project.yaml:version.current` and `CHANGELOG.md` to `2.0.0`; added version history
- Updated `gaps.md` to link to canonical gap register and GAP_FIX_PLAN plans
- Updated `strategy/README.md` with new doc cross-references\n

## 2026-09-19 — Gap fixes + completion plan (Wave 1 + Wave 3 pre-staging)

| Field | Value |
|-------|-------|
| Version | Documentation Architecture v2.7 |
| What changed | Fixed broken links + missing frontmatter (14 status, 27 dates); linked 14 orphan docs; created governance README; completion plan (7 waves); filled 5 stubs (hypotheses, methodology, backup, personas, license checklist); refreshed gap register (KR2.1 CLOSED); grant budget template; interview scripts |
| Why | Close documentation gaps and stage Wave 3 execution |
| Source | `docs/planning/COMPLETION_PLAN.md` Waves 1 + 3 |
| Reviewer | Pending (Founder) |

---

## 2026-09-19 — Documentation Architecture v2.6 (index enrichment + stub fills)

| Field | Value |
|-------|-------|
| Version | Documentation Architecture v2.6 |
| What changed | README indexes updated for v2.5 docs; business/grants/whitepaper README fixes; theory-of-change OKR alignment; community interview + consent templates |
| Why | Complete Master Prompt SS12-14, SS29 — index discoverability + stub enrichment |
| Source | Master prompt + v2.5 component additions |
| Reviewer | Pending (Founder + Advisor) |

---

## 2026-09-19 — Documentation Architecture v2.5 (Master Prompt continuation)

| Field | Value |
|-------|-------|
| Version | Documentation Architecture v2.5 |
| What changed | Component status matrix (§15); DB table catalog (§16); business strategy (§26); roadmap OKR enrichment (§25); project-context update (§22); final restructuring report A–L (§33) |
| Why | Continue Master Documentation & Context Restructuring Prompt — fill remaining stubs |
| Source | Master prompt §§15,16,22,25,26,30,33 + existing audits/architecture/OKR |
| Reviewer | Pending (Founder + Advisor) |

---

## 2026-09-18

- CI/ops: org lint scope; datasets manifests; web monitor CF/landing; core ruff ignores
- Docs: whitepaper §2 VERIFIED-only; profile license honesty; benchmarks v0; remaining-gaps sync


## 2026-09-18 — Peer research + license/grants verification

| Field | Value |
|-------|-------|
| Version | Research peers + license + grants verification (post Docs OS) |
| What changed | Peer communities doc; CREDITS license inventory; NatGeo/LINGUA official checks; FineWeb2/HPLT annotated notes; annotation brief; remaining-gaps recommendations; OKR evidence + progress-tracker; RAG `zo`→`zolai` + related test fixes |
| Why | Auto-continue research queue after Docs OS v2.4; evidence-first grant/literature honesty |
| Source | Peer research + CREDITS paths + arXiv API + NGS/MSR official pages |
| Reviewer | Pending (Founder + Advisor) |

---

## 2026-09-18 — Peer research + KR2.1 green

| Field | Value |
|-------|-------|
| Version | Research peers + license + grants + KR2.1 close |
| What changed | Peer communities; CREDITS inventory; NatGeo/LINGUA checks; FineWeb2/HPLT notes; annotation brief; AmericasNLP outline; path aliases; zolai-core test suite green (1010 passed) |
| Why | Auto-continue research queue + OKR KR2.1 |
| Source | Official grant pages + arXiv + CREDITS + full pytest |
| Reviewer | Pending (Founder + Advisor) |

---

## 2026-09-18 — Documentation Architecture v2.4 (OS close-out)

| Field | Value |
|-------|-------|
| Version | Documentation Architecture v2.4 (OS close-out) |
| What changed | Commit AGENTS Learned sections; final report orchestra notes (CLI fixed / Task enum limited); Master Restructuring marked complete → OKR execution |
| Why | Evidence hygiene close of Master Documentation prompt |
| Source | Conductor fallback plan (`.cursor/orchestra-plan.md`) |
| Reviewer | Conductor fallback |

---

## 2026-09-18 — Documentation Architecture v2 · Orchestra complete (fix-all)

| Field | Value |
|-------|-------|
| Version | Documentation Architecture v2.3 |
| What changed | QC fix-all: mission pointer, advisor baselines, public commercial % scrub, whitepaper/audit UNDER REVIEW labels, grammar OSV note, final A–L report |
| Why | `/orchestra-loop` — complete prompts folder + fix all |
| Source | Master prompt + explore QC |
| Reviewer | Conductor fallback (orchestra-* Task N/A) |

---

## 2026-09-18 — Documentation Architecture v2 · Batch 3

| Field | Value |
|-------|-------|
| Version | Documentation Architecture v2.2 (Batch 3) |
| What changed | Research literature quarantine + gaps; grants tracker/strategy; root README align; grant-readiness team row fix; methodology/benchmarks stubs; DEC-006 |
| Why | Master prompt §§12–13, §31; Batch 2 next actions |
| Source | Legacy synthesis + grant readiness (cross-linked, not invented) |
| Reviewer | Pending. Grok QC still QC_BLOCKED (usage limit) |

---

## 2026-09-18 — Documentation Architecture v2 · Batch 2

| Field | Value |
|-------|-------|
| Version | Research peers + license + grants verification (post Docs OS) |
| What changed | Peer communities doc; CREDITS license inventory; NatGeo/LINGUA official checks; FineWeb2/HPLT annotated notes; annotation brief; remaining-gaps recommendations; OKR evidence + progress-tracker refresh |
| Why | Auto-continue research queue after Docs OS v2.4; evidence-first grant/literature honesty |
| Source | Peer research + CREDITS paths + arXiv API + NGS/MSR official pages |
| Reviewer | Pending (Founder + Advisor) |

---

## 2026-09-18 — Documentation Architecture v2.1 (Batch 2)

|-------|-------|
| Version | Documentation Architecture v2.1 (Batch 2) |
| What changed | Profile README sync (mission/vision/advisor/status honesty); architecture `status.md` + SOV fix; database entry; roadmap OKR columns; model-routing doc; SoT/context updates |
| Why | Master prompt §15–16, §25, §29, §31 + Batch 1 next actions 9–10 |
| Source | Master restructuring prompt; claims audit; mission-vision |
| Reviewer | Pending (Founder + Advisor). Grok QC deferred (usage limit) |

---

## 2026-09-18 — Documentation Architecture v2

| Field | Value |
|-------|-------|
| Version | Documentation Architecture v2 |
| What changed | Canonical dirs + SoT matrix; mission/vision; theory of change; advisors; decisions; gap register; research/grants/community/business/whitepaper/context scaffolds; private commercial record; public stub for arrangement |
| Why | Master Documentation & Context Restructuring Prompt — coherent operating system, not doc sprawl |
| Source | `docs/prompts/Zolai AI — Master Documentation & Context Restructuring Prompt.md` + existing strategy/audits |
| Reviewer | Pending (Founder + Advisor) |

### Created (public)

- `docs/governance/*`
- `docs/strategy/mission-vision.md`, `theory-of-change.md`, `okr.md`, `advisors-and-mentors.md`, `advisor-log.md`, `decisions.md`, `gap-register.md`
- `docs/context/project-context.md`
- `docs/research/*`, `docs/grants/*`, `docs/community/*`, `docs/business/*`, `docs/whitepaper/README.md`
- This changelog

### Updated

- `docs/strategy/08-25-percent-arrangement.md` → public stub (no terms)
- `.gitignore` → `docs/private/`
- `docs/README.md`, `docs/strategy/README.md`

### Private (gitignored)

- `docs/private/commercial-arrangement-under-discussion.md`

### Preserved (not deleted)

- All numbered `docs/strategy/01`–`15`, audits, architecture, reports, `whitepaper.md`
