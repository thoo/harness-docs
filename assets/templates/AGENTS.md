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
| Design approach                 | `docs/DESIGN.md`                    |
| Design decisions (catalogued)   | `docs/design-docs/`                 |
| Active execution plans          | `docs/exec-plans/active/`           |
| Product specs                   | `docs/product-specs/`               |
| Frontend conventions (if any)   | `docs/FRONTEND.md`                  |
| Security rules                  | `docs/SECURITY.md`                  |
| Reliability / SLOs              | `docs/RELIABILITY.md`               |
| Product principles              | `docs/PRODUCT_SENSE.md`             |
| How quality is judged           | `docs/QUALITY_SCORE.md`             |
| Roadmap overview                | `docs/PLANS.md`                     |
| Third-party docs for LLMs       | `docs/references/`                  |
| Generated docs (DB schema etc.) | `docs/generated/`                   |

## Tool-Specific Agent Docs

AGENTS.md is the portable source of truth for this repo. Tool-specific files listed below hold *only* content that pertains to one tool (slash commands, hooks, IDE flags). For Claude Code specifically, `CLAUDE.md` should begin with `@AGENTS.md` — that is a real import: Claude Code expands this file into its context at session start. Other tools get a prose pointer at the top. Delete rows that don't apply; if none do, delete this section.

- Claude Code: `CLAUDE.md` — starts with `@AGENTS.md`; below the import: <<TOOL_SPECIFIC_CONTENT>>.
- Cursor: `.cursorrules` — <<TOOL_SPECIFIC_CONTENT>>.
- GitHub Copilot: `.github/copilot-instructions.md` — <<TOOL_SPECIFIC_CONTENT>>.
- Gemini: `GEMINI.md` — <<TOOL_SPECIFIC_CONTENT>>.
- Windsurf: `.windsurfrules` — <<TOOL_SPECIFIC_CONTENT>>.
- Aider: `.aider.conf.yml` — <<TOOL_SPECIFIC_CONTENT>>.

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
