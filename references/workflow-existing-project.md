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

**Tool-specific agent docs**

Check for files written for a specific AI tool:

```bash
ls -1 CLAUDE.md .cursorrules .github/copilot-instructions.md GEMINI.md .windsurfrules .aider.conf.yml 2>/dev/null
```

These are the single most important audit finding. If any exist, the team has already invested in agent-facing documentation. The default stance of this skill is:

**AGENTS.md is the portable source of truth.** Tool-specific files should be _thin_, holding only content that genuinely pertains to one tool. When the skill finds a fat CLAUDE.md (or equivalent) full of portable content, the right move is to propose a migration to AGENTS.md / `docs/`, not to leave a duplicate in place.

Capture for each tool-specific file:

- **Portable content** — schema, conventions, directory structure, invariants, never-do rules, architectural facts. Works for any agent. **Migration target.**
- **Tool-specific content** — slash commands, hooks, IDE-specific flags, model selection, tool-specific workflows. **Stays in place.**
- **Authority** — after migration, AGENTS.md is authoritative; tool-specific files only override within their tool's scope.

### 1a. Propose migration (approval required)

Before editing or deleting any tool-specific file, present a plan to the user and wait for explicit approval. The plan should be a short list:

- What moves: each portable section → its destination (`AGENTS.md`, `docs/DESIGN.html`, `docs/design-docs/...`, etc.).
- What stays: each tool-specific section, with a one-line reason.
- What the tool-specific file looks like after: either a pointer stub (see below) or a thinned file containing only the "stays" sections.

This skill does not write these stubs. You — the agent applying this skill — edit the tool-specific file directly once the user approves, applying the shape shown below.

**Pointer stub pattern (agent-written, post-approval).** After migration, leave a minimal `CLAUDE.md` (or equivalent) that defers to `AGENTS.md`. For Claude Code, the correct shape is an `@AGENTS.md` import — a real import that Claude Code expands into context at session start, _not_ a prose "see AGENTS.md" line:

```markdown
<!-- CLAUDE.md -->

@AGENTS.md

## Claude Code

<!-- Claude Code–specific additions below: slash commands, hooks, -->
<!-- plan mode hints, model preferences. Keep this section small. -->
```

This is the pattern the official Claude Code docs recommend for repos that use AGENTS.md. See `references/claude-md-best-practices.md` for the full rubric (mechanics, what stays, drift prevention, `.claude/rules/` for path-scoped rules).

For other tools, use the equivalent deferral syntax or a brief prose pointer (none of them support `@`-style imports today, so content will either live alongside AGENTS.md or be cross-linked only):

- `.cursorrules` — `# Project docs live in AGENTS.md. See that file.`
- `GEMINI.md` — same prose pointer.
- `.windsurfrules` — same.
- `.aider.conf.yml` — prose comment at top; tool-specific YAML keys below.

Suggest this pattern to the user as part of the migration plan. If absolutely nothing tool-specific remains and the user prefers deleting the stub, that's fine too — ask.

**Never migrate silently.** If the user declines, fall back to the older cross-link-only stance: AGENTS.md points at CLAUDE.md via the "Tool-Specific Agent Docs" section and content is not moved.

### 2. Write `ARCHITECTURE.html` first

This gives you a codemap to hang everything else on. Do it in one sitting. Start the file with `cp assets/template.html ARCHITECTURE.html` (never hand-write the CSS), then compose: adapt `examples/04-code-understanding.html` and **borrow the module/data-flow diagram from `examples/13-flowchart-diagram.html`** so the architecture is shown, not just described, mixing in other examples as needed. See `html-style.md` for the aesthetic; run `bash scripts/check-doc.sh ARCHITECTURE.html` when done.

For each top-level directory, write one paragraph: what it is + entry point. If you can't explain a directory in a paragraph, that's a signal it needs deeper docs later (→ `docs/design-docs/`), not that `ARCHITECTURE.html` should grow.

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

- `ARCHITECTURE.html`
- Any existing `README.md`, `CONTRIBUTING.md`, `docs/*` (use their existing paths).
- Tool-specific agent docs found in the audit (`CLAUDE.md`, `.cursorrules`, etc.) via the Tool-Specific Agent Docs section.
- New `docs/` stubs you're creating.

Don't migrate content into `docs/` yet — just point. This keeps the first PR small and reviewable.

**Rule of thumb for CLAUDE.md / equivalents (post-migration):** AGENTS.md owns portable content. Tool-specific files contain only what's tool-specific (slash commands, hooks, IDE flags) and begin with a pointer to AGENTS.md. If the user declined migration in step 1a, AGENTS.md instead cross-links to the full tool-specific file and does not duplicate its contents.

### 4. Create earned `docs/` — only where the audit found content

Don't pour the tree. Map what step 1 surfaced onto `SKILL.md` → "What gets created": existing security notes → `docs/SECURITY.html`, runbooks/SLOs → `docs/RELIABILITY.html`, an ADR folder → `docs/design-docs/`, a roadmap → `docs/PLANS.html`, and so on. Create a doc only when you have ≥1 real section for it; skip the rest (their absence is correct until content exists). Never overwrite existing files.

For each doc you create, `cp assets/template.html <target>`, then compose from the gallery (mapping in `SKILL.md` → "Authoring the HTML"): open with a "why this doc exists" lede, write one real section, and **carry over at least one visual** from an example — diagram, chart, panel, or table — so the page isn't a wall of prose. Run `bash scripts/check-doc.sh <target>`. Create `index.html` only if ≥2 HTML docs exist, linking only docs that exist.

### 5. Incremental migration (over time, not in one PR)

As relevant work touches each area:

- `CONTRIBUTING.md` conventions → split across `docs/DESIGN.html` + `docs/QUALITY_SCORE.html`.
- Security notes → `docs/SECURITY.html`.
- Runbooks / SLOs → `docs/RELIABILITY.html`.
- Architecture diagrams → link from `ARCHITECTURE.html` (by filename), keep in `docs/design-docs/`.
- Feature docs → `docs/product-specs/`.

Leave `README.md` as the human-facing intro. Add a single line near the top: "For contributors and agents: see `AGENTS.md` and `ARCHITECTURE.html`."

Update `AGENTS.md` pointers as content moves.

### 6. Add nested `AGENTS.md`

For every subsystem with its own toolchain, drop a `<subsystem>/AGENTS.md` by adapting the nested `AGENTS.md` shape in `examples.md`. Triggers:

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
- **Writing ARCHITECTURE.html as a tutorial.** It's a reference. Readers are engineers, not beginners.
- **Big-bang migration PR.** Scaffold + pointer-only AGENTS.md in one PR; migrate content over subsequent PRs.
- **Missing the "never" rules.** Greps that turn up zero matches are gold — write them down as invariants.
