# AGENTS.md (<<SUBSYSTEM>>)

Overrides for `<<SUBSYSTEM>>/` only. Merges on top of the repo-root `AGENTS.md`; closer files win.

## Stack

- Language: <<LANG>>
- Build: `<<BUILD_CMD>>`
- Test: `<<TEST_CMD>>`
- Lint: `<<LINT_CMD>>`

## Local Rules

- <<RULE_1>>
- <<RULE_2>>

## Where Things Live (within this subtree)

- `src/` — <<WHAT>>
- `tests/` — <<WHAT>>
- `<<OTHER>>/` — <<WHAT>>

## Never Do

- <<LOCAL_CONSTRAINT_1>>
- <<LOCAL_CONSTRAINT_2>>

---

*Refer to the root `AGENTS.md` and `ARCHITECTURE.md` for project-wide conventions.*

<!-- If this subsystem also has a `<<SUBSYSTEM>>/CLAUDE.md`, the recommended shape is `@AGENTS.md` on line 1 followed by Claude Code–specific additions. Subdirectory CLAUDE.md files load on demand when Claude reads files in this subtree, so the import resolves to *this* AGENTS.md. See references/claude-md-best-practices.md in the harness-docs skill for the full rubric. -->

