# Workflow: Existing Project

Use this flow when adding docs to a repo with established code and history.

## Prerequisites

- Codebase with some history. Probably has `README.md`, maybe `CONTRIBUTING.md`, maybe `docs/`, maybe inline comments.
- **Do not delete anything.** Cross-reference, don't replace. Migration is incremental.

## Steps

### 1. Audit

Produce a written audit (use `TodoWrite` to structure it) covering:

**Structure**

```bash
ls -d */                                    # top-level dirs
find . -maxdepth 3 -type d -not -path '*/node_modules/*' -not -path '*/.git/*'
```

**Existing docs**

```bash
find . -iname '*.md' -not -path '*/node_modules/*' -not -path '*/.git/*'
```

Cluster them: human-facing (`README.md`), contributor-facing (`CONTRIBUTING.md`), architectural (anything describing structure), operational (runbooks), changelog, miscellaneous.

**Commands**

Check `Makefile`, `package.json` scripts, `pyproject.toml`, `Justfile`, `Taskfile.yml`, `bin/`, and any `CONTRIBUTING.md` for build/test/lint commands.

**Constraints**

Skim `README.md`, `CONTRIBUTING.md`, and top-level inline comments for "do not" / "must" rules. Capture them verbatim.

**Subsystems with distinct stacks**

Look for: separate `package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`; different languages; independent deployable targets. Each one is a candidate for its own `AGENTS.md`.

### 2. Write `ARCHITECTURE.md` first

This gives you a codemap to hang everything else on. Do it in one sitting.

For each top-level directory, write one paragraph: what it is + entry point. If you can't explain a directory in a paragraph, that's a signal it needs deeper docs later (→ `docs/design-docs/`), not that `ARCHITECTURE.md` should grow.

**Finding invariants:**

```bash
# what does X never import?
grep -rL "import.*<module_X>" src/<candidate_layer>/

# what only one place does something?
grep -rln "process.env" src/   # should ideally be one file
grep -rln "fetch(" src/         # should ideally route through one client
```

Patterns that appear in exactly one place are invariant candidates. Write them as absences.

**Finding boundaries:**

Look for serialization (JSON, protobuf), type boundaries (TS↔Python), process boundaries (RPC, queues), DB adapters. Each is a seam — name it.

### 3. Write `AGENTS.md` as a thin map

Point it at:

- `ARCHITECTURE.md`
- Any existing `README.md`, `CONTRIBUTING.md`, `docs/*` (use their existing paths).
- New `docs/` stubs you're creating.

Don't migrate content into `docs/` yet — just point. This keeps the first PR small and reviewable.

### 4. Scaffold `docs/`

Run the scaffolder (or copy manually). It won't touch existing files. Stub the new files with "why this doc exists" + one placeholder section.

### 5. Incremental migration (over time, not in one PR)

As relevant work touches each area:

- `CONTRIBUTING.md` conventions → split across `docs/DESIGN.md` + `docs/QUALITY_SCORE.md`.
- Security notes → `docs/SECURITY.md`.
- Runbooks / SLOs → `docs/RELIABILITY.md`.
- Architecture diagrams → link from `ARCHITECTURE.md` (by filename), keep in `docs/design-docs/`.
- Feature docs → `docs/product-specs/`.

Leave `README.md` as the human-facing intro. Add a single line near the top: "For contributors and agents: see `AGENTS.md` and `ARCHITECTURE.md`."

Update `AGENTS.md` pointers as content moves.

### 6. Add nested `AGENTS.md`

For every subsystem with its own toolchain, drop a `<subsystem>/AGENTS.md` based on `templates/AGENTS.subdir.md`. Triggers:

- Separate `package.json` / `pyproject.toml` / `Cargo.toml`.
- Different language.
- Distinct deploy target.
- Distinct oncall rotation.

Keep the nested file narrow: only local rules, stack, layout. Refer up to root for anything shared.

### 7. Enforce mechanically

Same checks as the new-project workflow — line limit, link-check, regen-check in CI.

## Common Mistakes

- **Inventing architecture the code doesn't have.** Describe what exists, not what you wish existed. Save aspirations for a design doc.
- **Growing AGENTS.md** to include every convention you find. It's a map; push conventions into `docs/`.
- **Deleting existing docs.** Migrate by cross-reference first, then archive later.
- **Writing ARCHITECTURE.md as a tutorial.** It's a reference. Readers are engineers, not beginners.
- **Big-bang migration PR.** Scaffold + pointer-only AGENTS.md in one PR; migrate content over subsequent PRs.
- **Missing the "never" rules.** Greps that turn up zero matches are gold — write them down as invariants.
