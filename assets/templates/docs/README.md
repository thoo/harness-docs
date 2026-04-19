# docs/

Index of this repo's knowledge base. `AGENTS.md` is the map; `ARCHITECTURE.md` is the codemap; `docs/` is everything else.

If you're adding a new doc, drop it in the right subdirectory and link it from here. Prefer adding to an existing file before creating a new one.

## Top-level domain docs

- [DESIGN.md](DESIGN.md) — design approach and recurring patterns.
- [FRONTEND.md](FRONTEND.md) — frontend conventions (delete if no frontend).
- [SECURITY.md](SECURITY.md) — threat model and hard rules.
- [RELIABILITY.md](RELIABILITY.md) — SLOs, error budgets, on-call expectations.
- [PRODUCT_SENSE.md](PRODUCT_SENSE.md) — product principles and decision heuristics.
- [QUALITY_SCORE.md](QUALITY_SCORE.md) — how "good" is judged for this project.
- [PLANS.md](PLANS.md) — roadmap overview. Detail lives in `exec-plans/`.

## Subdirectories

- [design-docs/](design-docs/) — catalogued architecture decisions. Start at `design-docs/index.md`.
- [exec-plans/](exec-plans/) — execution plans as first-class artifacts. `active/` for in-flight; `completed/` for shipped; `tech-debt-tracker.md` for standing backlog.
- [product-specs/](product-specs/) — feature and UX specifications. Start at `product-specs/index.md`.
- [references/](references/) — third-party docs dumped for model consumption (API specs, vendor SDK notes, etc.).
- [generated/](generated/) — auto-produced artifacts (schemas, type exports). Never hand-edit; regen instead.

## Conventions

- Every doc opens with one line stating **why it exists**. Empty stubs waste agent attention — write at least one real section before committing.
- Move content down the tree, not up. If `AGENTS.md` is growing, push into a top-level doc here. If a top-level doc is growing, push into a subdirectory.
- Cross-link by name, not line number. Links rot; names are greppable.

---

*Keep this index in sync with what's actually in the tree. If a file below is missing, delete the link; if a new file is added, add it here.*
