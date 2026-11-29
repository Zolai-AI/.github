# UI Context — Zolai-AI Workspace

## Brand / Visual Direction

- **Brand accent:** `#00E0FF` (cyan) on deep navy `#0A192F` (org logo/theme).
- **Tone:** clear, respectful, community-first; language preservation over hype.
- **Language:** English UI copy by default; Tedim Zolai content must follow ZVS 2018.

## Per-Repo UI Notes

| Repo | UI Stack | Notes |
|------|----------|-------|
| `zolai-web` | Next.js 15, React 19, Tailwind v4, shadcn/ui, TanStack Query | Learner platform; dark-capable app UI; Hono API. |
| `zolai-landing` | Vite 6, React 19, Tailwind v4, Motion | Marketing site at zolai.space; animated sections. |
| `zolai-journey` | Vite 6, React 19, Tailwind v4, Framer Motion | Cinematic timeline at journey.zolai.space; Chinese-inspired ink-wash aesthetic. |
| `zolai-explorer` | Vite 6, React 19, Tailwind v4, shadcn/ui, TanStack Query | Studio workbench at studio.zolai.space; read-mostly API surface. |
| `zolai-tauri` | Tauri 2 + web frontend | Desktop shell; native feel, offline-first. |
| `zolai-ai.github.io` | Static HTML/CSS | Simple org landing page; no build step. |

## Shared UI Rules

- Prefer shadcn/ui primitives in React apps that already use shadcn; do not add competing UI kits.
- Reuse existing components before creating new ones; record reuse decisions in repo AGENTS when required.
- Keep accessibility in mind: semantic HTML, labels, focus states, contrast.
- Do not hardcode secrets or personal paths in client code.
- For new UI work, check the repo's own `AGENTS.md` and `context/ui-context.md` before editing.
