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

## Target Folder Layout (what gets scaffolded into the target repo)

```
repo/
├── AGENTS.md                 # ~100 lines, map + pointers
├── ARCHITECTURE.md           # codemap
├── docs/
│   ├── DESIGN.md             # design approach
│   ├── FRONTEND.md           # frontend conventions (if applicable)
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

1. Audit. List top-level dirs, existing docs, build/test/lint commands, known constraints. Do *not* invent structure — describe what exists. Detail in `references/workflow-existing-project.md`.
2. Write `ARCHITECTURE.md` first — one author, one sitting. Start from the directory tree; describe what each top-level module does in one paragraph.
3. Write `AGENTS.md` as a thin map pointing at both new `docs/` stubs and any pre-existing docs. Migrate content gradually; never delete.
4. Add nested `AGENTS.md` in every top-level subsystem with its own stack (distinct language, separate `package.json` / `pyproject.toml`, distinct deploy target). Use `assets/templates/AGENTS.subdir.md`.
5. Enforce mechanically. CI: `AGENTS.md` under line limit, cross-links resolve, `docs/generated/*` matches regen output.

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
- `references/examples.md` — filled-in `AGENTS.md`, `ARCHITECTURE.md`, and nested `AGENTS.md` from a fictional project.

### Scripts

- `scripts/scaffold.sh <repo-root>` — one-shot scaffolder. Copies `assets/templates/` into the target. Never overwrites existing files. Ensures `exec-plans/{active,completed}/` exist with `.gitkeep`.
