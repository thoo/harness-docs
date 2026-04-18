# Workflow: New Project

Use this flow when scaffolding docs into a fresh or near-empty repo.

## Prerequisites

- Empty (or near-empty) repo.
- You know: project name, one-sentence purpose, primary language, target deployment.
- The user has confirmed the repo root path. (Don't scaffold into `$PWD` blindly.)

## Steps

### 1. Confirm the scaffold target

Ask if ambiguous:

> "I'll scaffold `AGENTS.md`, `ARCHITECTURE.md`, and `docs/` into `<path>`. Existing files will be preserved. OK?"

### 2. Copy the template tree

One-shot:

```bash
bash scripts/scaffold.sh <repo-root>
```

Or manual:

```bash
cp templates/AGENTS.md <repo-root>/AGENTS.md
cp templates/ARCHITECTURE.md <repo-root>/ARCHITECTURE.md
cp -R templates/docs <repo-root>/docs
```

The script never overwrites existing files.

### 3. Fill `AGENTS.md`

Replace `<<PLACEHOLDER>>` markers:

- One-sentence project purpose.
- Install / build / test / lint commands. Leave a placeholder if unknown — don't invent.
- `Where things live` table: delete rows that don't apply.
- `Primary subsystems`: list what you know will exist (even if stubbed).
- `Never do`: ask the user for 1–3 hard constraints. "Don't skip auth", "don't read `process.env` outside `config.ts`", etc.
- `Owners`: at least one name per area, even if it's TBD.

**Hard rule:** ≤ ~100 lines. Cut rather than cram. If a section is begging to be bigger, it belongs in `docs/`.

### 4. Fill `ARCHITECTURE.md`

At this stage it's mostly a skeleton — but the skeleton is the point.

- **Overview:** one paragraph bird's-eye.
- **Codemap:** list every top-level directory you expect to exist, one paragraph each. OK if some don't exist yet — the doc documents the plan.
- **Invariants:** at least 2–3 absence-style rules the user cares about from day one.
- **Boundaries:** name any clear seams (frontend↔api, api↔db, service↔service).
- **Cross-cutting concerns:** logging, config, flags, telemetry, errors.

### 5. Stub every `docs/*.md`

For each top-level `docs/*.md` file, replace the placeholders with a one-sentence "why this doc exists" + one placeholder section. Agents skip empty files — a stub makes the structure discoverable.

For sub-folder index files (`design-docs/index.md`, `product-specs/index.md`, `exec-plans/README.md`), leave the template as-is; they describe the convention, not any specific content.

### 6. Commit

```
chore: scaffold AGENTS.md, ARCHITECTURE.md, docs/ tree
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
# Path resolution
grep -oE '`[^`]+\.md`' AGENTS.md | tr -d '`' | while read p; do
  [ -e "$p" ] || { echo "Missing: $p"; exit 1; }
done
```

## Common Mistakes

- **Trying to fill every `<<PLACEHOLDER>>` in one pass.** Placeholders that say "TBD" are fine — they signal unresolved questions to future readers.
- **Writing more than you know.** If the frontend stack isn't chosen yet, delete `FRONTEND.md` or leave it as a stub that says "TBD, will be filled when stack is chosen."
- **Deleting the `<<PLACEHOLDER>>` marker format.** They're useful — later linters can catch un-filled templates.
