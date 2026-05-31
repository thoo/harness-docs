---
name: harness-docs
description: This skill should be used when the user asks to "scaffold agent docs", "write AGENTS.md", "write ARCHITECTURE.md", "set up docs folder", "make this repo agent-ready", "add per-directory AGENTS.md", "organize docs", or when the user references the OpenAI harness engineering pattern or matklad's ARCHITECTURE.md convention. Scaffolds AGENTS.md (map, not manual, ≤~100 lines, kept as markdown), plus ARCHITECTURE and a structured docs/ tree (design-docs, exec-plans, product-specs, references, generated) as standalone single-file HTML in a warm aesthetic — all tied together by a root index.html landing page — for both new (green-field) and existing (audit + migrate) projects. The HTML is authored by adapting the closest of the 20 gallery examples in references/examples/.
---

# Harness Docs

Build agent-friendly documentation using the OpenAI harness engineering playbook plus matklad's ARCHITECTURE.md principles.

## Output Format

- **`AGENTS.md` (and nested `AGENTS.md`) stay markdown.** They are the agent-read source of truth — plain, greppable text that agents and harnesses load directly. Never convert them to HTML.
- **Everything human-facing is standalone HTML.** `index.html`, `ARCHITECTURE.html`, and the entire `docs/**` tree are scaffolded as beautiful, single-file `.html` documents (inline CSS, no network, opens by double-click) in the warm "Anthropic" aesthetic. They follow modern web best practices: semantic landmarks, `color-scheme: light dark` with a warm dark palette that respects the reader's system theme, ink-friendly print styles, responsive layout, and keyboard focus styles. When you author or edit these, follow `references/html-style.md` — it is self-contained, so this skill never depends on any other skill. The split is deliberate: machines read the map (markdown); people read the reference material (HTML).
- **A root `index.html` ties all the HTML docs together.** It is the human-facing landing page: open it in a browser and it links to `AGENTS.md` (the machine-read map), `ARCHITECTURE.html`, and the whole `docs/` tree. It carries a `harness-docs:doc-index` marker comment so the scaffolder's frontend auto-detection never mistakes it for an application entry point.
- **Adapt the closest gallery example.** `references/examples/` holds 20 reference artifacts (plus their own `index.html` gallery) in this exact aesthetic — the gold standard to copy from. Before authoring or heavily editing any scaffolded `.html`, open the closest match (see the mapping in "Authoring the HTML" below) and adapt its structure, components, and CSS rather than building from scratch. `references/html-style.md` remains the source of truth for tokens and base CSS.
- Each HTML doc keeps the original "why this doc exists" lede and `<<PLACEHOLDER>>` markers (wrapped in `<span class="ph">`), so the fill-in workflow is unchanged — only the rendering improves.

## Authoring the HTML (adapt an example)

The scaffolded `.html` files ship as token-correct skeletons. When you fill or extend one, open the closest example in `references/examples/` and adapt it — that is how the output stays consistent with the gallery. Match by the _kind_ of content, not the filename:

| Scaffolded doc                                                         | Closest example in `references/examples/`                                  | Why                                                                                        |
| ---------------------------------------------------------------------- | -------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------ |
| `index.html`, `docs/README.html`, `docs/**/index.html`                 | `index.html`                                                               | Landing/index page — masthead + linked catalogue.                                          |
| `ARCHITECTURE.html`                                                    | `04-code-understanding.html` (visual codemap: `13-flowchart-diagram.html`) | Codemap — where things live and what they do; the flowchart for a module/boundary diagram. |
| `docs/DESIGN.html`, `docs/design-docs/*`                               | `15-research-concept-explainer.html`                                       | Rationale / concept narrative.                                                             |
| `docs/PRODUCT_SENSE.html`, `docs/product-specs/*`, `docs/references/*` | `14-research-feature-explainer.html`                                       | Feature / reference write-up.                                                              |
| `docs/SECURITY.html`                                                   | `14-research-feature-explainer.html`                                       | Rules + threat model as a structured explainer.                                            |
| `docs/RELIABILITY.html`                                                | `11-status-report.html` (post-mortems: `12-incident-report.html`)          | SLOs, error budgets, status framing.                                                       |
| `docs/QUALITY_SCORE.html`                                              | `11-status-report.html`                                                    | Scorecard / metric panels.                                                                 |
| `docs/PLANS.html`, `docs/exec-plans/*`                                 | `16-implementation-plan.html`                                              | Phased plan with sequencing.                                                               |
| `docs/exec-plans/tech-debt-tracker.html`                               | `18-editor-triage-board.html`                                              | Triage table of tracked items.                                                             |
| `docs/FRONTEND.html`                                                   | `05-design-system.html`                                                    | Component / token conventions.                                                             |

No close match? Pull the `:root` tokens and base CSS straight from `references/html-style.md`. Keep the "why this doc exists" lede and the `<span class="ph">` placeholders intact.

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
├── AGENTS.md                 # markdown — ~100 lines, map + pointers
├── index.html                # human-facing landing page — ties all HTML docs together
├── ARCHITECTURE.html         # codemap (HTML)
├── docs/
│   ├── README.html           # index of the docs/ tree
│   ├── DESIGN.html           # design approach
│   ├── FRONTEND.html         # frontend conventions (only if applicable)
│   ├── SECURITY.html         # security rules
│   ├── RELIABILITY.html      # SLOs, error handling
│   ├── PRODUCT_SENSE.html    # product principles
│   ├── QUALITY_SCORE.html    # how quality is judged
│   ├── PLANS.html            # roadmap overview
│   ├── design-docs/          # catalogued architecture decisions
│   │   ├── index.html
│   │   └── core-beliefs.html
│   ├── exec-plans/           # execution plans as first-class artifacts
│   │   ├── active/
│   │   ├── completed/
│   │   └── tech-debt-tracker.html
│   ├── product-specs/        # feature & UX specifications
│   │   └── index.html
│   ├── references/           # third-party docs dumped for model consumption
│   └── generated/            # auto-produced (schemas etc.)
└── <subsystem>/
    └── AGENTS.md             # markdown — subtree-scoped overrides
```

Note the split: `AGENTS.md` files are **markdown** (agent-read source of truth); `ARCHITECTURE.html` and all of `docs/**` are **standalone single-file HTML** (see Output Format above).

## Two Workflows

### A. New Project

1. Confirm target. Ask for the repo root path. Never scaffold into `$PWD` blindly.
2. Run the scaffolder: `bash scripts/scaffold.sh <repo-root>` (or copy `assets/templates/` manually). Existing files are never overwritten. `AGENTS.md` lands as markdown; `ARCHITECTURE.html` and `docs/**` land as HTML.
3. Fill `<<PLACEHOLDER>>` markers in `AGENTS.md`: project one-liner, install/build/test/lint commands, primary subsystems, 1–3 hard "never do" rules. Keep ≤ ~100 lines.
4. Fill `ARCHITECTURE.html`: draft the Codemap section from whatever top-level directories exist — replace the `<span class="ph">` placeholders with real content. Adapt `references/examples/04-code-understanding.html` for structure, and `references/examples/13-flowchart-diagram.html` if you want a visual codemap diagram. See `references/workflow-new-project.md` for the content, `references/html-style.md` for the markup/aesthetic.
5. Fill every `docs/*.html`: keep the "WHY this doc exists" lede and replace placeholders with at least one real section. Adapt the closest gallery example per the mapping in "Authoring the HTML". Codex / Claude skip empty files — fill the stub, don't leave it bare.
6. Fill `index.html`: set the project name and prune any links to docs you did not keep. It is the human-facing front door — every other HTML doc should be reachable from it.
7. Commit. The skeleton signals structure to future agents.

### B. Existing Project

1. Audit. List top-level dirs, existing docs, build/test/lint commands, known constraints. **Check for tool-specific agent docs** (`CLAUDE.md`, `.cursorrules`, `.github/copilot-instructions.md`, `GEMINI.md`, `.windsurfrules`, `.aider.conf.yml`) and classify each section as portable (schema, conventions, never-do rules → candidates for migration) or tool-specific (slash commands, hooks, IDE flags → stay in place). Do _not_ invent structure — describe what exists. Detail in `references/workflow-existing-project.md`.
2. **Propose migration and get approval.** If portable content was found in step 1, present a short plan: what moves (section → destination), what stays, and what the tool-specific file will look like after. For `CLAUDE.md` the recommended post-migration shape is an `@AGENTS.md` import followed by any Claude Code–specific additions (see `references/claude-md-best-practices.md`); for other tools, a prose pointer to `AGENTS.md` plus tool-specific content below. The scaffolder never writes these stubs — the agent edits the files directly _after_ the user approves. Wait for explicit approval before editing any files. If the user declines, fall back to cross-linking only.
3. Write `ARCHITECTURE.html` first — one author, one sitting. Start from the directory tree; describe what each top-level module does in one paragraph. Adapt `references/examples/04-code-understanding.html` (and `references/examples/13-flowchart-diagram.html` for a visual module/boundary diagram); use the markup/aesthetic in `references/html-style.md`.
4. Write `AGENTS.md` (markdown). If migration was approved, this is the new source of truth; otherwise it's a thin map that cross-links to the tool-specific file via the "Tool-Specific Agent Docs" section. Also point at any pre-existing `README.md`, `CONTRIBUTING.md`, `docs/*`.
5. Add nested `AGENTS.md` in every top-level subsystem with its own stack (distinct language, separate `package.json` / `pyproject.toml`, distinct deploy target). Use `assets/templates/AGENTS.subdir.md`.
6. Fill `index.html` and any `docs/*.html` you populate by adapting the closest gallery example (see "Authoring the HTML"). Confirm every HTML doc is reachable from `index.html`.
7. Enforce mechanically. CI: `AGENTS.md` under line limit, cross-links resolve, `docs/generated/*` matches regen output.

## Rules of Thumb

- If implementation details are creeping into `AGENTS.md`, move them to `docs/`.
- If a section would need weekly updates, it does not belong in `ARCHITECTURE.html`.
- If a sub-directory has its own build toolchain, give it its own `AGENTS.md`.
- If a directory contains auto-generated content, state so at the top.
- If a link points at a line-numbered location in code, replace it with a name the reader can grep.

## Review Cadence

- `AGENTS.md` / `ARCHITECTURE.html`: revisit 2×/yr or on major refactor.
- `exec-plans/active/` → `completed/`: move when a plan closes.
- `docs/generated/`: regen in CI; the header must mark it machine-generated.

## Additional Resources

### Assets (copied into target repo; not loaded into context)

- `assets/templates/AGENTS.md` — ~100-line root map (markdown).
- `assets/templates/AGENTS.subdir.md` — nested-subsystem variant (markdown).
- `assets/templates/index.html` — human-facing landing page that ties every HTML doc together (standalone HTML, carries the `harness-docs:doc-index` marker).
- `assets/templates/ARCHITECTURE.html` — codemap skeleton (standalone HTML).
- `assets/templates/docs/` — full `docs/` tree; every file is a standalone single-file `.html` doc with placeholders and a "why this doc exists" lede.

### References (load when deciding how to apply the skill)

- `references/principles.md` — deeper rationale from the two source articles, plus anti-patterns.
- `references/workflow-new-project.md` — step-by-step new-project flow, including CI enforcement snippets.
- `references/workflow-existing-project.md` — step-by-step audit flow, including grep recipes for finding invariants.
- `references/claude-md-best-practices.md` — distilled from the official Claude Code memory docs ([link](https://code.claude.com/docs/en/memory)); the `@AGENTS.md` import pattern, what stays in `CLAUDE.md`, `.claude/rules/` path-scoped rules, and drift prevention.
- `references/html-style.md` — **standalone** warm-aesthetic guide for the HTML docs: palette tokens, typography, the canonical base CSS, structural conventions, and placeholder handling. Self-contained, so this skill never depends on any other skill. Read before authoring or editing any `ARCHITECTURE.html` / `docs/*.html`.
- `references/examples.md` — filled-in `AGENTS.md`, `ARCHITECTURE`, and nested `AGENTS.md` from a fictional project.
- `references/examples/` — the 20-artifact HTML gallery (plus its own `index.html`) in the warm aesthetic. The gold standard for the human-facing HTML; adapt the closest match when authoring `index.html`, `ARCHITECTURE.html`, or any `docs/*.html` (see the mapping table in "Authoring the HTML").

### Scripts

- `scripts/scaffold.sh <repo-root> [--with-frontend | --no-frontend]` — one-shot scaffolder. Copies `assets/templates/` into the target (`AGENTS.md` as markdown; `ARCHITECTURE.html` + `docs/**` as HTML). Never overwrites existing files. Auto-detects frontend projects by checking `package.json` for common frontend framework dependencies (React, Vue, Svelte, Next, Nuxt, Astro, Angular, SolidJS, Preact, Remix, SvelteKit), a top-level `index.html`, or `angular.json`, to decide whether to scaffold `docs/FRONTEND.html`; override with `--with-frontend` / `--no-frontend`. When frontend is skipped it auto-strips the "Frontend conventions" row from `AGENTS.md` and the FRONTEND link from `docs/README.html`. Detects existing tool-specific agent docs (`CLAUDE.md`, `.cursorrules`, etc.) and prints them so you know what to cross-link from AGENTS.md. Ensures `exec-plans/{active,completed}/` exist with `.gitkeep`.
