# Zolai-AI Workspace (Monorepo Root)

This is the **workspace root** for the [Zolai-AI](https://github.com/Zolai-AI) org.
It contains independent repos. Do NOT scan or load files from all subprojects at once —
that causes heavy disk I/O and memory usage.

## Working in this workspace

- **Scope your work to a single repository.** Open the repo directory directly when possible.
- **Do not glob across `**/` from this root** — it matches thousands of files (wiki, data, node_modules).
- Use the specific repo's own `AGENTS.md` and `context/` folder for project guidance.
- The org profile + community files live at root (this repo IS the `.github` org profile repo).
- **Use `bun`** as the package manager for all JS/TS repos.

## Repos (14)

| Repo | Path | Purpose |
|------|------|---------|
| `.github` | `.` (root) | Org profile + community files + workflows (this repo) |
| `zolai-core` | `zolai-core/` | Python toolkit + RAG Knowledge Brain |
| `zolai-web` | `zolai-web/` | Learner platform (Next.js + Hono + Prisma) |
| `zolai-tauri` | `zolai-tauri/` | Offline desktop app (Tauri 2) |
| `zolai-datasets` | `zolai-datasets/` | Bilingual corpora & datasets (HF/Kaggle) |
| `zolai-training` | `zolai-training/` | LoRA/QLoRA fine-tuning + GGUF export |
| `zolai-wiki` | `zolai-wiki/` | Knowledge base (grammar, vocab, curriculum) |
| `zolai-ai.github.io` | `zolai-ai.github.io/` | GitHub Pages org site |
| `zolai-mcp-server` | `zolai-mcp-server/` | Legacy MCP wrapper (Cloudflare Worker) — the live MCP server is a route inside `zolai-core` |
| `zolai-landing` | `zolai-landing/` | Org landing page for zolai.space (React + Vite + Three.js) |
| `zolai-journey` | `zolai-journey/` | Cinematic history timeline at journey.zolai.space (React + Vite + Framer Motion) |
| `zolai-explorer` | `zolai-explorer/` | Studio workbench for the zolai-core API at studio.zolai.space (React + Vite + shadcn/ui) |
| `zolai-tts` | `zolai-tts/` | Text-to-speech research and tooling (separate git repo, ignored by root) |
| `zolai-ai-kit` | `zolai-ai-kit/` | Shared TS client/types (`@zolai/ai-kit`) — linked into zolai-explorer (ADR-020, local-only) |

## Live URLs

| Service | URL | Status |
|---------|-----|--------|
| Landing page | https://zolai.space/ | ✅ LIVE |
| MCP server | https://mcp.zolai.space/mcp | ✅ LIVE |
| Studio workbench | https://studio.zolai.space/ | ✅ LIVE |

## Ecosystem Architecture

```
zolai-wiki (knowledge) → zolai-core (RAG ingest/retrieve/ngram) → zolai-web + zolai-tauri
/data (4GB shared) → zolai-datasets (build/publish) → zolai-training (LoRA/QLoRA)
zolai-core (/api/v1/mcp, OAuth 2.1) → mcp.zolai.space (nginx) → ChatGPT, Gemini, Claude, Cursor, VS Code (MCP protocol)
zolai-landing → Cloudflare Pages → zolai.space (org landing page)
zolai-journey → Cloudflare Pages → journey.zolai.space (cinematic history timeline)
zolai-explorer → studio.zolai.space (API studio workbench)
```

## Data Layer Standard (every repo, every session)

**No personal paths.** Never hardcode `/home/<user>/…` (or a specific username) in
code, scripts, tests, docs, commit messages, or generated reports — a public repo
that names one developer's home directory is both unrunnable elsewhere and a
privacy leak. Use, and define the variable near first use:

| Placeholder | Means | Resolve with |
|---|---|---|
| `$ZOLAI_WORKSPACE` | the `zolai-ai/` checkout root (holds the shared `data/`) | `Path(__file__).resolve().parents[N]`, or `ZOLAI_DATA_ROOT` / `${ZOLAI_ROOT:-../..}` |
| `$ZOLAI_PROJECTS` | the parent `Projects/` dir | `WORKSPACE_ROOT.parent` |
| `$ZOLAI_BACKUPS` | scratch backup staging, outside the repo | `ZOLAI_BACKUP_DIR` env |
| `~` / `$HOME` | a user's own home (dotfiles, `~/.local/bin`) | `Path.home()`, `os.path.expanduser` |

Binaries come from `PATH` (`command -v kaggle`), not `~/.local/bin`. Test fixtures
use obviously synthetic paths (`/srv/model-store/…`, `/workspace`) rather than
resembling a real machine. Exception: leak-**detection** patterns in the audit
skills legitimately quote the string they search for.

**Storage is selected by configuration, never by code.** SQLite is the local/dev
and offline default; PostgreSQL is the server default. Switching engines must
not require editing source.

**Builders must not target the shared database.** Scripts that `CREATE TABLE` their
own schema (`entries`, `stems`, `*_enhanced`, `pos_gold`) and then
`os.remove(DB_PATH)` to rebuild it must point at a *scratch* file —
`db_path(name="dictionary/db/…")` — never at `data/zolai.db`, whose schema is owned
by `zolai-core` and which holds the platform's 132 tables. `zolai-datasets/scripts/db.py`
enforces this with `assert_rebuildable()`, which refuses the core path unless
`ZOLAI_ALLOW_CORE_REBUILD=1` is set. Audit the whole repo with
`python3 scripts/audit_core_schema.py --strict` (bad columns, missing tables,
omitted NOT NULL columns, new tables in the core store).

| Repo | Data layer | Engine switch |
|------|-----------|---------------|
| `zolai-core` | SQLAlchemy `DatabaseManager` + Prisma schema of record (`prisma/schema.prisma`) | `ZOLAI_POSTGRES_URL` / `ZOLAI_PG_URL` set → Postgres; unset → SQLite |
| `zolai-web` | Prisma (`provider = "postgresql"`) + `@prisma/adapter-pg` | `prisma/schema.prisma` + `DATABASE_URL` |
| `zolai-tts` | `src/zolai_tts/db/drivers.py` (`Driver` protocol) | `ZOLAI_TTS_DB_URL` (`sqlite:///…` \| `postgresql://…`) |
| `zolai-datasets` | `scripts/db.py` (drop-in `sqlite3.connect` replacement) | `ZOLAI_DB_URL` (`sqlite:///…` \| `postgresql://…`) |
| `zolai-tauri` | Rust: `rusqlite` (bundled, embedded offline store). Python: `src-tauri/db/drivers.py` | `ZOLAI_DB_URL` / `--db-url` (server-mode migration) |
| `zolai-explorer` / `zolai-landing` / `zolai-journey` | No direct DB — API/static | n/a |

**Shared portability rules** (so one SQL string runs on both engines):
placeholders written `?` (translated to `%s` for Postgres); booleans as
`INTEGER` 0/1; timestamps as ISO-8601 UTC `TEXT` — never `strftime()`,
`datetime('now')`, or `CURRENT_TIMESTAMP`; JSON as `TEXT` (no `jsonb` /
JSON1); upserts via `INSERT … ON CONFLICT (…) DO UPDATE SET …`; only
`substr()` / `COALESCE` / aggregates as SQL expressions; SQLite `PRAGMA`s
applied on the SQLite path only. Where a statement genuinely needs a
SQLite-only feature (FTS5, virtual tables, `PRAGMA` inspection), keep it on the
SQLite path with an explicit `# sqlite-only` comment instead of half-porting it.

**Prisma policy:** use Prisma where the repo is TypeScript (schema of record,
`prisma migrate`, typed `PrismaClient`). Python repos keep SQLAlchemy as the
runtime ORM and mirror the schema in `prisma/schema.prisma` — they do **not**
dependency-invert onto a JS client.

## Frontend Data Layer Standard (every React repo)

**No raw `fetch()` in components.** Client code goes through TanStack React
Query hooks over a feature transport module:

- **`zolai-web`** — routes mounted in `app/api/[[...route]]/route.ts` are typed
  via the Hono RPC client (`hc<AppType>` from `lib/api/client.ts`):
  `client.api.zolai.$get()`. Non-Hono/edge-proxied endpoints go through
  `lib/api/http.ts` (`apiJson`). Transports live in `features/<area>/api/`,
  hooks in `features/<area>/hooks/`.
- **`zolai-explorer`** — one source of truth per concern: endpoints in
  `src/lib/endpoints.ts`, one TanStack hook per endpoint in
  `src/features/<area>/api.ts`, shared client primitives from `@zolai/ai-kit`.
- **`zolai-tts` (web)** — hooks in `web/src/hooks/use-api.ts` over the thin
  `web/src/lib/api.ts` transport.
- **`zolai-landing`** — `useGitHubRepos` wraps the GitHub call in `useQuery`.

Server-side code (Hono routers, route handlers) may call external APIs with
`fetch` directly. SSE/streaming keeps a raw `fetch` for the `ReadableStream`
reader, but only inside a transport module (e.g.
`features/zolai/lib/stream.ts`) consumed from a `useMutation` — never inline in
a component. Every repo with React Query needs a `QueryClientProvider` at the
app root.

## Tool scoping

Ignore files at this root (`.ignore`, `.cursorignore`, `.gitignore`) exclude heavy subtrees
from search, watchers, and indexing. Respect them — do not override with `--no-ignore`.

When a task spans multiple repos, read each repo's `AGENTS.md` individually rather than globbing from here.

## Secret Hygiene (canonical rules — every repo, every session)

Prevention only. These are structural rules, not advice:

1. **Never write a real secret** into any tracked file, commit message, test fixture, doc,
   comment, log line, error string, or screenshot. **Commit messages are scanned too.**
2. **"Untracked" must be verified, not assumed from `.gitignore`:** run
   `git ls-files | grep -iE '(^|/)\.env($|\.)'` — `git ls-files` is the authority; an
   ignore rule does NOT untrack an already-tracked file.
3. **Tracked files carry placeholders only:** `${GEMINI_API_KEY}`, `os.getenv("SMTP_PASS")`,
   `process.env.VITE_API_BASE` — never a value. Doc examples use unmistakable fakes
   (`sk-aaaa…`).
4. **Pre-commit check (before every commit):** scan the staged diff, e.g.
   `git diff --cached -U0 | grep -inE '(sk-[A-Za-z0-9]{8,}|AKIA[0-9A-Z]{12}|ghp_[A-Za-z0-9]{30,}|AIza[0-9A-Za-z_-]{30,}|xox[baprs]-|BEGIN [A-Z ]*PRIVATE KEY|[Aa][Pp][Ii][_-]?[Kk][Ee][Yy].{0,3}[=:])'`
   — full procedure in `context/code-standards.md` § Secret Hygiene.
5. **If a secret was committed: rotate FIRST, then purge history. Never purge without
   rotating** — once pushed, the value is already public; purging hides the evidence,
   rotation kills it.
6. **Mask everything you print:** first 6 + last 4 (`sk-aaaa…1234`) or a sha256 prefix. A
   report that reproduces a secret is itself a leak.

Layers: this block is always-on. Loadable checklist: the `secret-hygiene` skill.
Read-only scan gate: the `secret-scan` subagent (07-security). Operational detail:
`context/code-standards.md` § Secret Hygiene. Repo-specific notes live only in each
repo's `AGENTS.md` — do not duplicate this block per repo.

## Learned user preferences

- Use **free models only** for OpenCode (e.g. `mimo-v2.5-free`, `opencode/x-preview-f-free`); keep the free-model fallback chain intact.
- Name **Cursor** and **OpenCode** as first-class tools in docs and attribution (different model rules: Cursor pool/Auto vs OpenCode free chain).
- RAG/embeddings-first — do **not** raw fine-tune; AIs consume Zolai knowledge as injected context.
- Language ground truth: ZVS 2018 orthography, SOV, ergative `in`.
- Read **`docs/context/project-context.md`** first for org-wide strategy context; then the six-file `context/*.md` set, the repo `AGENTS.md`, and README as needed — not the whole tree.
- Canonical docs map: `docs/governance/source-of-truth.md`. Local/gitignored: `docs/prompts/` (master restructuring prompt) and `docs/private/`.
- **Cursor models:** prefer role table in `docs/context/model-routing.md`; on usage limits use **Auto**, then task-fit alternates — never block the task on one model.
- **Use `bun`** (not npm/yarn) for all JS/TS repos.
- MCP server: served **by zolai-core** at `https://mcp.zolai.space/mcp` (and `api.zolai.space/mcp`) — 39 tiered tools (8 public / 31 member / 39 admin), OAuth 2.1 (RFC 9728 + 8414 + 7591, PKCE, DCR), two-way: read tools + contribution/write-back tools. `zolai-mcp-server` (Worker) is legacy.

## Learned Workspace Facts

- Orchestra lives in **pcore-orchestra** at `~/Documents/Project/pcore/pcore-orchestra` on this
  machine (checkout location is machine-local; installs into `~/.cursor` / OpenCode).
- If Cursor Task rejects `orchestra-*` subagent types, run the loop via **conductor fallback** (parent runs phases) — do not stop the loop.
- While orchestra is active or the user said **continue until finish**, do **not** pause with Done/Next choice menus — chain phases and handoff goals until the goal is finished or the user says stop.

---

## Org Profile (formerly `.github/` repo)

This workspace doubles as the **public org profile** repository for [Zolai-AI](https://github.com/Zolai-AI).
Its `profile/README.md` renders on the org Overview page.

### Contents
- `profile/README.md` — org profile (landing page on GitHub)
- `logo.png` / `og.png` — brand assets (original website logo)
- `CONTRIBUTING.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`, `SUPPORT.md`, `FUNDING.yml` — community health

### Role in the org
Profile repo + community standards. No application code, no API, no tests.

## Zolai Orchestra Agents (OpenCode CLI)

Five zolai-specific orchestra agents are installed for full OpenCode CLI
operation across coding, docs, and learning. They live in
`~/.config/opencode/agents/` and are mirrored in `.opencode/agents/` at the
workspace root.

| Agent | File | Role |
|-------|------|------|
| `zolai-conductor` | `zolai-conductor.md` | Master coordinator — runs plan → implement → verify → review automatically |
| `zolai-planner` | `zolai-planner.md` | Phase 1: creates concrete plans with file paths, commands, acceptance criteria |
| `zolai-implementer` | `zolai-implementer.md` | Phase 2: implements changes per plan, commits per repo |
| `zolai-verifier` | `zolai-verifier.md` | Phase 3: runs lint, tests, typecheck; confirms no secrets/personal paths |
| `zolai-reviewer` | `zolai-reviewer.md` | Phase 4: final quality review, correctness, architecture invariants |

### Usage

Invoke any agent via the OpenCode `subagent` tool:

```js
subagent({
  agent: "zolai-conductor",
  description: "Implement feature X across zolai-core and zolai-web",
  prompt: "Goal: <your goal here>"
})
```

Or use the conductor to auto-run the full loop:

```js
subagent({
  agent: "zolai-conductor",
  description: "Auto-run orchestra loop",
  prompt: "Goal: <your goal> — run all phases automatically and report the final result"
})
```

The conductor spawns planner → implementer → verifier → reviewer in sequence,
looping back to implementer on verification failure (max 3 fix loops).

### Full Tool Access

All zolai orchestra agents have full permission to call every OpenCode tool:
`subagent`, `bash`, `webfetch`, `websearch`, `glob`, `grep`, `read`, `shell`,
`execute`, `skill`, `generate_image`, `generate_video`, `question`. No tool
restrictions — they can fully operate the OpenCode CLI with zolai workspace
settings.

### Repo Scoping

- Work in ONE repo at a time; never glob across `**/` from root
- Read the target repo's `AGENTS.md` + `context/` six-file set first
- Use `bun` for JS/TS repos, `uv` for Python repos
- Follow the Data Layer Standard: no personal paths, storage by config
- Commit only to `main` with conventional commits
