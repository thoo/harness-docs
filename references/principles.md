# Principles

Two source articles. Read the relevant one before making a judgment call.

## From OpenAI — "Harness Engineering"

1. **AGENTS.md is a map, not a manual.** OpenAI shrank theirs from ~1000 lines to ~100. A giant instruction file crowds out task + code + relevant docs in the model's context window.
2. **Progressive disclosure.** The agent starts with a small stable entry point and is taught where to look next, rather than being overwhelmed up front.
3. **`docs/` is the knowledge base.** AGENTS.md points; `docs/` answers.
4. **Mechanical enforcement.** Linters and CI validate cross-links, structure, and currency. A doc-gardening agent can open PRs to fix stale docs.
5. **Layered precedence.** Global (`~/.codex/AGENTS.md`) < repo root < subdirectory. Codex walks from root to cwd; closer files win. `AGENTS.override.md` exists as an escape hatch.
6. **Nested AGENTS.md for subsystems.** Each subsystem with a distinct stack gets its own.
7. **Docs as first-class artifacts.** Exec plans, design docs, product specs all live under `docs/` and are reviewed alongside code.

## From matklad — "ARCHITECTURE.md"

1. **The 10× problem.** It takes 2× more time to write a patch when you're unfamiliar with a project — but 10× more time to figure out *where* the code should go. ARCHITECTURE.md attacks the 10×.
2. **Codemap, not atlas.** "A map of a country, not an atlas of maps of its states." Describe the shape at module granularity, no deeper.
3. **Answer two questions.** Where is the thing that does X? What does the thing I'm looking at do?
4. **Name, don't link.** Links rot. Names are greppable.
5. **Invariants as absences.** "X never calls Y" is more valuable than "X calls Y".
6. **Boundaries.** Name the seams between systems and what each seam guarantees.
7. **Brief.** Every contributor reads it. Make it worth reading. Aim for a single sitting.
8. **Reflect, don't sync.** Revisit 1–2× a year. Only include things that don't change often.
9. **No implementation detail.** That belongs in code comments or separate design docs.

## Reconciling the Two

These two documents are complementary, not redundant:

| File              | Purpose                          | Answers                                      |
| ----------------- | -------------------------------- | -------------------------------------------- |
| `AGENTS.md`       | Operating instructions           | How do I work in this repo?                  |
| `ARCHITECTURE.md` | Structural map                   | How is this repo put together?               |
| `docs/`           | Everything deeper                | Why, when, what else?                        |

AGENTS.md says *how to work*. ARCHITECTURE.md says *how it's built*. Everything else lives under `docs/`.

## Anti-Patterns

- **The 1000-line AGENTS.md.** Crowds out the task. Split into `docs/`.
- **ARCHITECTURE.md as tutorial.** Readers are engineers, not beginners. Keep it terse and reference-shaped.
- **Continuous sync.** Don't try to keep docs mirror-synced with code. Reflect periodically.
- **Link-heavy codemap.** Broken links after the first rename. Use names; trust grep.
- **Positive-only invariants.** "X uses Y" is obvious from the code. "X never uses Y" is the non-trivial constraint worth writing down.
- **Deleting existing docs on migration.** Cross-reference instead; migrate over weeks, not in one PR.
- **Empty stubs.** Codex / Claude skip empty files. Always write at least a one-sentence "why this doc exists".
