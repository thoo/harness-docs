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
│   └── templates/                # copy-ready files with <<PLACEHOLDER>> markers
│       ├── AGENTS.md             # markdown (agent-read source of truth)
│       ├── AGENTS.subdir.md      # markdown
│       ├── index.html            # landing page tying all HTML docs together
│       ├── ARCHITECTURE.html     # standalone HTML
│       └── docs/                 # standalone HTML docs
├── references/                   # deep-dive guidance loaded on demand
│   ├── principles.md
│   ├── workflow-new-project.md
│   ├── workflow-existing-project.md
│   ├── claude-md-best-practices.md
│   ├── html-style.md             # standalone warm-aesthetic HTML guide
│   ├── examples.md
│   └── examples/                 # 20-artifact HTML gallery (gold standard to adapt)
└── scripts/
    └── scaffold.sh               # scaffold.sh <repo-root>
```

Convention: `assets/` holds files that get copied _into_ target repos (not loaded into Claude's context). `references/` holds docs Claude reads _to decide what to do_.

## One-Shot Scaffold

```bash
bash scripts/scaffold.sh /path/to/repo [--with-frontend | --no-frontend]
```

Copies the `assets/templates/` tree into the target — `AGENTS.md` (and nested `AGENTS.md`) as markdown, `index.html` (a landing page that ties every HTML doc together), `ARCHITECTURE.html`, and everything under `docs/` as standalone single-file HTML in the warm aesthetic (see `references/html-style.md`). The human-facing HTML is authored by adapting the closest of the 20 gallery examples in `references/examples/`. Existing files are preserved (never overwritten). Auto-detects frontend projects by inspecting `package.json` for common frontend framework dependencies (React, Vue, Svelte, Next, Nuxt, Astro, Angular, SolidJS, Preact, Remix, SvelteKit), a top-level `index.html`, or `angular.json`, to decide whether to scaffold `docs/FRONTEND.html`; override with `--with-frontend` / `--no-frontend`. Reports any existing tool-specific agent docs (`CLAUDE.md`, `.cursorrules`, `GEMINI.md`, etc.) so you know what to cross-link or propose migrating. After scaffolding, fill in the `<<PLACEHOLDER>>` markers.

## Philosophy in Four Lines

1. `AGENTS.md` is a **map**, not a manual. ~100 lines, markdown. Points at `docs/`.
2. `ARCHITECTURE.html` is a **codemap**. Names things, doesn't link.
3. `docs/` is the knowledge base — design decisions, exec plans, specs, third-party refs, generated artifacts — rendered as standalone HTML.
4. `AGENTS.md` is the **portable source of truth**. `CLAUDE.md` and other tool-specific files stay thin and defer to it (`@AGENTS.md` import for Claude Code).

See `SKILL.md` for the full playbook.
