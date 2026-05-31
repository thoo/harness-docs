# harness-docs (Claude Code skill)

A skill for scaffolding and maintaining **AGENTS.md** (markdown), **ARCHITECTURE.html**, and a structured `docs/` tree of standalone HTML docs, based on:

- [OpenAI — Harness engineering: leveraging Codex in an agent-first world](https://openai.com/index/harness-engineering/)
- [matklad — ARCHITECTURE.md](https://matklad.github.io/2021/02/06/ARCHITECTURE.md.html)
- [Claude Code — How Claude remembers your project](https://code.claude.com/docs/en/memory) — CLAUDE.md location rules, `@AGENTS.md` import pattern, `.claude/rules/` for path-scoped rules. Distilled into `references/claude-md-best-practices.md`.

Works for **new projects** (green-field scaffolding) and **existing projects** (audit + migrate).

## Install

Symlink (or copy) into the Claude skills directory:

```bash
ln -s "$(pwd)" ~/.claude/skills/harness-docs
```

Then invoke from Claude Code with a trigger phrase such as:

- "scaffold agent docs for this repo"
- "write an AGENTS.md / ARCHITECTURE.md here"
- "make this repo agent-ready"

## Layout

```
harness-docs/
├── SKILL.md                      # skill entry point (read first)
├── assets/
│   └── template.html             # the canonical HTML shell — cp into every doc
├── scripts/
│   └── check-doc.sh              # asserts a doc embeds the shell (TOC, ::selection, …)
└── references/                   # everything the skill reads to decide what to do
    ├── principles.md
    ├── workflow-new-project.md
    ├── workflow-existing-project.md
    ├── claude-md-best-practices.md
    ├── html-style.md             # the *why*: palette + rules (CSS lives in the asset)
    ├── examples.md               # markdown AGENTS.md shapes to adapt
    └── examples/                 # 20-artifact HTML gallery (gold standard to adapt)
```

## How It Works

The skill **does not pour the whole `docs/` tree**. It **decides** what a repo needs: `AGENTS.md` + `ARCHITECTURE.html` are always created; every other doc is added only when there's real, repo-specific content for it (see `SKILL.md` → "What gets created"). The minimal output for a small repo is just those two files. Each HTML doc starts from one canonical shell (`assets/template.html`, copied verbatim), then its content is composed from the gallery.

When a doc is warranted, the skill **authors it in place** by adapting reference material:

- `AGENTS.md` (and nested `AGENTS.md`) — markdown, the agent-read source of truth. Adapt the shapes in `references/examples.md` (copy the shape, not the content).
- `ARCHITECTURE.html`, and any `index.html` / `docs/**` it decides to create — standalone single-file HTML in the warm aesthetic. The shell is **copied verbatim** from `assets/template.html` (`cp`, never retyped — that's what keeps the sticky TOC, `::selection`, and contrast-safe styles correct), then `<main>` is **composed from the gallery** in `references/examples/`, **always carrying over a visual** — a diagram, flowchart, chart, or panel. `scripts/check-doc.sh` verifies the shell survived.

`index.html` is created only when there are ≥2 HTML docs to tie together. Existing files are never overwritten. `docs/FRONTEND.html` is authored only for frontend projects (a `package.json` with a frontend framework dep, a top-level `index.html`, or `angular.json`). Any existing tool-specific agent docs (`CLAUDE.md`, `.cursorrules`, `GEMINI.md`, etc.) are detected so portable content can be migrated into `AGENTS.md` with your approval. Leave `<<PLACEHOLDER>>` markers for anything you can't fill yet.

## Philosophy in Four Lines

1. `AGENTS.md` is a **map**, not a manual. ~100 lines, markdown. Points at `docs/`.
2. `ARCHITECTURE.html` is a **codemap**. Names things, doesn't link.
3. `docs/` is the knowledge base — design decisions, exec plans, specs, third-party refs, generated artifacts — rendered as standalone HTML, with each file added only when there's real content for it (not poured up front).
4. `AGENTS.md` is the **portable source of truth**. `CLAUDE.md` and other tool-specific files stay thin and defer to it (`@AGENTS.md` import for Claude Code).

See `SKILL.md` for the full playbook.
