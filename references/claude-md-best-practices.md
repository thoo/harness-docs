# CLAUDE.md best practices

Distilled from the official Claude Code memory documentation:
https://code.claude.com/docs/en/memory

Consult this file when proposing a CLAUDE.md migration or stubbing out a new CLAUDE.md alongside AGENTS.md. The goal is to ensure CLAUDE.md files play well with AGENTS.md rather than drift into a second source of truth.

## The key fact

**Claude Code reads `CLAUDE.md`, not `AGENTS.md`.** Other tools (Codex, some Cursor flows) read `AGENTS.md`. This is exactly why our skill treats `AGENTS.md` as the portable source of truth — it's the tool-neutral file — and why the Claude Code–facing stub needs special care: if it doesn't import AGENTS.md properly, Claude Code never sees the shared content.

## The `@AGENTS.md` import pattern

The official docs recommend this exact pattern for repos that use AGENTS.md:

```markdown
<!-- CLAUDE.md -->

@AGENTS.md

## Claude Code

<!-- Claude Code–specific instructions go below: slash commands, -->
<!-- hooks, plan mode hints, model preferences, etc. -->
```

Mechanics:

- `@path/to/file` is a real import, not prose. Claude Code expands the file into context at session start.
- Paths can be relative (resolved against the file containing the import) or absolute.
- Imports can chain, up to 5 hops deep.
- First use of external imports in a project triggers an approval dialog.

Use this for the pointer stub, not a prose "See AGENTS.md" line. Prose works for humans; `@AGENTS.md` works for Claude Code.

## What stays in CLAUDE.md (below the import)

Content that's genuinely Claude Code–specific:

- Slash command instructions (e.g. "Use `/plan` for changes under `src/billing/`").
- Hook-related expectations.
- Model preferences (Opus vs Sonnet for certain tasks).
- Tool-specific workflows (e.g. "Always run the dev server through the `mcp__Claude_Preview` tool before UI claims").
- Plan mode hints.

If you find yourself writing something that isn't tied to Claude Code's machinery — it's portable — it belongs in AGENTS.md.

## Write effective instructions

The docs call out four properties. All of them apply equally to AGENTS.md:

- **Size.** Target under 200 lines. Our AGENTS.md target of ~100 lines is tighter and compatible.
- **Structure.** Markdown headers and bullets; avoid dense paragraphs.
- **Specificity.** "Use 2-space indentation" beats "format code nicely." "Run `npm test` before committing" beats "test your changes."
- **Consistency.** Review periodically; if two rules conflict, Claude may pick one arbitrarily. When AGENTS.md and CLAUDE.md both touch the same topic, AGENTS.md wins and CLAUDE.md should not restate.

## Location hierarchy (for reference)

Claude Code walks up from the cwd, concatenating every `CLAUDE.md` and `CLAUDE.local.md` it finds:

- `./CLAUDE.md` or `./.claude/CLAUDE.md` — project-level, version-controlled.
- `~/.claude/CLAUDE.md` — user-level, all projects.
- `./CLAUDE.local.md` — personal per-project; gitignored.

Subdirectory `CLAUDE.md` files load on demand when Claude reads files inside them. This means a nested subsystem's `CLAUDE.md` with `@AGENTS.md` correctly imports the _subsystem's_ local `AGENTS.md` when work moves into that subtree.

Managed-policy CLAUDE.md (IT/DevOps level) takes precedence over everything and can't be excluded. Out of scope for this skill.

## `.claude/rules/` for path-scoped rules

For large projects, Claude Code supports `.claude/rules/*.md` with YAML frontmatter:

```markdown
---
paths:
  - "src/api/**/*.ts"
---

# API development rules

- All endpoints must include input validation.
- Use the standard error response format.
```

Use `.claude/rules/` when:

- Rules only apply to specific file globs and you don't want them loaded universally.
- You're in a monorepo and different subsystems need different Claude-specific guidance.

Do **not** use `.claude/rules/` as a back door for portable content. If a rule is portable, it belongs in AGENTS.md (possibly behind a nested `<subsystem>/AGENTS.md` for scoping).

## Avoid drift

Once migration has happened, the main failure mode is drift: someone edits CLAUDE.md with a new convention and forgets AGENTS.md. Defenses:

- Keep CLAUDE.md thin — the less there is, the less drift is possible.
- Review on the same cadence as AGENTS.md (2×/yr; see SKILL.md).
- In CI, flag any CLAUDE.md change that doesn't also touch AGENTS.md (optional; only worth it for repos where drift has actually bitten).

## Authoritative source

When any of the above conflicts with the official documentation, trust the docs:
https://code.claude.com/docs/en/memory
