# AGENTS.md

<<PROJECT_NAME>> — <<ONE_SENTENCE_PURPOSE>>.

This file is a **map**, not a manual. It points you to deeper sources of truth. If you need to add content, put it in `docs/` and link from here.

## Quick Start

```bash
# install
<<INSTALL_CMD>>
# build
<<BUILD_CMD>>
# test
<<TEST_CMD>>
# lint
<<LINT_CMD>>
```

## Where Things Live

| Looking for...                  | Go to...                            |
| ------------------------------- | ----------------------------------- |
| Architecture overview           | `ARCHITECTURE.md`                   |
| Design decisions                | `docs/design-docs/`                 |
| Active execution plans          | `docs/exec-plans/active/`           |
| Product specs                   | `docs/product-specs/`               |
| Frontend conventions            | `docs/FRONTEND.md`                  |
| Security rules                  | `docs/SECURITY.md`                  |
| Reliability / SLOs              | `docs/RELIABILITY.md`               |
| Product principles              | `docs/PRODUCT_SENSE.md`             |
| How quality is judged           | `docs/QUALITY_SCORE.md`             |
| Roadmap overview                | `docs/PLANS.md`                     |
| Third-party docs for LLMs       | `docs/references/`                  |
| Generated docs (DB schema etc.) | `docs/generated/`                   |

## Primary Subsystems

- `<<DIR_1>>/` — <<ONE_SENTENCE>>. See `<<DIR_1>>/AGENTS.md` for local overrides.
- `<<DIR_2>>/` — <<ONE_SENTENCE>>.
- `<<DIR_3>>/` — <<ONE_SENTENCE>>.

## Working Agreements

- Run `<<TEST_CMD>>` after any non-trivial change.
- Keep PRs ≤ <<SIZE>> lines where feasible.
- Never edit files under `docs/generated/` by hand — regen instead.
- Ask before adding a production dependency.

## Never Do

- <<CONSTRAINT_1>>
- <<CONSTRAINT_2>>

## Owners

| Area       | Owner     |
| ---------- | --------- |
| <<AREA_1>> | <<NAME>>  |
| <<AREA_2>> | <<NAME>>  |

---

*Keep this file under ~100 lines. If it grows, the right answer is almost always to move content into `docs/`.*
