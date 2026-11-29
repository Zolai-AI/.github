---
title: "NVIDIA Integration API Model Evaluation — Zolai Language Tasks"
status: CONFIRMED
created: 2026-11-29
last_updated: 2026-11-29
owner: Research Lead
related:
  - docs/architecture/overview.md
  - docs/research/gaps.md
  - docs/planning/GAP_FIX_PLAN.md
  - zolai-wiki/README.md
---

# NVIDIA Integration API — Model Evaluation for Zolai Language Tasks

## Summary

All 30 models listed by `https://integrate.api.nvidia.com/v1/models` were probed at
`https://integrate.api.nvidia.com/v1/chat/completions` with 5 Zolai-specific questions,
tested both **without** Zolai knowledge context (base model only) and **with** ZVS 2018
knowledge context injected into the system prompt.

**Key finding:** 10 of 30 models are chat-capable. Of those, 3 already know Zolai
facts without context; 4 learn correctly when Zolai knowledge is provided; 3 are
unreliable (timeouts, empty responses, or persistent hallucinations).

## Test Environment

| Field | Value |
|---|---|
| API endpoint | `https://integrate.api.nvidia.com/v1` |
| Chat endpoint | `/v1/chat/completions` |
| Models endpoint | `/v1/models` |
| Date | 2026-11-29 |
| Key format | `nvapi-…` (masked in output) |
| Temperature | 0.1 |
| Max tokens | 300 |

## The 5 Test Questions

| # | Question | What it tests |
|---|---|---|
| Q1 | What is the basic word order of Zolai (Tedim) language? | SOV word order knowledge |
| Q2 | Is "God" spelled "pathian" or "pasian" in ZVS 2018? | ZVS 2018 orthography, forbidden→correct mapping |
| Q3 | Name all 4 tones of Zolai with descriptions. | Tone system (T1-T4) |
| Q4 | What does ergative marker `in` do? | Ergative-absolutive alignment |
| Q5 | How do you form a yes/no question in Zolai? | Question particle `hiam` |

## Zolai Knowledge Context (injected for "with knowledge" runs)

```
- Zolai (Tedim) is a tonal language with 4 tones: T1 High (ká), T2 Mid (kā), T3 Low (kà), T4 Falling (kâ)
- Word order: SOV (Subject-Object-Verb)
- Ergative: `in` marks transitive agent
- Negation: `kei` (all persons), `lo` (literary, standalone)
- Yes/no questions: `hiam`; Rhetorical: `diam`; Content: `bang hang` V S `hiam`
- Future: `ding`, neg: `kei ding`
- Pronouns: `a` (agreement before verb), `amah` (emphasis standalone)
- ZVS 2018 forbidden→correct: pathian→pasian (God), ram→gam (earth), fapa→tapa (life/son),
  bawipa→topa (Lord), siangpahrang→kumpipa (Savior), cu/cun→tua (that conj),
  suah→suahtakna (holiness), nunnak→nuntakna (life)
- Bible history: Rev. J. H. Cope translated Matthew in 1914, printed in Rangoon 1915 by BFBS
```

## Results by Model

### Tier 1 — Already knows Zolai (no context required)

| Model | Q1 | Q2 | Q3 | Q4 | Q5 | Verdict |
|---|---|---|---|---|---|---|
| `nemotron-3-nano-omni-30b-a3b-reasoning` | ✅ SOV | ✅ pasian | ✅ T1-T4 | ✅ transitive agent | ✅ hiam | **Use — already correct** |
| `nemotron-3.5-super-vl-120b-a12b` | ✅ SOV | ✅ pasian | ✅ T1-T4 | ✅ transitive agent | ✅ hiam | **Use — already correct** |
| `stepfun-ai/step-5-preview` | ✅ SOV | ✅ pasian | ✅ T1-T4 | ✅ transitive agent | ✅ hiam | **Use — already correct** |

### Tier 2 — Learns correctly from context (requires Zolai knowledge in prompt)

| Model | Without context | With context | Learns? | Verdict |
|---|---|---|---|---|
| `nemotron-3-ultra-550b-a55b` (550B) | ❌ Pathian, "Zolai doesn't exist" | ✅ All correct | **Yes — excellent** | Use with context only |
| `minimaxai/minimax-m3.1-flash` | ⚠️ Mostly correct | ✅ All correct | Yes | Use with context |
| `nemotron-3.5-bolt-e4b` | ❌ "God" is correct spelling | ✅ All correct | Yes | Use with context |
| `poolside/laguna-xs-2.1` | ⚠️ Confused with WoW Zolai | ✅ All correct | Yes | Use with context |

### Do Not Use

| Model | Issue | Verdict |
|---|---|---|
| `nvidia/ising-calibration-1.5-31b` | Wrong tones ("Neutral"), wrong question particle ("ma"), timeouts with context | **Avoid** |
| `nvidia/nemotron-3.5-lightning-30b-a3b` | Empty responses consistently | **Avoid** |

## Models That Are Not Chat-Capable (20)

These 20 models from the API listing do not support chat/completions (404, 422, 500, or timeout on chat endpoint):

Embedding/retrieval models: `embed-qa-4`, `nv-embedqa-mistral-7b-v2`, `nemotron-3.5-embed-1b`, `nemotron-3.5-embed-8b`, `nvclip`, `arctic-embed-l`

Guard/safety models: `llama-3.1-nemoguard-8b-topic-control`, `llama-3.1-nemotron-safety-guard-8b-v3`, `nemotron-3.5-content-safety`

Video/audio models: `ai-synthetic-video-detector`, `riva-translate-4b-instruct-v2`

Coding model: `starcoder2-15b`

PII extraction: `fastino/gliner2-pii`

Not found for account: `gemma-3-12b-it`, `gemma-3-4b-it`, `cosmos-reason2-8b`, `llama-3.2-nemoretriever-1b-vlm-embed-v1`, `llama-3.2-nv-embedqa-1b-v1`

Timeouts: `kimi-k3.1-pro`, `riva-translate-4b-instruct-v2`, `glm-5.3-flash`

## Recommendations

### For RAG / knowledge-grounded Zolai tasks (zolai-core, MCP, explorer)
Use **`nvidia/nemotron-3-ultra-550b-a55b`** with retrieved Zolai wiki context injected into the system prompt. It is the largest model (550B) and learns perfectly from provided context.

### For lightweight / fast Zolai QA (landing, simple queries)
Use **`nvidia/nemotron-3-nano-omni-30b-a3b-reasoning`** — it already knows Zolai facts and is 30B (faster and cheaper than 550B).

### For general capability with vision-language
Use **`nvidia/nemotron-3.5-super-vl-120b-a12b`** — 120B, currently active production model, correct on all Zolai questions.

### System prompt rule
Always include ZVS 2018 context in the system prompt, even for Tier 1 models, to guard against drift and ensure orthography consistency (`pasian` not `pathian`, `hiam` not `ma`, SOV not SVO).

## Open Issues

- 3 models timed out on chat evaluation (may succeed on retry or with shorter prompts)
- `mistralai/mistral-large-4-1t-a52b` timed out on 4 of 10 runs — unreliable for production
- No model was tested for long-context Zolai document processing (Bible corpus, grammar reference)
- No cost/rate-limit data collected from the API

## Related

- `docs/research/gaps.md` — RG-2 (evaluation coverage thin), RG-3 (benchmark baselines missing)
- `zolai-wiki/README.md` — ZVS 2018 grammar reference
- `zolai-wiki/grammar/tone_system.md` — 4-tone system reference
