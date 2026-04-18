# Examples

Filled-in examples from a fictional booking platform. Copy the _shape_, not the content.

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

| Looking for...            | Go to...                      |
| ------------------------- | ----------------------------- |
| Architecture overview     | `ARCHITECTURE.md`             |
| Design decisions          | `docs/design-docs/`           |
| Active exec plans         | `docs/exec-plans/active/`     |
| Product specs             | `docs/product-specs/`         |
| Frontend conventions      | `docs/FRONTEND.md`            |
| Security rules            | `docs/SECURITY.md`            |
| Reliability / SLOs        | `docs/RELIABILITY.md`         |
| Third-party docs for LLMs | `docs/references/`            |
| DB schema (auto-gen)      | `docs/generated/db-schema.md` |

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

## Example: `ARCHITECTURE.md`

```markdown
# ARCHITECTURE.md

Codemap for Acme. Updated twice a year. Name files/modules — don't link.

## Overview

Acme is a booking platform for independent music venues. Venue managers post events; fans browse and reserve seats. Hosted on Vercel (frontend) + Fly.io (api + db).

## Codemap

### `apps/web/`

Next.js frontend. Entry point: `apps/web/app/page.tsx`. Owns user-facing rendering and client-side interaction. Does not touch the DB directly; all state comes from the API.

### `apps/api/`

Fastify server exposing `/v1/*`. Entry point: `apps/api/src/server.ts`. Owns all DB writes. Auth middleware in `apps/api/src/mw/auth.ts`.

### `packages/db/`

Prisma schema + migrations. Schema in `packages/db/schema.prisma`. Migrations auto-applied in CI via `packages/db/scripts/migrate.ts`.

### `packages/booking/`

Domain logic: seat allocation, overbooking rules, hold windows. Pure functions only; no I/O. Entry point: `packages/booking/src/index.ts`.

### `infra/`

Terraform + GH Actions. Environments: `dev`, `prod`. One stack per environment; no cross-env state.

## Architectural Invariants

- `apps/web/` never imports from `packages/db/` directly. Always via `apps/api/`.
- `packages/booking/` never does I/O. All I/O happens at the `apps/api/` layer.
- Auth is enforced in `withAuth` middleware. Handlers that skip it must appear in an explicit `publicRoutes` array.
- Nothing reads `process.env` outside `apps/*/src/config.ts`.

## Boundaries

- **web ↔ api** — REST over HTTPS, versioned at `/v1`. Contract: JSON; all 4xx errors have a machine-readable `code` field.
- **api ↔ db** — Prisma client only. Raw SQL forbidden outside `packages/db/migrations/`.
- **api ↔ payment-provider** — Stripe SDK in `apps/api/src/payments/`. No other module calls Stripe.

## Cross-Cutting Concerns

- **Logging:** Pino, structured JSON. Every request gets a `traceId`.
- **Config:** env vars read in `apps/*/src/config.ts` and passed explicitly. No global state.
- **Feature flags:** `packages/flags/` wrapping Unleash.
- **Telemetry:** OpenTelemetry, OTLP export to Honeycomb.
- **Error handling:** API returns `{code, message}`; web maps `code` to i18n string. No raw errors cross the boundary.

---

_Updated: 2026-03-01. Next review: 2026-09._
```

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

- Call `packages/db` directly. The API owns the DB (see root `ARCHITECTURE.md`).
- Put secrets in client code. Server-only secrets live in route handlers.

_Refer to the root `AGENTS.md` and `ARCHITECTURE.md` for project-wide conventions._
```

## Notes on the Examples

- `AGENTS.md` stays tight: commands, pointers, constraints. No deep prose.
- `ARCHITECTURE.md` names things (`packages/booking/src/index.ts`) and lets the reader grep. No links.
- Invariants are written as "never" / "only via" — absences, not presences.
- The nested `AGENTS.md` doesn't repeat project-wide rules. It adds local ones.
