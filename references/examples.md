# Examples

Filled-in **markdown** shapes to adapt when authoring `AGENTS.md` files. Copy the _shape_, not the content.

For every HTML doc (`index.html`, `ARCHITECTURE.html`, `docs/**`), don't hand-roll markup — adapt the gallery in `examples/`. Start from `04-code-understanding.html` for `ARCHITECTURE.html` and borrow the module/data-flow diagram from `13-flowchart-diagram.html`; for the rest, follow the mapping in `SKILL.md` → "Authoring the HTML" and always carry over a visual.

## Example: `AGENTS.md` (root)

````markdown
# AGENTS.md

Acme — a booking platform for independent music venues.

This file is a map, not a manual. If you need to add content, put it in `docs/` and link from here.

## Quick Start

```bash
pnpm install
pnpm build
pnpm test
pnpm lint
```

## Where Things Live

| Looking for...            | Go to...                        |
| ------------------------- | ------------------------------- |
| Architecture overview     | `ARCHITECTURE.html`             |
| Design decisions          | `docs/design-docs/`             |
| Active exec plans         | `docs/exec-plans/active/`       |
| Product specs             | `docs/product-specs/`           |
| Frontend conventions      | `docs/FRONTEND.html`            |
| Security rules            | `docs/SECURITY.html`            |
| Reliability / SLOs        | `docs/RELIABILITY.html`         |
| Third-party docs for LLMs | `docs/references/`              |
| DB schema (auto-gen)      | `docs/generated/db-schema.html` |

## Primary Subsystems

- `apps/web/` — Next.js frontend. See `apps/web/AGENTS.md`.
- `apps/api/` — Fastify API. See `apps/api/AGENTS.md`.
- `packages/db/` — Prisma schema + migrations.
- `packages/booking/` — Domain logic shared between web and api.
- `infra/` — Terraform + GitHub Actions.

## Working Agreements

- Run `pnpm test` after any non-trivial change.
- Keep PRs ≤ 400 lines where feasible.
- Never edit `docs/generated/` by hand — regen with `pnpm docs:gen`.
- Ask before adding a prod dependency.

## Never Do

- Bypass auth in handlers. All handlers go through `packages/auth/withAuth`.
- Write to the DB from the web app. The API owns the DB.
- Read `process.env` outside `apps/*/src/config.ts`.

## Owners

| Area  | Owner   |
| ----- | ------- |
| API   | @priya  |
| Web   | @marcus |
| Infra | @dan    |
````

## Example: Nested `apps/web/AGENTS.md`

```markdown
# AGENTS.md (apps/web)

Overrides for `apps/web/` only.

## Stack

- Language: TypeScript
- Build: `pnpm --filter @acme/web build`
- Test: `pnpm --filter @acme/web test`
- Lint: `pnpm --filter @acme/web lint`

## Local Rules

- Server components by default; mark `'use client'` only when needed.
- All data loading in server components or route handlers — not in effects.
- No direct `fetch`; use `lib/api.ts`.

## Where Things Live

- `app/` — routes (Next.js App Router).
- `components/` — reusable UI.
- `lib/` — client SDK, utilities, hooks.

## Never Do

- Call `packages/db` directly. The API owns the DB (see root `ARCHITECTURE.html`).
- Put secrets in client code. Server-only secrets live in route handlers.

_Refer to the root `AGENTS.md` and `ARCHITECTURE.html` for project-wide conventions._
```

## Notes on the Examples

- `AGENTS.md` stays tight: commands, pointers, constraints. No deep prose. It stays **markdown** (agent-read source of truth); only its cross-link targets point at `.html`.
- Invariants are written as "never" / "only via" — absences, not presences.
- The nested `AGENTS.md` doesn't repeat project-wide rules. It adds local ones.
- The matching `ARCHITECTURE.html` names things (`packages/booking/src/index.ts`) and lets the reader grep — no links. Author it by adapting `examples/04-code-understanding.html` + `examples/13-flowchart-diagram.html`, not by writing markup from scratch.
