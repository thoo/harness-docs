# ARCHITECTURE.md

This document is a **codemap**. It answers two questions for new contributors:

1. Where is the thing that does X?
2. What does the thing I'm looking at do?

It is not an exhaustive manual. It is updated a couple of times a year, not continuously. Prefer naming files / modules / types by name over linking — links rot, names are greppable.

## Overview

<<PROJECT_NAME>> is <<ONE_PARAGRAPH_BIRDS_EYE>>.

Bird's-eye view: <<WHAT_THE_SYSTEM_DOES>>, for <<USERS>>, deployed on <<DEPLOY_TARGET>>.

## Codemap

A map of a country, not an atlas of maps of its states. Module granularity; no deeper.

### `<<TOP_DIR_1>>/`
<<ONE_OR_TWO_SENTENCES_ON_WHAT_THIS_IS>>. Entry point: `<<FILE_OR_MODULE>>`. Owns <<RESPONSIBILITY>>.

### `<<TOP_DIR_2>>/`
<<ONE_OR_TWO_SENTENCES>>. Entry point: `<<FILE>>`.

### `<<TOP_DIR_3>>/`
<<ONE_OR_TWO_SENTENCES>>.

### `<<TOP_DIR_4>>/`
<<ONE_OR_TWO_SENTENCES>>.

## Architectural Invariants

State invariants as **absences** where you can — it's more useful to know what the system refuses to do than what it does.

- `<<LAYER_A>>` never imports `<<LAYER_B>>`.
- All external I/O goes through `<<MODULE>>`; nothing else calls the network.
- `<<COMPONENT>>` is single-threaded; do not spawn inside it.
- Nothing reads `process.env` / environment variables outside `<<CONFIG_MODULE>>`.
- <<OTHER_INVARIANT>>

## Boundaries

Places where distinct systems meet. Crossing these usually constrains what's possible.

- **<<BOUNDARY_1>>** — separates <<A>> from <<B>>. Contract: <<WHAT_IS_GUARANTEED>>.
- **<<BOUNDARY_2>>** — separates <<A>> from <<B>>. Contract: <<WHAT_IS_GUARANTEED>>.
- **<<BOUNDARY_3>>** — separates <<A>> from <<B>>. Contract: <<WHAT_IS_GUARANTEED>>.

## Cross-Cutting Concerns

System-wide patterns and dependencies.

- **Logging:** <<HOW>>.
- **Config:** <<HOW>>.
- **Feature flags:** <<HOW>>.
- **Telemetry:** <<HOW>>.
- **Error handling:** <<HOW>>.
- **Auth:** <<HOW>>.

---

*Updated: <<YYYY-MM-DD>>. Revisit ~2×/yr. Only describe things unlikely to change often.*
