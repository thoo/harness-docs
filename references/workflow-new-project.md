# Workflow: New Project

Use this flow when scaffolding docs into a fresh or near-empty repo.

## Prerequisites

- Empty (or near-empty) repo.
- You know: project name, one-sentence purpose, primary language, target deployment.
- The user has confirmed the repo root path. (Don't scaffold into `$PWD` blindly.)

## Steps

### 1. Confirm the scaffold target

Ask if ambiguous:

> "I'll scaffold `AGENTS.md` (markdown), `ARCHITECTURE.html`, and an HTML `docs/` tree into `<path>`. Existing files will be preserved. OK?"

### 2. Core first, then earn the rest

There is no template tree to copy, and you do **not** pour the whole `docs/` tree. Author the two Core files every repo gets — `AGENTS.md` (step 3) and `ARCHITECTURE.html` (step 4) — then create `index.html` and any `docs/**` only when they're earned (step 5). Never overwrite an existing file — check first. See `SKILL.md` → "What gets created" for the Core-vs-earned split.

### 3. Author `AGENTS.md`

Adapting the `examples.md` shape, fill in:

- One-sentence project purpose.
- Install / build / test / lint commands. Leave a `<<PLACEHOLDER>>` if unknown — don't invent.
- `Where things live` table: keep only the rows that apply.
- `Primary subsystems`: list what you know will exist (even if stubbed).
- `Never do`: ask the user for 1–3 hard constraints. "Don't skip auth", "don't read `process.env` outside `config.ts`", etc.
- `Owners`: at least one name per area, even if it's TBD.

**Hard rule:** ≤ ~100 lines. Cut rather than cram. If a section is begging to be bigger, it belongs in `docs/`.

### 4. Author `ARCHITECTURE.html`

Start the file by copying the shell: `cp assets/template.html <repo>/ARCHITECTURE.html`
(never hand-write the CSS). Then compose the codemap from the gallery — adapt
`examples/04-code-understanding.html` and **borrow its visual codemap** by pulling
the module/data-flow diagram from `examples/13-flowchart-diagram.html`, mixing in
others (`10-svg-illustrations`, `11-status-report`, …) as the architecture needs.
Fill the `<!-- … -->` slots; leave `<span class="ph">&lt;&lt;...&gt;&gt;</span>`
placeholders for anything you can't fill yet. Run `bash scripts/check-doc.sh <file>`
when done.

- **Overview:** one paragraph bird's-eye.
- **Codemap:** list every top-level directory you expect to exist, one paragraph each. OK if some don't exist yet — the doc documents the plan.
- **Invariants:** at least 2–3 absence-style rules the user cares about from day one.
- **Boundaries:** name any clear seams (frontend↔api, api↔db, service↔service).
- **Cross-cutting concerns:** logging, config, flags, telemetry, errors.

### 5. Decide, then author only the earned `docs/*.html`

Walk `SKILL.md` → "What gets created" against what you actually know (ask the user: security surface? deployed service? roadmap? product principles?). Create a doc **only** when you can fill it with ≥1 real, repo-specific section right now. Green-field repos usually warrant few or none — that's expected; don't pre-create stubs.

For each doc you do create, `cp assets/template.html <target>` (never hand-write the CSS), then compose from the gallery (mapping in `SKILL.md` → "Authoring the HTML"): open with a "why this doc exists" lede, and write at least one real section. **Carry over at least one visual from an example** — a diagram, chart, panel, or table — so the page reads like the gallery, not a wall of text. Run `bash scripts/check-doc.sh <target>` afterward.

Only when a folder actually has entries do its index files exist (`design-docs/index.html`, `product-specs/index.html`, `exec-plans/README.html`) — a short catalogue page, adapted from `examples/index.html`.

Create the root `index.html` only once **≥2** human-facing HTML docs exist; link only docs that exist, and keep `AGENTS.md`'s "Where Things Live" table to docs that exist. If `ARCHITECTURE.html` is the lone HTML doc, skip `index.html` and link it from `AGENTS.md`.

### 6. Commit

```
chore: scaffold AGENTS.md + ARCHITECTURE.html + docs/ HTML tree
```

### 7. Add CI enforcement (recommended)

Add a check (GitHub Action, pre-commit hook, or Makefile target) that verifies:

- `AGENTS.md` is ≤ 150 lines (hard), warns above 100 (soft).
- Every path reference in `AGENTS.md` resolves to a real file/dir.
- `docs/generated/*` matches fresh regen output (diff must be empty).

A simple starter check:

```bash
# Line limit
[ "$(wc -l < AGENTS.md)" -le 150 ] || { echo "AGENTS.md exceeds 150 lines"; exit 1; }
# Path resolution (AGENTS.md points at .md and .html targets)
grep -oE '`[^`]+\.(md|html)`' AGENTS.md | tr -d '`' | while read p; do
  [ -e "$p" ] || { echo "Missing: $p"; exit 1; }
done
```

## Common Mistakes

- **Trying to fill every `<<PLACEHOLDER>>` in one pass.** Placeholders that say "TBD" are fine — they signal unresolved questions to future readers.
- **Creating a doc you can't fill.** If there's no real content for `SECURITY.html`, `FRONTEND.html`, etc. yet, **don't create it** — its absence is correct until content exists. Don't leave "TBD, will fill later" stub files.
- **Deleting the `<<PLACEHOLDER>>` marker format.** They're useful — later linters can catch un-filled stubs.
- **Authoring HTML from scratch.** Always start from the closest `examples/` file and adapt it; a page with no diagram, chart, or panel is a sign you skipped this step.
