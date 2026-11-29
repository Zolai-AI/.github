---
title: "Zolai AI — Versions & Roadmap"
description: "Org-wide versioning scheme, release milestones, and roadmap mapped to gap closure"
created: 2026-11-25
last_updated: 2026-11-25
status: DRAFT — NEEDS FOUNDER CONFIRMATION
owner: Founder / Project Lead
---

# Versions & Roadmap

> Single place to answer: **what version are we on, what ships next, and which gaps block each milestone?**
> This doc complements [`02-strategic-roadmap.md`](02-strategic-roadmap.md) (strategic horizon) and [`15-execution-plan.md`](15-execution-plan.md) (weekly execution).

## Status Legend

- **CONFIRMED** — decided and in effect
- **PROPOSED** — recommended here; needs founder confirmation
- **UNKNOWN** — not enough evidence to commit

---

## 1. Versioning Scheme

### 1.1 Org / `.github` meta-repo (this repo)

| Field | Value | Status |
|---|---|---|
| Scheme | Semantic Versioning (`MAJOR.MINOR.PATCH`) for docs/governance artifacts | PROPOSED |
| Current version | `2.0.0` (`CHANGELOG.md` and `project.yaml:version.current`) | CONFIRMED (verified 2026-11-25) |
| Version bump rule | MAJOR = governance/structure breaking change; MINOR = new docs/plans/policies; PATCH = fixes/clarifications | PROPOSED |
| Release discipline | Update both `CHANGELOG.md` and `project.yaml` on every tagged docs/governance release | PROPOSED |

**VR-01 (resolved 2026-11-25):** `project.yaml` and `CHANGELOG.md` both report `2.0.0`. Remaining gap is enforcing bump discipline and auditing per-repo versions (VR-02).

### 1.2 Per-repo product versions

Each repo owns its own version in its own manifest (`project.yaml`, `package.json`, `pyproject.toml`, `Cargo.toml`, etc.). This repo does **not** set their versions; it tracks them in the roadmap table below.

| Repo | Manifest source | Current version | Status |
|---|---|---:|---|
| `zolai-core` | `pyproject.toml` / `project.yaml` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-web` | `package.json` / `project.yaml` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-tauri` | `src-tauri/tauri.conf.json` / `project.yaml` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-datasets` | `project.yaml` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-training` | `project.yaml` / `pyproject.toml` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-wiki` | `project.yaml` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-mcp-server` | `package.json` / `wrangler.toml` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-landing` | `package.json` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-journey` | `package.json` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-explorer` | `package.json` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-ai-kit` | `package.json` | UNKNOWN — verify in repo | NEEDS VERIFICATION |
| `zolai-tts` | `project.yaml` / `pyproject.toml` | UNKNOWN — verify in repo | NEEDS VERIFICATION |

> **Action (VR-02):** Run a version audit across repos and fill this table. Record in `docs/audits/` or update here. Owner: Founder/Maintainers. Target: P0/P1.

### 1.3 Platform milestones (cross-repo)

Platform milestones are **planning labels**, not git tags in this repo. Each milestone has entry criteria, exit criteria, and blocking gaps.

| Milestone | Name | Target | Status | Theme |
|---|---|---:|---|---|
| **P0** | Governance Baseline | 2026-12-15 | PROPOSED | Docs, versioning, scope, gap plans, source-of-truth hygiene |
| **P1** | Trust & Security | 2026-12-31 | PROPOSED | Rotate secrets, CI green, AGPL compliance, permission letters sent |
| **P2** | Data & Eval Foundation | 2027-03-31 | PROPOSED | Eval coverage, ZolaiBench v0.1, dataset audit, data governance |
| **P3** | Product Alpha | 2027-06-30 | PROPOSED | 5-user web alpha, offline beta, core API stable, auth decision |
| **P4** | Community & Research | 2027-09-30 | PROPOSED | First contributor, annotation workflow, paper draft, benchmark public |
| **P5** | Public Beta / v1.0 | 2027-12-31 | PROPOSED | Public launch criteria met, sustainability path, v1.0 release |

Dates are **planning targets**, not commitments. Re-evaluate monthly in the master dashboard.

---

## 2. Roadmap (Gap-Mapped)

Each roadmap item lists the gap IDs it closes. Gap IDs come from [`gap-register.md`](gap-register.md) (G-T*, G-D*, G-R*, G-C*, G-B*, G-O*, G-F*) and [`../research/gaps.md`](../research/gaps.md) (RG-*).

### P0 — Governance Baseline (target 2026-12-15)

**Goal:** Every gap has a plan, versions are defined, scope is explicit, and docs are navigable.

| ID | Deliverable | Gaps closed / advanced | Owner | Acceptance criteria | Status |
|---|---|---|---|---|---|
| P0.1 | Versions & roadmap doc (this doc) | G-O (no explicit versioning) | Founder | Doc exists, linked from strategy README, project.yaml aligned | IN PROGRESS |
| P0.2 | Gap fix plan for every gap | All G-*/RG-* | Founder | Every gap has owner, next action, milestone, acceptance criteria | IN PROGRESS (drafted 2026-11-25) |
| P0.3 | Scope boundary confirmed | G-F "Scope boundary not explicit" | Founder | `scope-boundary.md` status CONFIRMED, decisions logged | OPEN |
| P0.4 | Source-of-truth audit | RG "Source-of-truth drift" | Founder | `docs/governance/source-of-truth.md` reviewed; stale/conflicting docs marked | OPEN |
| P0.5 | Documentation changelog discipline | G-O "Documentation fragmentation" | Founder | Every meaningful doc change logged in `docs/DOCUMENTATION_CHANGELOG.md` | MITIGATING |
| P0.6 | Version/release discipline | VR-01 | Founder | Bump rule documented; next release updates CHANGELOG + `project.yaml` + version history | MITIGATING |

### P1 — Trust & Security (target 2026-12-31)

**Goal:** No known P0 security exposure; CI is trustworthy; licensing is clean.

| ID | Deliverable | Gaps closed / advanced | Owner | Acceptance criteria | Status |
|---|---|---|---|---|---|
| P1.1 | Rotate exposed API keys + history audit | G-T "API keys exposed" | Founder | Keys rotated, history scanned, secret manager in use, incident logged | OPEN (P0) |
| P1.2 | CI green across active repos | G-T "Broken/flaky tests" regression guard | Maintainers | Required checks pass on main for core/web/landing/mcp | NEEDS VERIFICATION |
| P1.3 | AGPL/MIT compliance audit | G-O "AGPL/MIT scope confusion" | Founder | License inventory complete; repo LICENSE files match; README badges accurate | OPEN |
| P1.4 | Bible/dictionary permission letters sent | G-D "Bible & dictionary permission clarity" | Founder | Letters sent, responses tracked, usage matrix updated | OPEN |
| P1.5 | Security audit follow-through | RG "Security audit remediation" | Founder | All P0 items in `docs/audits/04-security-audit.md` checked or explicitly waived with rationale | OPEN |

### P2 — Data & Eval Foundation (target 2027-03-31)

**Goal:** Claims are measurable; data is auditable; evaluation is reproducible.

| ID | Deliverable | Gaps closed / advanced | Owner | Acceptance criteria | Status |
|---|---|---|---|---|---|
| P2.1 | Eval coverage expansion | G-T "Evaluation coverage thin", RG "Eval coverage thin" | Core maintainer | >=3 eval suites (retrieval, ngram, task) with baselines in CI or scheduled run | MITIGATING |
| P2.2 | ZolaiBench v0.1 | G-R "ZolaiBench not created" | Research lead | Public spec + dataset card + baseline results for tokenization/POS/morph | OPEN |
| P2.3 | Dataset audit + manifests | G-D "Datasets not fully audited" | Data lead | Every published dataset has manifest, license, provenance, split, checksum | MITIGATING |
| P2.4 | Data governance enforcement | G-D "Data governance enforcement" | Data lead | Validation pipeline blocks bad records; audit log covers mutations | MITIGATING |
| P2.5 | Annotation workflow MVP | G-D "Annotation/gold data pipeline missing" | Community/Data | Label Studio or equivalent workflow documented and runnable for one task | OPEN |
| P2.6 | Benchmark baseline report | G-R "Benchmark baselines missing" | Research lead | Reproducible baseline numbers published in `docs/research/` | OPEN |

### P3 — Product Alpha (target 2027-06-30)

**Goal:** A small number of real users can use Zolai AI end-to-end.

| ID | Deliverable | Gaps closed / advanced | Owner | Acceptance criteria | Status |
|---|---|---|---|---|---|
| P3.1 | Web app alpha (5 users) | G-T "MVP not launched" | Web lead | 5 users complete core flow; feedback logged; crash/error budget defined | OPEN |
| P3.2 | Core API stability contract | G-T "API contracts unstable" | Core lead | Versioned API contract, changelog, deprecation policy | MITIGATING |
| P3.3 | Offline beta (zolai-tauri) | G-T "Offline path incomplete" | Desktop lead | Installable beta with core offline lookup; known limitations documented | OPEN |
| P3.4 | Auth decision implemented | G-O "Auth decision pending" | Founder/Arch | ADR finalized; implementation matches ADR; guest/auth boundary tested | OPEN |
| P3.5 | Deployment parity docs | G-T "Deployment parity/prod path unclear" | DevOps | Single deploy runbook per service; env/secret checklist; rollback steps | OPEN |

### P4 — Community & Research (target 2027-09-30)

**Goal:** External people can contribute, and research claims are citable.

| ID | Deliverable | Gaps closed / advanced | Owner | Acceptance criteria | Status |
|---|---|---|---|---|---|
| P4.1 | First external contributor | G-C "Contributor onboarding friction" | Community | CONTRIBUTING tested by newcomer; first PR merged from external contributor | OPEN |
| P4.2 | Annotation/gold data pipeline | G-C "No active community" (partial) | Community/Data | Contributors can submit/review annotations with guidelines | OPEN |
| P4.3 | Research paper draft | G-R "No peer-reviewed publications" | Research lead | Draft with method, data, eval, ethics, limitations; internal review complete | OPEN |
| P4.4 | ZolaiBench public release | G-R "ZolaiBench not created" | Research lead | Versioned release with DOI/HF dataset card and baseline leaderboard | OPEN |
| P4.5 | Knowledge graph / provenance layer | G-R "Knowledge graph / provenance" | Core/Research | Provenance model defined; pilot on one dataset | OPEN |

### P5 — Public Beta / v1.0 (target 2027-12-31)

**Goal:** Public launch with evidence, governance, and a sustainability path.

| ID | Deliverable | Gaps closed / advanced | Owner | Acceptance criteria | Status |
|---|---|---|---|---|---|
| P5.1 | Public beta launch | G-B "No paying users / no revenue" (deferred), G-T MVP | Founder | Launch checklist complete; onboarding, support, telemetry, rollback ready | OPEN |
| P5.2 | Sustainability path | G-B "Sustainability plan undefined" | Founder | At least one funding/revenue/support path documented with owner and timeline | OPEN |
| P5.3 | Governance maturity | G-O "Decision records incomplete" | Founder | ADRs current; owner map; bus-factor mitigation; release process documented | OPEN |
| P5.4 | v1.0 release criteria | All | Maintainers | No open P0 gaps; security audit passed; eval baselines published; license clean | OPEN |

---

## 3. Gap-to-Milestone Map

Quick index: where each gap is scheduled.

| Gap area | Gap register IDs | Primary milestone | Secondary |
|---|---|---|---|
| API keys / secret hygiene | G-T "API keys exposed" | P1 | - |
| Broken/flaky tests | G-T "Broken / flaky tests" | P1 | P0 (guard) |
| Eval coverage thin | G-T, RG "Evaluation coverage thin" | P2 | P3 |
| ZolaiBench | G-R "ZolaiBench not created" | P2 | P4 |
| Dataset audit | G-D "Datasets not fully audited" | P2 | P1 |
| Annotation/gold pipeline | G-D "Annotation/gold data pipeline missing" | P2 | P4 |
| Data governance enforcement | G-D "Data governance enforcement" | P2 | P1 |
| Bible/dictionary permissions | G-D "Bible & dictionary permission clarity" | P1 | P2 |
| AGPL/MIT compliance | G-O "AGPL/MIT scope confusion" | P1 | P0 |
| Scope boundary | G-F "Scope boundary not explicit" | P0 | P1 |
| Version/release discipline | VR-01 | P0 | P1 |
| Source-of-truth drift | RG "Source-of-truth drift" | P0 | P1 |
| MVP not launched | G-T "MVP not launched" | P3 | P5 |
| Auth decision pending | G-O "Auth decision pending" | P3 | - |
| Deployment parity | G-T "Deployment parity/prod path unclear" | P3 | P1 |
| Contributor onboarding | G-C "Contributor onboarding friction" | P4 | P3 |
| No peer-reviewed publications | G-R "No peer-reviewed publications" | P4 | P5 |
| Sustainability | G-B "Sustainability plan undefined" | P5 | P4 |
| Bus factor | G-F "Bus factor = 1" | P4 | P5 |

> If a gap is missing from this map, add it to [`gap-register.md`](gap-register.md) first, then map it here.

---

## 4. Version / Release Checklist

Use this before tagging a release or declaring a milestone complete.

- [ ] Gap register updated (statuses, dates, evidence links)
- [ ] `CHANGELOG.md` updated
- [ ] `project.yaml` version updated
- [ ] `docs/DOCUMENTATION_CHANGELOG.md` updated
- [ ] Relevant audits/plans updated
- [ ] Security items reviewed (no new P0)
- [ ] License/provenance checked for any new data/code
- [ ] Links/cross-references validated
- [ ] Owner sign-off recorded

---

## 5. Review Cadence

| Cadence | What | Where |
|---|---|---|
| Weekly | Update milestone progress, gap statuses, blockers | `14-master-dashboard.md`, `gap-register.md` |
| Monthly | Re-evaluate milestone dates and scope | This doc + `02-strategic-roadmap.md` |
| Per release | Run release checklist | Section 4 |
| Quarterly | Roadmap reset / reprioritize | This doc + `15-execution-plan.md` |

---

## 6. Open Decisions

| Decision | Options | Owner | Due | Status |
|---|---|---|---|---|
| Confirm platform milestone dates | Accept P0-P5 targets or revise | Founder | 2026-12-01 | OPEN |
| Confirm versioning scheme for .github repo | Semver as proposed | Founder | 2026-12-01 | OPEN |
| Confirm per-repo version audit owner | Founder / maintainer | Founder | 2026-12-01 | OPEN |
| Confirm P5 public beta/v1.0 criteria | Draft criteria in §P5.4 | Founder | 2027-06-30 | OPEN |

---

## References

- [`gap-register.md`](gap-register.md) — canonical gap list
- [`../planning/GAP_FIX_PLAN.md`](../planning/GAP_FIX_PLAN.md) — per-gap fix plans
- [`02-strategic-roadmap.md`](02-strategic-roadmap.md) — strategic horizon
- [`15-execution-plan.md`](15-execution-plan.md) — execution cadence
- [`14-master-dashboard.md`](14-master-dashboard.md) — OKR dashboard
- [`../research/gaps.md`](../research/gaps.md) — research gaps
- [`../DOCUMENTATION_CHANGELOG.md`](../DOCUMENTATION_CHANGELOG.md) — doc change log
- [`../../CHANGELOG.md`](../../CHANGELOG.md) — repo changelog
- [`../../project.yaml`](../../project.yaml) — project identity/version
