---
title: "Zolai AI — Gap Fix Plan"
description: "Per-gap fix plans with owner, milestone, acceptance criteria, and verification steps"
created: 2026-11-25
last_updated: 2026-11-25
status: DRAFT — NEEDS FOUNDER CONFIRMATION
owner: Founder / Project Lead
---

# Gap Fix Plan

> Every gap gets a plan. This document turns [`../strategy/gap-register.md`](../strategy/gap-register.md) and [`../research/gaps.md`](../research/gaps.md) into actionable fix work.

## How to use

- **Gap ID**: stable identifier for cross-references. `G-T*` technical, `G-D*` data, `G-R*` research, `G-C*` community, `G-B*` business, `G-O*` org, `G-F*` founder, `RG-*` research-doc gaps, `VR-*` version/roadmap gaps.
- **Status**: `OPEN` | `MITIGATING` | `BLOCKED` | `CLOSED` | `NEEDS VERIFICATION`.
- **Do not mark CLOSED** without evidence (link to commit, PR, doc, audit, or test run).
- **Update cadence**: weekly in gap review; monthly in roadmap review.

## Priority rubric

| Priority | Meaning | Target response |
|---|---|---|
| P0 | Security/legal/data-loss/user-harm risk | Fix immediately or isolate |
| P1 | Blocks milestone or core trust | Schedule in current/next milestone |
| P2 | Important but not blocking | Schedule with explicit milestone |
| P3 | Nice-to-have / defer | Backlog with revisit date |

---

## P0 — Immediate

### G-T1 — API keys exposed in git history

| Field | Value |
|---|---|
| Priority | P0 |
| Status | OPEN |
| Milestone | P1 Trust & Security |
| Owner | Founder |
| Source | `gap-register.md` Technical; `docs/audits/04-security-audit.md` |
| Gap | API keys were exposed in git history; rotation and history audit are unconfirmed. |

**Fix plan**
1. Inventory all keys/tokens that may have been committed (API keys, deploy tokens, OAuth secrets).
2. Rotate/revoke every exposed credential at the provider.
3. Audit git history with secret scanner (gitleaks/trufflehog/git-secrets) across affected repos.
4. Remove secrets from history only if safe and coordinated; otherwise treat as compromised and rotate.
5. Move secrets to secret manager / CI secrets; update deployment docs.
6. Add pre-commit/CI secret scanning.

**Acceptance criteria**
- [ ] All exposed credentials rotated/revoked.
- [ ] History scan report stored in private ops notes or audit artifact.
- [ ] Secret manager/CI secrets documented.
- [ ] Pre-commit or CI secret scan enabled.
- [ ] `04-security-audit.md` P0 items checked with evidence.

**Verification**
- Secret scanner returns no active secrets in tracked history (or documented exception).
- Old keys fail authentication.

---

### G-O1 — AGPL/MIT scope confusion

| Field | Value |
|---|---|
| Priority | P0 |
| Status | OPEN |
| Milestone | P1 Trust & Security |
| Owner | Founder |
| Source | `gap-register.md` Organizational |
| Gap | License scope is confusing across repos/assets; risk of compliance drift. |

**Fix plan**
1. Build a license inventory for every repo and major asset (code, data, fonts, Bible texts, dictionaries, images).
2. Confirm AGPL vs MIT boundaries per repo; document why.
3. Ensure each repo has correct `LICENSE`, README badge, and metadata.
4. Add license/provenance check to release checklist.

**Acceptance criteria**
- [ ] License inventory complete and linked from governance docs.
- [ ] No repo has contradictory license claims.
- [ ] Data assets with special permissions have explicit usage notes.

**Verification**
- Spot-check repos: LICENSE file, package metadata, README badge agree.

---

## P1 — Current / Next Milestone

### G-T2 — Broken / flaky tests regression guard

| Field | Value |
|---|---|
| Priority | P1 |
| Status | NEEDS VERIFICATION (was CLOSED for a specific run) |
| Milestone | P1 Trust & Security |
| Owner | Maintainers |
| Source | `gap-register.md` Technical |
| Gap | Test suite was reported fixed, but full run timed out in-session; regression guard is needed. |

**Fix plan**
1. Run full `zolai-core` test suite in CI and capture artifact.
2. Establish required CI checks for active repos.
3. Add flaky-test triage label/process.
4. Record canonical test command and expected baseline in docs.

**Acceptance criteria**
- [ ] Latest full test run evidence linked.
- [ ] CI required check blocks regressions on main.
- [ ] Flaky tests documented or fixed.

---

### G-T3 — Evaluation coverage thin

| Field | Value |
|---|---|
| Priority | P1 |
| Status | MITIGATING |
| Milestone | P2 Data & Eval Foundation |
| Owner | Core/Research maintainer |
| Source | `gap-register.md` Technical; `research/gaps.md` RG-Eval |
| Gap | Eval exists (eval_v1, 110 cases) but coverage is thin across POS/morph/grammar/retrieval tasks. |

**Fix plan**
1. Define eval matrix: task, dataset, metric, baseline, threshold, owner.
2. Add POS/morph/grammar/retrieval eval suites incrementally.
3. Publish baseline report with reproducible commands.
4. Wire smoke eval into CI; full eval on schedule.

**Acceptance criteria**
- [x] Eval matrix doc exists — `docs/architecture/09-nvidia-model-evaluation.md` (commit 3f9dc9c, 2026-11-29).
- [x] >=3 task families covered with baselines — 5 Zolai task families (word order, ZVS 2018 orthography, 4 tones, ergative `in`, yes/no `hiam`) × 10 chat-capable NVIDIA models.
- [x] Reproducible command documented — `GET /v1/models` + `POST /v1/chat/completions` with/without ZVS 2018 context.

---

### G-T4 — API contracts unstable

| Field | Value |
|---|---|
| Priority | P1 |
| Status | MITIGATING |
| Milestone | P3 Product Alpha |
| Owner | Core lead |
| Source | `gap-register.md` Technical |
| Gap | API contracts change without stable versioning/deprecation policy. |

**Fix plan**
1. Inventory public API surfaces (core HTTP, MCP, ai-kit types).
2. Adopt contract-first change rule: schema/type change => changelog + version bump.
3. Add contract tests / snapshot tests.
4. Publish deprecation policy.

**Acceptance criteria**
- [ ] Public API inventory exists.
- [ ] Contract tests run in CI.
- [ ] Deprecation policy documented.

---

### G-T5 — Deployment parity / prod path unclear

| Field | Value |
|---|---|
| Priority | P1 |
| Status | OPEN |
| Milestone | P3 Product Alpha (docs by P1) |
| Owner | DevOps / Founder |
| Source | `gap-register.md` Technical |
| Gap | Local/dev/prod behavior and deployment steps are not consistently documented. |

**Fix plan**
1. Create per-service deploy runbook (landing, core, mcp, web, explorer).
2. Document env vars, secrets, health checks, rollback.
3. Add smoke-test checklist after deploy.
4. Validate runbooks by dry-run/review.

**Acceptance criteria**
- [ ] Runbook exists for every live service.
- [ ] Rollback steps documented.
- [ ] Env/secret checklist reviewed.

---

### G-D1 — Datasets not fully audited

| Field | Value |
|---|---|
| Priority | P1 |
| Status | MITIGATING |
| Milestone | P2 Data & Eval Foundation |
| Owner | Data lead |
| Source | `gap-register.md` Data |
| Gap | Not all datasets have complete manifest/license/provenance/split/checksum metadata. |

**Fix plan**
1. Create dataset audit checklist and inventory.
2. Audit each published dataset against checklist.
3. Add missing manifests/checksums/provenance.
4. Block publish without required metadata.

**Acceptance criteria**
- [ ] Inventory covers all published datasets.
- [ ] Every published dataset has manifest + license + provenance + checksum.
- [ ] Publish gate documented/enforced.

---

### G-D2 — Annotation / gold data pipeline missing

| Field | Value |
|---|---|
| Priority | P1 |
| Status | OPEN |
| Milestone | P2 Data & Eval Foundation |
| Owner | Data/Community |
| Source | `gap-register.md` Data; `research/gaps.md` |
| Gap | No reproducible human annotation/gold-data workflow. |

**Fix plan**
1. Pick one pilot task (POS or tokenization) and define annotation schema.
2. Select tool (Label Studio recommended in existing plans) and document setup.
3. Create annotation guidelines and QA/review loop.
4. Produce small gold set with inter-annotator agreement metric.

**Acceptance criteria**
- [ ] Pilot annotation guide exists.
- [ ] Tooling runs locally or in documented environment.
- [ ] First gold set published with quality metric.

---

### G-D3 — Data governance enforcement

| Field | Value |
|---|---|
| Priority | P1 |
| Status | MITIGATING |
| Milestone | P2 Data & Eval Foundation |
| Owner | Data lead |
| Source | `gap-register.md` Data |
| Gap | Governance rules exist in docs but enforcement is incomplete. |

**Fix plan**
1. Map governance rules to executable checks (schema, license, PII, provenance).
2. Add validation in ingest/build pipelines.
3. Add audit log for mutations/publishes.
4. Document exceptions and waiver process.

**Acceptance criteria**
- [ ] Rule-to-check matrix exists.
- [ ] Validation blocks non-compliant records.
- [ ] Audit log queryable for published datasets.

---

### G-D4 — Bible & dictionary permission clarity

| Field | Value |
|---|---|
| Priority | P1 |
| Status | OPEN |
| Milestone | P1 Trust & Security |
| Owner | Founder |
| Source | `gap-register.md` Data |
| Gap | Permission letters drafted but not sent/confirmed; usage rights remain ambiguous. |

**Fix plan**
1. Finalize permission letter targets and required rights.
2. Send letters and track responses in a private log.
3. Update usage matrix per asset: allowed, restricted, pending, denied.
4. Gate publication/training on permission status.

**Acceptance criteria**
- [ ] Letters sent to all identified rights holders.
- [ ] Response tracker exists.
- [ ] Public docs avoid overclaiming rights.

---

### G-R1 — ZolaiBench not created

| Field | Value |
|---|---|
| Priority | P1 |
| Status | OPEN |
| Milestone | P2 Data & Eval Foundation / P4 public |
| Owner | Research lead |
| Source | `gap-register.md` Research; `research/gaps.md` |
| Gap | No standard public benchmark suite for Zolai/Tedim NLP tasks. |

**Fix plan**
1. Define v0.1 scope: tokenization, POS, morphology (small, high-quality).
2. Create dataset card, schema, splits, license, and evaluation script.
3. Run baselines and publish report.
4. Version as `zolai-bench@0.1`.

**Acceptance criteria**
- [ ] Benchmark spec + data card published.
- [ ] Reproducible baseline run documented.
- [ ] Versioned release artifact exists.

---

### G-R2 — Benchmark baselines missing

| Field | Value |
|---|---|
| Priority | P1 |
| Status | OPEN |
| Milestone | P2 Data & Eval Foundation |
| Owner | Research lead |
| Source | `gap-register.md` Research |
| Gap | No reproducible baseline numbers for key tasks/models. |

**Fix plan**
1. Select baseline models/methods per task.
2. Fix eval datasets and metrics.
3. Run and publish baseline table with date, commit, environment.
4. Add regression threshold for major regressions.

**Acceptance criteria**
- [x] Baseline report published — `docs/architecture/09-nvidia-model-evaluation.md` (commit 3f9dc9c, 2026-11-29).
- [x] Results include commit/env/date — commit 3f9dc9c, env integrate.api.nvidia.com/v1, date 2026-11-29.
- [x] At least one baseline per priority task — 10 models × 5 tasks, with and without knowledge context.

---

### G-O2 — Auth decision pending

| Field | Value |
|---|---|
| Priority | P1 |
| Status | OPEN |
| Milestone | P3 Product Alpha |
| Owner | Founder / Architect |
| Source | `gap-register.md` Organizational |
| Gap | Auth model/guest boundary not finalized; blocks product and security decisions. |

**Fix plan**
1. Write ADR with options (guest-only, optional account, required account, hybrid).
2. Evaluate against privacy, abuse, cost, UX, and offline needs.
3. Decide and record in `docs/strategy/decisions.md`.
4. Implement minimum viable auth boundary and tests.

**Acceptance criteria**
- [ ] ADR accepted.
- [ ] Decision reflected in web/core/tauri plans.
- [ ] Auth boundary tests exist.

---

### G-O3 — Documentation fragmentation / source-of-truth drift

| Field | Value |
|---|---|
| Priority | P1 |
| Status | MITIGATING |
| Milestone | P0 Governance Baseline |
| Owner | Founder |
| Source | `gap-register.md` Organizational; `research/gaps.md` |
| Gap | Docs exist across many places; canonical status can drift. |

**Fix plan**
1. Audit `docs/governance/source-of-truth.md` against current docs.
2. Mark stale docs as HISTORICAL or update them.
3. Ensure strategy README and docs README point to canonical docs.
4. Add doc-change entry to `DOCUMENTATION_CHANGELOG.md` for every meaningful change.

**Acceptance criteria**
- [ ] Source-of-truth map reviewed.
- [ ] No active doc points to deprecated canonical path without note.
- [ ] Strategy/docs indexes updated.

---

### G-F1 — Scope boundary not explicit

| Field | Value |
|---|---|
| Priority | P1 |
| Status | OPEN (draft exists) |
| Milestone | P0 Governance Baseline |
| Owner | Founder |
| Source | `gap-register.md` Founder; `docs/strategy/scope-boundary.md` |
| Gap | Scope boundary draft exists but not founder-confirmed. |

**Fix plan**
1. Review `docs/strategy/scope-boundary.md` with founder.
2. Mark in-scope/out-of-scope decisions as CONFIRMED.
3. Add "not now" list and escalation rule for new requests.
4. Link from OKR/dashboard and gap register.

**Acceptance criteria**
- [ ] Scope boundary status CONFIRMED.
- [ ] Decision recorded in decisions log.
- [ ] New work can be checked against scope.

---

## P2 — Scheduled

### G-T6 — MVP not launched

| Field | Value |
|---|---|
| Priority | P2 |
| Status | OPEN |
| Milestone | P3 Product Alpha |
| Owner | Product/Web lead |
| Source | `gap-register.md` Technical |
| Gap | No end-user MVP launched for feedback loop. |

**Fix plan**
1. Define MVP scope (minimum flow, target user, success metric).
2. Cut non-essential features.
3. Run private alpha with 5 users.
4. Collect feedback and triage into backlog.

**Acceptance criteria**
- [ ] MVP scope doc approved.
- [ ] 5-user alpha completed.
- [ ] Feedback issues filed.

---

### G-C1 — Contributor onboarding friction

| Field | Value |
|---|---|
| Priority | P2 |
| Status | OPEN |
| Milestone | P4 Community & Research |
| Owner | Community maintainer |
| Source | `gap-register.md` Community |
| Gap | New contributors lack a smooth, tested path to first contribution. |

**Fix plan**
1. Create "good first issue" labels and curated list.
2. Test CONTRIBUTING from clean clone.
3. Add dev setup, test, PR checklist, and codeowners/contact.
4. Pair with one external contributor for dry run.

**Acceptance criteria**
- [ ] CONTRIBUTING passes clean-clone test.
- [ ] >=5 good first issues labeled.
- [ ] First external PR merged.

---

### G-C2 — No active community

| Field | Value |
|---|---|
| Priority | P2 |
| Status | OPEN |
| Milestone | P4 Community & Research |
| Owner | Founder / Community |
| Source | `gap-register.md` Community |
| Gap | No sustained contributor/community loop. |

**Fix plan**
1. Define community channel and moderation expectations.
2. Publish contribution areas (data, docs, eval, code).
3. Run monthly community update.
4. Recognize contributors in release notes.

**Acceptance criteria**
- [ ] Community channel documented.
- [ ] Monthly update cadence started.
- [ ] >=3 external contributors engaged.

---

### G-R3 — No peer-reviewed publications

| Field | Value |
|---|---|
| Priority | P2 |
| Status | OPEN |
| Milestone | P4 Community & Research |
| Owner | Research lead |
| Source | `gap-register.md` Research |
| Gap | No peer-reviewed paper/report validating approach and results. |

**Fix plan**
1. Select venue (workshop/preprint first).
2. Draft paper outline: data, method, eval, ethics, limitations.
3. Gather reproducible results and artifacts.
4. Internal review, then submit.

**Acceptance criteria**
- [ ] Draft complete.
- [ ] Reproducible artifacts linked.
- [ ] Submission/preprint posted.

---

### G-R4 — Knowledge graph / provenance layer

| Field | Value |
|---|---|
| Priority | P2 |
| Status | OPEN |
| Milestone | P4 Community & Research |
| Owner | Core/Research |
| Source | `gap-register.md` Research |
| Gap | Provenance/knowledge graph model not implemented. |

**Fix plan**
1. Define provenance requirements and minimal schema.
2. Pilot on one dataset/source family.
3. Add provenance fields to ingest/output.
4. Evaluate query/usefulness.

**Acceptance criteria**
- [ ] Provenance schema documented.
- [ ] Pilot dataset has end-to-end provenance.
- [ ] Query/demo exists.

---

### G-B1 — Sustainability plan undefined

| Field | Value |
|---|---|
| Priority | P2 |
| Status | OPEN |
| Milestone | P5 Public Beta / v1.0 |
| Owner | Founder |
| Source | `gap-register.md` Business |
| Gap | No clear sustainability/funding path. |

**Fix plan**
1. List plausible paths: grants, sponsorship, services, hosted product, donations.
2. Evaluate against mission/license/community constraints.
3. Pick 1-2 near-term paths and 1 long-term path.
4. Create 12-month sustainability roadmap.

**Acceptance criteria**
- [ ] Sustainability options doc approved.
- [ ] At least one active funding/support application or channel.

---

### G-B2 — No paying users / no revenue

| Field | Value |
|---|---|
| Priority | P3 (deferred until product/mission fit clearer) |
| Status | OPEN |
| Milestone | P5 Public Beta / v1.0 |
| Owner | Founder |
| Source | `gap-register.md` Business |
| Gap | No revenue path validated. |

**Fix plan**
1. Do not optimize for revenue before MVP/alpha signal.
2. Identify mission-aligned value propositions.
3. Test willingness-to-support (donation/sponsor/grant/pilot) after P3.
4. Keep community trust and license commitments explicit.

**Acceptance criteria**
- [ ] Revenue/support hypothesis documented.
- [ ] At least one pilot/support experiment run after P3.

---

### G-O4 — Decision records incomplete

| Field | Value |
|---|---|
| Priority | P2 |
| Status | OPEN |
| Milestone | P5 Public Beta / v1.0 (start in P0) |
| Owner | Founder |
| Source | `gap-register.md` Organizational |
| Gap | Important decisions are scattered or undocumented. |

**Fix plan**
1. Use `docs/strategy/decisions.md` as decision log.
2. Add ADR template for major technical/org decisions.
3. Backfill key decisions (auth, license, versioning, scope).
4. Require decision record for milestone-changing choices.

**Acceptance criteria**
- [ ] Decision log updated.
- [ ] Key backfilled ADRs exist.
- [ ] New major decisions get records.

---

### G-F2 — Bus factor = 1

| Field | Value |
|---|---|
| Priority | P2 |
| Status | OPEN |
| Milestone | P4 Community & Research |
| Owner | Founder |
| Source | `gap-register.md` Founder |
| Gap | Critical knowledge and permissions concentrated in one person. |

**Fix plan**
1. Document critical systems, credentials owners, and recovery paths.
2. Create maintainer onboarding checklist.
3. Add at least one backup maintainer for critical repos/services.
4. Automate/reprovision infra where possible.

**Acceptance criteria**
- [ ] Critical systems inventory exists.
- [ ] Backup owner assigned for live services.
- [ ] Recovery/runbook drill completed.

---

## Research Gaps (docs/research/gaps.md)

### RG-1 — Broken/flaky test suite (historical) / verification

| Field | Value |
|---|---|
| Priority | P1 |
| Status | NEEDS VERIFICATION |
| Milestone | P1 |
| Owner | Maintainers |
| Source | `docs/research/gaps.md` |

**Fix plan**: Same as G-T2. Keep this row until a current CI run is linked.

**Acceptance criteria**: CI artifact or log linked; date and commit recorded.

---

### RG-2 — Evaluation coverage thin

| Field | Value |
|---|---|
| Priority | P1 |
| Status | MITIGATING |
| Milestone | P2 |
| Owner | Core/Research |

**Fix plan**: Same as G-T3 / G-R2. Track eval matrix and baseline report.

---

### RG-3 — Benchmark baselines missing

| Field | Value |
|---|---|
| Priority | P1 |
| Status | OPEN |
| Milestone | P2 |
| Owner | Research |

**Fix plan**: Same as G-R2.

---

### RG-4 — Source-of-truth drift

| Field | Value |
|---|---|
| Priority | P1 |
| Status | MITIGATING |
| Milestone | P0 |
| Owner | Founder |

**Fix plan**: Same as G-O3.

---

### RG-5 — ZolaiBench not created

| Field | Value |
|---|---|
| Priority | P1 |
| Status | OPEN |
| Milestone | P2/P4 |
| Owner | Research |

**Fix plan**: Same as G-R1.

---

## Version / Roadmap Gaps

### VR-01 — `.github` version/release discipline not enforced

| Field | Value |
|---|---|
| Priority | P1 |
| Status | MITIGATING |
| Milestone | P0 Governance Baseline |
| Owner | Founder |
| Source | `project.yaml`, `CHANGELOG.md`, `docs/strategy/versions-and-roadmap.md` |

**Fix plan**
1. ~~Decide canonical version for `.github` repo.~~ Verified 2026-11-25: both `project.yaml:version.current` and `CHANGELOG.md` report `2.0.0`.
2. Document bump rule in `versions-and-roadmap.md`. (Done in draft)
3. On every docs/governance release, update `CHANGELOG.md`, `project.yaml:version.current`, and `generated.version_history`.
4. Add release checklist enforcement to monthly review.

**Acceptance criteria**
- [x] `project.yaml` and `CHANGELOG.md` agree (verified 2026-11-25).
- [ ] Version bump rule documented and confirmed by founder.
- [ ] Next release follows the checklist.

---

### VR-02 — No per-repo version audit

| Field | Value |
|---|---|
| Priority | P2 |
| Status | OPEN |
| Milestone | P0/P1 |
| Owner | Founder / Maintainers |

**Fix plan**
1. Collect version from each repo manifest.
2. Record in `versions-and-roadmap.md`.
3. Add to monthly review.

**Acceptance criteria**
- [ ] Version table filled with verified values or explicit UNKNOWN.

---

### VR-03 — Roadmap not mapped to gap closure

| Field | Value |
|---|---|
| Priority | P1 |
| Status | MITIGATING |
| Milestone | P0 Governance Baseline |
| Owner | Founder |

**Fix plan**
1. Maintain `versions-and-roadmap.md` gap-to-milestone map.
2. Update gap register when milestone changes.
3. Review in monthly roadmap reset.

**Acceptance criteria**
- [ ] Every open gap has a milestone or explicit defer reason.

---

## Maintenance

- When a gap changes status, update: `gap-register.md`, this file, and `versions-and-roadmap.md` if milestone mapping changes.
- When a gap is closed, add evidence and date.
- When a new gap is found, add it here first or in the same PR as the gap-register entry.
- Do not delete historical gaps; mark CLOSED with evidence.
