---
title: "Zolai AI — Gap Register"
description: "Prioritized gaps across technical, data, research, community, business, org, founder"
created: 2026-09-18
last_updated: 2026-11-25
status: CONFIRMED
---

# Gap Register

> Canonical gap inventory. Prioritize by **Impact × Urgency × Confidence**.
> Every gap must have a fix plan in [`../planning/GAP_FIX_PLAN.md`](../planning/GAP_FIX_PLAN.md) and a target milestone in [`versions-and-roadmap.md`](versions-and-roadmap.md).

Statuses: `OPEN` · `MITIGATING` · `BLOCKED` · `CLOSED` · `NEEDS VERIFICATION` · `UNKNOWN`

## Technical

| ID | Gap | Priority | Status | Target | Owner | Fix plan | Acceptance criteria |
|---|---|---:|---|---|---|---|---|
| G-T1 | API keys exposed in git history | P0 | OPEN | P1 | Founder | [GAP_FIX_PLAN#G-T1](../planning/GAP_FIX_PLAN.md#g-t1--api-keys-exposed-in-git-history) | Keys rotated, history scanned, secret manager in use, CI secret scan enabled |
| G-T2 | Broken / flaky tests (regression guard) | P1 | NEEDS VERIFICATION | P1 | Maintainers | [GAP_FIX_PLAN#G-T2](../planning/GAP_FIX_PLAN.md#g-t2--broken--flaky-tests-regression-guard) | Full CI run evidence linked; required checks block regressions |
| G-T3 | Evaluation coverage thin | P1 | MITIGATING — evidence: NVIDIA model eval (docs/architecture/09-nvidia-model-evaluation.md), 10 models × 5 Zolai tasks, commit 3f9dc9c, 2026-11-29 | P2 | Core/Research | [GAP_FIX_PLAN#G-T3](../planning/GAP_FIX_PLAN.md#g-t3--evaluation-coverage-thin) | Eval matrix + >=3 task families with baselines and reproducible commands |
| G-T4 | API contracts unstable | P1 | MITIGATING | P3 | Core lead | [GAP_FIX_PLAN#G-T4](../planning/GAP_FIX_PLAN.md#g-t4--api-contracts-unstable) | Public API inventory, contract tests in CI, deprecation policy |
| G-T5 | Deployment parity / prod path unclear | P1 | OPEN | P1/P3 | DevOps/Founder | [GAP_FIX_PLAN#G-T5](../planning/GAP_FIX_PLAN.md#g-t5--deployment-parity--prod-path-unclear) | Runbook per live service with env/secret/rollback/smoke checks |
| G-T6 | MVP not launched | P2 | OPEN | P3 | Product/Web | [GAP_FIX_PLAN#G-T6](../planning/GAP_FIX_PLAN.md#g-t6--mvp-not-launched) | MVP scope approved, 5-user alpha completed, feedback triaged |

## Data

| ID | Gap | Priority | Status | Target | Owner | Fix plan | Acceptance criteria |
|---|---|---:|---|---|---|---|---|
| G-D1 | Datasets not fully audited | P1 | MITIGATING | P2 | Data lead | [GAP_FIX_PLAN#G-D1](../planning/GAP_FIX_PLAN.md#g-d1--datasets-not-fully-audited) | All published datasets have manifest, license, provenance, checksum; publish gate enforced |
| G-D2 | Annotation / gold data pipeline missing | P1 | OPEN | P2 | Data/Community | [GAP_FIX_PLAN#G-D2](../planning/GAP_FIX_PLAN.md#g-d2--annotation--gold-data-pipeline-missing) | Pilot annotation guide, runnable tooling, first gold set with QA metric |
| G-D3 | Data governance enforcement | P1 | MITIGATING | P2 | Data lead | [GAP_FIX_PLAN#G-D3](../planning/GAP_FIX_PLAN.md#g-d3--data-governance-enforcement) | Rule-to-check matrix, validation blocks non-compliant records, audit log queryable |
| G-D4 | Bible & dictionary permission clarity | P1 | OPEN | P1 | Founder | [GAP_FIX_PLAN#G-D4](../planning/GAP_FIX_PLAN.md#g-d4--bible--dictionary-permission-clarity) | Letters sent, response tracker maintained, public docs do not overclaim rights |

## Research

| ID | Gap | Priority | Status | Target | Owner | Fix plan | Acceptance criteria |
|---|---|---:|---|---|---|---|---|
| G-R1 | ZolaiBench not created | P1 | OPEN | P2/P4 | Research lead | [GAP_FIX_PLAN#G-R1](../planning/GAP_FIX_PLAN.md#g-r1--zolaibench-not-created) | v0.1 spec + data card + eval script + baseline report + versioned release |
| G-R2 | Benchmark baselines missing | P1 | MITIGATING — evidence: NVIDIA model eval baselines (docs/architecture/09-nvidia-model-evaluation.md), 10 models × 5 tasks, commit 3f9dc9c, env integrate.api.nvidia.com/v1, 2026-11-29 | P2 | Research lead | [GAP_FIX_PLAN#G-R2](../planning/GAP_FIX_PLAN.md#g-r2--benchmark-baselines-missing) | Baseline table with commit/env/date for priority tasks; regression threshold defined |
| G-R3 | No peer-reviewed publications | P2 | OPEN | P4 | Research lead | [GAP_FIX_PLAN#G-R3](../planning/GAP_FIX_PLAN.md#g-r3--no-peer-reviewed-publications) | Draft complete with reproducible artifacts; preprint/submission posted |
| G-R4 | Knowledge graph / provenance layer | P2 | OPEN | P4 | Core/Research | [GAP_FIX_PLAN#G-R4](../planning/GAP_FIX_PLAN.md#g-r4--knowledge-graph--provenance-layer) | Provenance schema documented; pilot dataset has end-to-end provenance; query/demo exists |

## Community

| ID | Gap | Priority | Status | Target | Owner | Fix plan | Acceptance criteria |
|---|---|---:|---|---|---|---|---|
| G-C1 | Contributor onboarding friction | P2 | OPEN | P4 | Community maintainer | [GAP_FIX_PLAN#G-C1](../planning/GAP_FIX_PLAN.md#g-c1--contributor-onboarding-friction) | CONTRIBUTING clean-clone tested; >=5 good first issues; first external PR merged |
| G-C2 | No active community | P2 | OPEN | P4 | Founder/Community | [GAP_FIX_PLAN#G-C2](../planning/GAP_FIX_PLAN.md#g-c2--no-active-community) | Community channel documented; monthly updates; >=3 external contributors engaged |

## Business / Sustainability

| ID | Gap | Priority | Status | Target | Owner | Fix plan | Acceptance criteria |
|---|---|---:|---|---|---|---|---|
| G-B1 | Sustainability plan undefined | P2 | OPEN | P5 | Founder | [GAP_FIX_PLAN#G-B1](../planning/GAP_FIX_PLAN.md#g-b1--sustainability-plan-undefined) | Options evaluated; 1-2 near-term paths selected; 12-month sustainability roadmap |
| G-B2 | No paying users / no revenue | P3 | OPEN | P5 | Founder | [GAP_FIX_PLAN#G-B2](../planning/GAP_FIX_PLAN.md#g-b2--no-paying-users--no-revenue) | Mission-aligned support hypothesis documented; pilot after P3 signal |

## Organizational

| ID | Gap | Priority | Status | Target | Owner | Fix plan | Acceptance criteria |
|---|---|---:|---|---|---|---|---|
| G-O1 | AGPL/MIT scope confusion | P0 | OPEN | P1 | Founder | [GAP_FIX_PLAN#G-O1](../planning/GAP_FIX_PLAN.md#g-o1--agplmit-scope-confusion) | License inventory complete; LICENSE/metadata/badges agree across repos |
| G-O2 | Auth decision pending | P1 | OPEN | P3 | Founder/Architect | [GAP_FIX_PLAN#G-O2](../planning/GAP_FIX_PLAN.md#g-o2--auth-decision-pending) | ADR accepted; decision recorded; auth boundary tests exist |
| G-O3 | Documentation fragmentation / source-of-truth drift | P1 | MITIGATING | P0 | Founder | [GAP_FIX_PLAN#G-O3](../planning/GAP_FIX_PLAN.md#g-o3--documentation-fragmentation--source-of-truth-drift) | Source-of-truth map reviewed; stale docs marked; indexes updated |
| G-O4 | Decision records incomplete | P2 | OPEN | P0/P5 | Founder | [GAP_FIX_PLAN#G-O4](../planning/GAP_FIX_PLAN.md#g-o4--decision-records-incomplete) | Decision log current; key ADRs backfilled; major decisions require records |

## Founder / Capacity

| ID | Gap | Priority | Status | Target | Owner | Fix plan | Acceptance criteria |
|---|---|---:|---|---|---|---|---|
| G-F1 | Scope boundary not explicit | P1 | OPEN (draft) | P0 | Founder | [GAP_FIX_PLAN#G-F1](../planning/GAP_FIX_PLAN.md#g-f1--scope-boundary-not-explicit) | `scope-boundary.md` CONFIRMED; decision logged; new work checked against scope |
| G-F2 | Bus factor = 1 | P2 | OPEN | P4 | Founder | [GAP_FIX_PLAN#G-F2](../planning/GAP_FIX_PLAN.md#g-f2--bus-factor--1) | Critical systems inventory; backup owner for live services; recovery drill completed |

## Versioning & Roadmap

| ID | Gap | Priority | Status | Target | Owner | Fix plan | Acceptance criteria |
|---|---|---:|---|---|---|---|---|
| VR-01 | `.github` version/release discipline not enforced | P1 | MITIGATING | P0 | Founder | [GAP_FIX_PLAN#VR-01](../planning/GAP_FIX_PLAN.md#vr-01--github-versionrelease-discipline-not-enforced) | `project.yaml` and `CHANGELOG.md` aligned (verified 2026-11-25); bump rule documented and followed on next release |
| VR-02 | No per-repo version audit | P2 | OPEN | P0/P1 | Founder/Maintainers | [GAP_FIX_PLAN#VR-02](../planning/GAP_FIX_PLAN.md#vr-02--no-per-repo-version-audit) | Version table filled with verified values or explicit UNKNOWN |
| VR-03 | Roadmap not mapped to gap closure | P1 | MITIGATING | P0 | Founder | [GAP_FIX_PLAN#VR-03](../planning/GAP_FIX_PLAN.md#vr-03--roadmap-not-mapped-to-gap-closure) | Every open gap mapped to milestone or explicit defer reason; maintain on changes |

---

## Gap-to-Milestone Summary

| Milestone | Focus | Gap IDs |
|---|---|---|
| P0 Governance Baseline | Docs, versions, scope, source-of-truth | G-O3, G-O4 (start), G-F1, VR-01, VR-02, VR-03 |
| P1 Trust & Security | Secrets, CI, licenses, permissions | G-T1, G-T2, G-T5 (runbooks), G-D4, G-O1 |
| P2 Data & Eval Foundation | Eval, benchmark, data quality, annotation | G-T3, G-D1, G-D2, G-D3, G-R1, G-R2 |
| P3 Product Alpha | MVP, contracts, offline, auth, deploy | G-T4, G-T5, G-T6, G-O2 |
| P4 Community & Research | Contributors, papers, provenance | G-C1, G-C2, G-R3, G-R4, G-F2 |
| P5 Public Beta / v1.0 | Sustainability, launch, governance maturity | G-B1, G-B2, G-O4 (complete) |

---

## Update Rules

- **Evidence required to close**: link commit/PR/audit/test run/doc section.
- **No silent status changes**: update `last_updated`, add note, and log in `docs/DOCUMENTATION_CHANGELOG.md` for meaningful changes.
- **New gap**: assign ID, add to this register, add plan in `GAP_FIX_PLAN.md`, map in `versions-and-roadmap.md`.
- **Stale gap**: if untouched for 30 days, review in weekly ops; mark BLOCKED with blocker or re-scope.
- **Cross-repo gaps**: record the owning repo and link to its issue/tracker when available.

## References

- [`../planning/GAP_FIX_PLAN.md`](../planning/GAP_FIX_PLAN.md) — detailed per-gap fix plans
- [`versions-and-roadmap.md`](versions-and-roadmap.md) — milestone targets and release checklist
- [`../research/gaps.md`](../research/gaps.md) — research-gap narrative
- [`02-strategic-roadmap.md`](02-strategic-roadmap.md) — strategic roadmap
- [`15-execution-plan.md`](15-execution-plan.md) — execution plan
- [`scope-boundary.md`](scope-boundary.md) — scope boundary draft
- [`../audits/04-security-audit.md`](../audits/04-security-audit.md) — security audit
