---
name: harness-docs
description: This skill should be used when the user asks to "scaffold agent docs", "write AGENTS.md", "write ARCHITECTURE.md", "set up docs folder", "make this repo agent-ready", "add per-directory AGENTS.md", "organize docs", or when the user references the OpenAI harness engineering pattern or matklad's ARCHITECTURE.md convention. Scaffolds AGENTS.md (map, not manual, ≤~100 lines), ARCHITECTURE.md (codemap), and a structured docs/ tree (design-docs, exec-plans, product-specs, references, generated) for both new (green-field) and existing (audit + migrate) projects.
---

# Harness Docs

Build agent-friendly documentation using the OpenAI harness engineering playbook plus matklad's ARCHITECTURE.md principles.

## Core Principles

- **AGENTS.md is a map, not a manual.** Target ≤ ~100 lines. Point to `docs/*`. Resist growing it. A giant instruction file crowds out task, code, and relevant docs in the model's context.
- **ARCHITECTURE.md is a codemap.** Answer "where is the thing that does X?" and "what does this thing do?" for new contributors. Include only things that don't change often.
- **Hierarchy.** Root `AGENTS.md` plus sub-directory `AGENTS.md` overrides. Codex walks from repo root to cwd, closer files winning; apply the same convention for Claude.
- **Progressive disclosure.** Start agents with a small, stable entry point; teach them where to look next.
- **Name, don't link.** Name files / modules / types — agents can grep. Links rot.
- **Invariants as absences.** "X never calls Y" is more useful than "X calls Y".
- **Reflect, don't sync.** Revisit these files 1–2× a year, not continuously.
- **AGENTS.md is the portable source of truth.** If the repo already has `CLAUDE.md`, `.cursorrules`, `.github/copilot-instructions.md`, `GEMINI.md`, `.windsurfrules`, or `.aider.conf.yml`, propose migrating _portable_ content (schema, conventions, invariants) into AGENTS.md / `docs/`, leaving only _tool-specific_ content (slash commands, hooks, IDE flags) in those files. After migration, the recommended `CLAUDE.md` shape is a one-line `@AGENTS.md` import (real import — Claude Code expands the file into context) followed by any Claude Code–specific additions below. The skill _proposes_ this shape to the user during migration; it is not a scaffolded artifact. See `references/claude-md-best-practices.md` for the full rubric and the per-tool pointer patterns. Never migrate without user approval; if declined, fall back to cross-linking without moving content.

## Target Folder Layout (what gets scaffolded into the target repo)

```
repo/
├── AGENTS.md                 # ~100 lines, map + pointers
├── ARCHITECTURE.md           # codemap
├── docs/
│   ├── README.md             # index of the docs/ tree
│   ├── DESIGN.md             # design approach
│   ├── FRONTEND.md           # frontend conventions (only if applicable)
│   ├── SECURITY.md           # security rules
│   ├── RELIABILITY.md        # SLOs, error handling
│   ├── PRODUCT_SENSE.md      # product principles
│   ├── QUALITY_SCORE.md      # how quality is judged
│   ├── PLANS.md              # roadmap overview
│   ├── design-docs/          # catalogued architecture decisions
│   │   ├── index.md
│   │   └── core-beliefs.md
│   ├── exec-plans/           # execution plans as first-class artifacts
│   │   ├── active/
│   │   ├── completed/
│   │   └── tech-debt-tracker.md
│   ├── product-specs/        # feature & UX specifications
│   │   └── index.md
│   ├── references/           # third-party docs dumped for model consumption
│   └── generated/            # auto-produced (schemas etc.)
└── <subsystem>/
    └── AGENTS.md             # subtree-scoped overrides
```

## Two Workflows

### A. New Project

1. Confirm target. Ask for the repo root path. Never scaffold into `$PWD` blindly.
2. Run the scaffolder: `bash scripts/scaffold.sh <repo-root>` (or copy `assets/templates/` manually). Existing files are never overwritten.
3. Fill `<<PLACEHOLDER>>` markers in `AGENTS.md`: project one-liner, install/build/test/lint commands, primary subsystems, 1–3 hard "never do" rules. Keep ≤ ~100 lines.
4. Fill `ARCHITECTURE.md`: draft the Codemap section from whatever top-level directories exist — see `references/workflow-new-project.md`.
5. Stub every `docs/*.md` with "WHY this doc exists" + one placeholder section. Codex / Claude skip empty files — use a stub, not a blank.
6. Commit. The skeleton signals structure to future agents.

### B. Existing Project

1. Audit. List top-level dirs, existing docs, build/test/lint commands, known constraints. **Check for tool-specific agent docs** (`CLAUDE.md`, `.cursorrules`, `.github/copilot-instructions.md`, `GEMINI.md`, `.windsurfrules`, `.aider.conf.yml`) and classify each section as portable (schema, conventions, never-do rules → candidates for migration) or tool-specific (slash commands, hooks, IDE flags → stay in place). Do _not_ invent structure — describe what exists. Detail in `references/workflow-existing-project.md`.
2. **Propose migration and get approval.** If portable content was found in step 1, present a short plan: what moves (section → destination), what stays, and what the tool-specific file will look like after. For `CLAUDE.md` the recommended post-migration shape is an `@AGENTS.md` import followed by any Claude Code–specific additions (see `references/claude-md-best-practices.md`); for other tools, a prose pointer to `AGENTS.md` plus tool-specific content below. The scaffolder never writes these stubs — the agent edits the files directly _after_ the user approves. Wait for explicit approval before editing any files. If the user declines, fall back to cross-linking only.
3. Write `ARCHITECTURE.md` first — one author, one sitting. Start from the directory tree; describe what each top-level module does in one paragraph.
4. Write `AGENTS.md`. If migration was approved, this is the new source of truth; otherwise it's a thin map that cross-links to the tool-specific file via the "Tool-Specific Agent Docs" section. Also point at any pre-existing `README.md`, `CONTRIBUTING.md`, `docs/*`.
5. Add nested `AGENTS.md` in every top-level subsystem with its own stack (distinct language, separate `package.json` / `pyproject.toml`, distinct deploy target). Use `assets/templates/AGENTS.subdir.md`.
6. Enforce mechanically. CI: `AGENTS.md` under line limit, cross-links resolve, `docs/generated/*` matches regen output.

## Rules of Thumb

- If implementation details are creeping into `AGENTS.md`, move them to `docs/`.
- If a section would need weekly updates, it does not belong in `ARCHITECTURE.md`.
- If a sub-directory has its own build toolchain, give it its own `AGENTS.md`.
- If a directory contains auto-generated content, state so at the top.
- If a link points at a line-numbered location in code, replace it with a name the reader can grep.

## Review Cadence

- `AGENTS.md` / `ARCHITECTURE.md`: revisit 2×/yr or on major refactor.
- `exec-plans/active/` → `completed/`: move when a plan closes.
- `docs/generated/`: regen in CI; the header must mark it machine-generated.

## Additional Resources

### Assets (copied into target repo; not loaded into context)

- `assets/templates/AGENTS.md` — ~100-line root map.
- `assets/templates/AGENTS.subdir.md` — nested-subsystem variant.
- `assets/templates/ARCHITECTURE.md` — codemap skeleton.
- `assets/templates/docs/` — full `docs/` tree with stubs for every file.

### References (load when deciding how to apply the skill)

- `references/principles.md` — deeper rationale from the two source articles, plus anti-patterns.
- `references/workflow-new-project.md` — step-by-step new-project flow, including CI enforcement snippets.
- `references/workflow-existing-project.md` — step-by-step audit flow, including grep recipes for finding invariants.
- `references/claude-md-best-practices.md` — distilled from the official Claude Code memory docs ([link](https://code.claude.com/docs/en/memory)); the `@AGENTS.md` import pattern, what stays in `CLAUDE.md`, `.claude/rules/` path-scoped rules, and drift prevention.
- `references/examples.md` — filled-in `AGENTS.md`, `ARCHITECTURE.md`, and nested `AGENTS.md` from a fictional project.

### Scripts

- `scripts/scaffold.sh <repo-root> [--with-frontend | --no-frontend]` — one-shot scaffolder. Copies `assets/templates/` into the target. Never overwrites existing files. Auto-detects frontend projects by checking `package.json` for common frontend framework dependencies (React, Vue, Svelte, Next, Nuxt, Astro, Angular, SolidJS, Preact, Remix, SvelteKit), a top-level `index.html`, or `angular.json`, to decide whether to scaffold `docs/FRONTEND.md`; override with `--with-frontend` / `--no-frontend`. Detects existing tool-specific agent docs (`CLAUDE.md`, `.cursorrules`, etc.) and prints them so you know what to cross-link from AGENTS.md. Ensures `exec-plans/{active,completed}/` exist with `.gitkeep`.
