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

## Example: `ARCHITECTURE.html`

The scaffolded `ARCHITECTURE.html` is a standalone single-file HTML doc. The
`<head>`/`<style>` block (the warm tokens + canonical base CSS) is identical
across every scaffolded file — it's elided here for brevity; copy it verbatim
from `html-style.md` or any template under `assets/templates/`. What matters is
the `<body>` content shape:

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>ARCHITECTURE</title>
    <style>
      /* warm tokens + base CSS — see references/html-style.md */
    </style>
  </head>
  <body>
    <main>
      <p class="eyebrow">Codemap</p>
      <h1>ARCHITECTURE</h1>
      <p class="lede">
        Codemap for <em>Acme</em>. Updated twice a year. Name files/modules — don't link.
      </p>

      <h2>Overview</h2>
      <p>
        Acme is a booking platform for independent music venues. Venue managers post events; fans
        browse and reserve seats. Hosted on Vercel (frontend) + Fly.io (api + db).
      </p>

      <h2>Codemap</h2>
      <h3><code>apps/web/</code></h3>
      <p>
        Next.js frontend. Entry point: <code>apps/web/app/page.tsx</code>. Owns user-facing
        rendering and client-side interaction. Does not touch the DB directly; all state comes from
        the API.
      </p>
      <h3><code>apps/api/</code></h3>
      <p>
        Fastify server exposing <code>/v1/*</code>. Entry point:
        <code>apps/api/src/server.ts</code>. Owns all DB writes. Auth middleware in
        <code>apps/api/src/mw/auth.ts</code>.
      </p>
      <h3><code>packages/db/</code></h3>
      <p>Prisma schema + migrations. Schema in <code>packages/db/schema.prisma</code>.</p>
      <h3><code>packages/booking/</code></h3>
      <p>
        Domain logic: seat allocation, overbooking rules, hold windows. Pure functions only; no I/O.
        Entry point: <code>packages/booking/src/index.ts</code>.
      </p>
      <h3><code>infra/</code></h3>
      <p>
        Terraform + GH Actions. Environments: <code>dev</code>, <code>prod</code>. One stack per
        environment; no cross-env state.
      </p>

      <h2>Architectural Invariants</h2>
      <ul>
        <li>
          <code>apps/web/</code> never imports from <code>packages/db/</code> directly. Always via
          <code>apps/api/</code>.
        </li>
        <li>
          <code>packages/booking/</code> never does I/O. All I/O happens at the
          <code>apps/api/</code> layer.
        </li>
        <li>
          Auth is enforced in <code>withAuth</code> middleware. Handlers that skip it must appear in
          an explicit <code>publicRoutes</code> array.
        </li>
        <li>Nothing reads <code>process.env</code> outside <code>apps/*/src/config.ts</code>.</li>
      </ul>

      <h2>Boundaries</h2>
      <ul>
        <li>
          <strong>web ↔ api</strong> — REST over HTTPS, versioned at <code>/v1</code>. Contract:
          JSON; all 4xx errors have a machine-readable <code>code</code> field.
        </li>
        <li>
          <strong>api ↔ db</strong> — Prisma client only. Raw SQL forbidden outside
          <code>packages/db/migrations/</code>.
        </li>
        <li>
          <strong>api ↔ payment-provider</strong> — Stripe SDK in
          <code>apps/api/src/payments/</code>. No other module calls Stripe.
        </li>
      </ul>

      <h2>Cross-Cutting Concerns</h2>
      <ul>
        <li>
          <strong>Logging:</strong> Pino, structured JSON. Every request gets a
          <code>traceId</code>.
        </li>
        <li>
          <strong>Config:</strong> env vars read in <code>apps/*/src/config.ts</code> and passed
          explicitly. No global state.
        </li>
        <li><strong>Feature flags:</strong> <code>packages/flags/</code> wrapping Unleash.</li>
        <li><strong>Telemetry:</strong> OpenTelemetry, OTLP export to Honeycomb.</li>
        <li>
          <strong>Error handling:</strong> API returns <code>{code, message}</code>; web maps
          <code>code</code> to i18n string. No raw errors cross the boundary.
        </li>
      </ul>

      <hr />
      <footer>Updated 2026-03-01 · next review 2026-09</footer>
    </main>
  </body>
</html>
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

- Call `packages/db` directly. The API owns the DB (see root `ARCHITECTURE.html`).
- Put secrets in client code. Server-only secrets live in route handlers.

_Refer to the root `AGENTS.md` and `ARCHITECTURE.html` for project-wide conventions._
```

## Notes on the Examples

- `AGENTS.md` stays tight: commands, pointers, constraints. No deep prose. It stays **markdown** (agent-read source of truth); only its cross-link targets point at `.html`.
- `ARCHITECTURE.html` names things (`packages/booking/src/index.ts`) and lets the reader grep. No links. Rendered as standalone HTML — see `html-style.md`.
- Invariants are written as "never" / "only via" — absences, not presences.
- The nested `AGENTS.md` doesn't repeat project-wide rules. It adds local ones.
