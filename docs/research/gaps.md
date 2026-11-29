---
title: "Research gaps (from legacy synthesis + strategy + peer research)"
status: UNDER REVIEW
created: 2026-09-18
last_updated: 2026-11-25
---

# Research Gaps

Consolidated from `context/RESEARCH_SYNTHESIS.md`, [`../strategy/gap-register.md`](../strategy/gap-register.md), [`../planning/GAP_FIX_PLAN.md`](../planning/GAP_FIX_PLAN.md), and peer research.

> **How to use:** This doc is the research-facing narrative. The canonical inventory is [`../strategy/gap-register.md`](../strategy/gap-register.md). Each gap below has a fix plan, target milestone, and acceptance criteria.

## Status Legend

- **OPEN** — not started / unresolved
- **MITIGATING** — work in progress, partial evidence exists
- **BLOCKED** — waiting on external dependency/decision
- **NEEDS VERIFICATION** — evidence claimed but not freshly confirmed
- **CLOSED** — evidence linked and acceptance criteria met

---

## Research Gap Matrix

| ID | Gap | Status | Priority | Target | Owner | Fix plan | Acceptance criteria |
|---|---|---|---:|---|---|---|---|
| RG-1 | Broken/flaky test suite (verification) | NEEDS VERIFICATION | P1 | P1 | Maintainers | [G-T2](../planning/GAP_FIX_PLAN.md#g-t2--broken--flaky-tests-regression-guard) | Current CI/full-run artifact linked with commit/date; required checks block regressions |
| RG-2 | Evaluation coverage thin | MITIGATING | P1 | P2 | Core/Research | [G-T3](../planning/GAP_FIX_PLAN.md#g-t3--evaluation-coverage-thin) | Eval matrix + >=3 task families with baselines and reproducible commands |
| RG-3 | Benchmark baselines missing | OPEN | P1 | P2 | Research lead | [G-R2](../planning/GAP_FIX_PLAN.md#g-r2--benchmark-baselines-missing) | Baseline table with commit/env/date for priority tasks; regression threshold defined |
| RG-4 | Source-of-truth drift | MITIGATING | P1 | P0 | Founder | [G-O3](../planning/GAP_FIX_PLAN.md#g-o3--documentation-fragmentation--source-of-truth-drift) | Source-of-truth map reviewed; stale docs marked; indexes/canonicals updated |
| RG-5 | ZolaiBench not created | OPEN | P1 | P2/P4 | Research lead | [G-R1](../planning/GAP_FIX_PLAN.md#g-r1--zolaibench-not-created) | v0.1 spec, data card, eval script, baselines, versioned release |
| RG-6 | No peer-reviewed publications | OPEN | P2 | P4 | Research lead | [G-R3](../planning/GAP_FIX_PLAN.md#g-r3--no-peer-reviewed-publications) | Draft with reproducible artifacts; preprint/submission posted |
| RG-7 | Knowledge graph / provenance layer | OPEN | P2 | P4 | Core/Research | [G-R4](../planning/GAP_FIX_PLAN.md#g-r4--knowledge-graph--provenance-layer) | Provenance schema documented; pilot dataset has end-to-end provenance; demo/query exists |
| RG-8 | Annotation / gold data pipeline missing | OPEN | P1 | P2 | Data/Community | [G-D2](../planning/GAP_FIX_PLAN.md#g-d2--annotation--gold-data-pipeline-missing) | Pilot annotation guide, runnable tooling, first gold set with QA metric |

---

## Detailed Notes & Fix Paths

### RG-1 — Broken/flaky test suite (verification)

- **Evidence**: 2026-09-18 run reported `1010 passed / 5 skipped / 0 failed`; later in-session full run timed out (4365 tests collected). Status cannot be claimed CLOSED without fresh artifact.
- **Plan**: Run full CI, publish artifact/log, add required checks, document canonical test command.
- **Milestone**: P1.
- **Close when**: CI artifact linked with commit SHA/date and required checks enforced.

### RG-2 — Evaluation coverage thin

- **Evidence**: `eval_v1` (110 cases) exists; coverage still thin for POS/morph/grammar/retrieval. **NEW (2026-11-29):** NVIDIA Integration API model evaluation documented in `docs/architecture/09-nvidia-model-evaluation.md` — 30 models listed, 10 chat-capable, 5 Zolai language task families tested (word order, ZVS 2018 orthography, 4 tones, ergative `in`, yes/no `hiam`), each tested with and without ZVS 2018 knowledge context. Commit 3f9dc9c, date 2026-11-29, env integrate.api.nvidia.com/v1.
- **Plan**: Build eval matrix (task/dataset/metric/baseline/threshold/owner), add task suites incrementally, wire smoke eval in CI and full eval on schedule.
- **Milestone**: P2.
- **Close when**: >=3 task families have baselines and reproducible commands.

### RG-3 — Benchmark baselines missing

- **Plan**: Select baseline models/methods per priority task; fix datasets/metrics; publish baseline table with commit/env/date; set regression thresholds.
- **Evidence (2026-11-29):** NVIDIA model baseline table in `docs/architecture/09-nvidia-model-evaluation.md` — 10 chat-capable models × 5 Zolai tasks, with/without knowledge context, commit 3f9dc9c, env integrate.api.nvidia.com/v1, date 2026-11-29.
- **Milestone**: P2.
- **Close when**: Baseline report published and reproducible.

### RG-4 — Source-of-truth drift

- **Plan**: Audit `docs/governance/source-of-truth.md`; mark stale docs HISTORICAL or update; ensure indexes point to canonicals; log doc changes.
- **Milestone**: P0.
- **Close when**: Source-of-truth map reviewed and active docs have no unmarked stale canonicals.

### RG-5 — ZolaiBench not created

- **Plan**: Define v0.1 scope (tokenization, POS, morphology), publish spec/data card/eval script, run baselines, version release.
- **Milestone**: P2 for v0.1 spec/baselines, P4 for public release.
- **Close when**: Versioned benchmark artifact is public and reproducible.

### RG-6 — No peer-reviewed publications

- **Plan**: Choose venue (preprint/workshop first), draft paper with data/method/eval/ethics/limitations, package reproducible artifacts, internal review, submit.
- **Milestone**: P4.
- **Close when**: Preprint/submission publicly posted with artifact links.

### RG-7 — Knowledge graph / provenance layer

- **Plan**: Define minimal provenance schema, pilot on one dataset/source family, add provenance to ingest/output, expose query/demo.
- **Milestone**: P4.
- **Close when**: Pilot dataset has end-to-end provenance and a usable query/demo.

### RG-8 — Annotation / gold data pipeline missing

- **Plan**: Pick pilot task, define schema/guidelines, set up Label Studio (or equivalent), run QA/inter-annotator agreement, publish first gold set.
- **Milestone**: P2.
- **Close when**: First gold set published with documented QA metric.

---

## Cross-References

- [`../strategy/gap-register.md`](../strategy/gap-register.md) — canonical gap inventory
- [`../planning/GAP_FIX_PLAN.md`](../planning/GAP_FIX_PLAN.md) — detailed fix plans
- [`../strategy/versions-and-roadmap.md`](../strategy/versions-and-roadmap.md) — milestones and release checklist
- [`../strategy/02-strategic-roadmap.md`](../strategy/02-strategic-roadmap.md) — strategic roadmap
- [`../DOCUMENTATION_CHANGELOG.md`](../DOCUMENTATION_CHANGELOG.md) — doc changes

## Maintenance Rule

Do not close gaps with unverified citations. Every CLOSED status needs evidence (link, artifact, commit, date). If evidence is stale or ambiguous, use NEEDS VERIFICATION.
