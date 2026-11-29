---
title: "Zolai AI — Scope Boundary (Draft)"
description: "Explicit in-scope / out-of-scope boundaries to reduce founder overload and scope creep"
created: 2026-11-25
last_updated: 2026-11-25
status: DRAFT — NEEDS FOUNDER CONFIRMATION
owner: Founder
---

# Scope Boundary (Draft)

> **Status:** Draft for founder review. This document does not create new commitments; it makes existing implicit boundaries explicit so decisions can be made consistently. Confirm, edit, or reject each boundary before treating it as policy.

## Purpose

Close the founder/org gap "Scope boundary not explicit" by defining what Zolai-AI will actively pursue now, what it will defer, and what it will not do without an explicit decision.

## Current In-Scope (90-day / Stage 1)

- **Core language foundation:** Tedim/Zolai data quality, provenance, dictionary/corpus hygiene, evaluation baselines.
- **Canonical data layer:** `data/zolai.db` + governed ETL/promotion paths; no ad-hoc production data stores.
- **Developer-facing interfaces:** stable contracts, docs, and tooling that support the core language mission.
- **Research credibility:** reproducible benchmarks/evals, honest status reporting, citation/provenance discipline.
- **Community contribution path:** clear docs, contribution workflow, reviewable issues/PRs.

## Defer (Not Now, Unless Explicitly Approved)

- **New product surfaces** that do not improve Stage 1 quality, evaluation, or contributor path.
- **Large model training/fine-tuning** before data quality, license/provenance, and evaluation baselines are defensible.
- **Multi-language expansion** beyond work required to support the Tedim/Zolai core mission.
- **Commercial licensing program** before legal review, provenance confidence, and founder capacity.
- **Infrastructure complexity** (new services/vendors) unless it removes a measured blocker.

## Out of Scope (Until a Decision Record Exists)

- Accepting data with unknown or incompatible licensing into distributable/releasable datasets.
- Shipping claims that are not backed by verifiable evidence (tests, evals, audits, or citations).
- Unbounded "helpful" side projects that consume founder time without advancing the 90-day OKRs.
- Paid/partnership commitments without written scope, owner, and exit criteria.

## Decision Rule

Before taking on new work, answer:

1. **Mission fit:** Does it directly advance Tedim/Zolai preservation, quality, or credible access?
2. **Evidence:** Can we verify completion with a test, audit, eval, doc, or artifact?
3. **Capacity:** Does the founder have capacity this week without dropping a P0/P1 gap?
4. **Reversibility:** Can we stop or roll back safely if it fails?
5. **License/safety:** Does it introduce legal, data, or security risk?

If any answer is "no" or "unknown", create a decision record in `docs/strategy/decisions.md` before proceeding.

## Founder Confirmation Checklist

- [ ] Confirm in-scope priorities for the current 90-day window.
- [ ] Confirm defer list.
- [ ] Confirm out-of-scope boundaries.
- [ ] Assign an owner for enforcing scope decisions in weekly review.
- [ ] Link this document from weekly mentoring / planning cadence.

## Related

- [`gap-register.md`](gap-register.md) — Founder gap: "Scope boundary not explicit"
- [`mission-vision.md`](mission-vision.md)
- [`05-90-day-okr.md`](05-90-day-okr.md)
- [`15-execution-plan.md`](15-execution-plan.md)
- [`decisions.md`](decisions.md)
## Founder Confirmation Checklist

Before marking this document CONFIRMED:

- [ ] Founder reviewed IN / OUT / NOT NOW lists
- [ ] Any disputed item moved to the right section with rationale
- [ ] "Revisit when" triggers accepted or edited
- [ ] Decision logged in `decisions.md`
- [ ] `status` changed to `CONFIRMED` and `last_updated` set
- [ ] `gap-register.md` G-F1 updated with evidence

## Gap Coverage

This document directly addresses **G-F1 (Scope boundary not explicit)**. Related gaps: G-F2 (bus factor) benefits from explicit scope; G-O3 (source-of-truth drift) benefits from a single boundary doc; VR-03 (roadmap mapped to gaps) provides milestone context.

## References

- [`gap-register.md`](gap-register.md) — Founder gap: "Scope boundary not explicit"
- [`versions-and-roadmap.md`](versions-and-roadmap.md) — milestone/gap map
- [`../planning/GAP_FIX_PLAN.md`](../planning/GAP_FIX_PLAN.md) — per-gap fix plans
- [`mission-vision.md`](mission-vision.md)
- [`05-90-day-okr.md`](05-90-day-okr.md)
- [`15-execution-plan.md`](15-execution-plan.md)
- [`decisions.md`](decisions.md)
