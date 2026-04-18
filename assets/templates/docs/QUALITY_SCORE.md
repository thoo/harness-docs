# QUALITY_SCORE

How we judge whether a change is good. Used at PR review time and when an agent self-evaluates its work.

## Hard Gates (must pass)

- Tests pass.
- Lint clean.
- Types check.
- No new warnings.
- No new TODOs without an issue link.

## Soft Gates (should pass)

- PR size reasonable (< <<SIZE>> lines).
- Changelog updated if user-facing.
- New public APIs documented in `docs/`.
- Test coverage not materially worse.

## Rubric

**+ Positive signals**

- Adds a test that would have caught a past bug.
- Removes more code than it adds.
- Makes an invariant explicit (new comment, new assertion, new type).
- Improves a name without changing behavior.

**− Negative signals**

- New silent fallback / swallowed error.
- Duplication of an existing helper.
- Reaches across a boundary documented in `ARCHITECTURE.md`.
- Inline implementation detail that should live in `docs/`.

---

*Owner: <<NAME>>. Revisit when review friction becomes a recurring complaint.*
