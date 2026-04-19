# FRONTEND

Conventions for the frontend. If there is no frontend in this repo, delete this file.

## Stack

- Framework: <<FRAMEWORK>>
- State management: <<STATE_MGMT>>
- Styling: <<STYLING>>
- Build tool: <<BUILD_TOOL>>
- Testing: <<TEST_TOOL>>

## Directory Layout

- `src/components/` — <<WHAT>>
- `src/pages/` (or `src/app/`) — <<WHAT>>
- `src/lib/` — <<WHAT>>
- `src/hooks/` — <<WHAT>>
- `src/styles/` — <<WHAT>>

## Conventions

- Components use <<PATTERN>> (e.g. "function components + hooks, no class components").
- No inline styles except for <<EXCEPTION>>.
- All network I/O via `<<CLIENT_MODULE>>`; do not call `fetch` directly.
- Forms use <<LIBRARY>>.
- i18n keys in `<<LOCATION>>`; never hardcode user-facing strings.

## Never Do

- <<CONSTRAINT_1>>
- <<CONSTRAINT_2>>

---

*Design-system tokens live in <<WHERE>>. For cross-cutting product principles see `PRODUCT_SENSE.md`.*
