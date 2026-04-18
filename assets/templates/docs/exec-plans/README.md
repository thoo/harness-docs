# Exec Plans

First-class artifacts for in-progress work. One file per plan.

## Layout

- `active/` — plans currently being executed.
- `completed/` — archived plans. Move files here when the plan closes.
- `tech-debt-tracker.md` — running list of debt accumulated during execution.

## Plan Template

Each plan should have:

- **Goal** — one sentence. What does "done" look like?
- **Why now** — motivation and forcing function.
- **Steps** — numbered, checkable list. Update as you go.
- **Decisions log** — every non-obvious call made during execution, with a date.
- **Exit criteria** — how we know we're done.
- **Status** — at the top: `active` | `paused` | `completed` | `abandoned`.

## Naming

`YYYY-MM-DD-<short-slug>.md`, e.g. `2026-04-18-migrate-auth.md`.

---

*Keep plans lean. The decision log is the most valuable part — it's what future contributors and agents need to avoid re-litigating choices.*
