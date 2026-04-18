# SECURITY

Non-negotiable rules. If you are about to break one of these, stop and ask.

## Secrets

- Never commit secrets. Use `<<SECRET_MANAGER>>`.
- Rotate `<<KEY>>` via `<<PROCESS>>`.
- `.env` files are gitignored; `.env.example` is not.

## Auth

- All endpoints are authed by default. Opting out requires being listed in `<<PUBLIC_ROUTES>>`.
- Session tokens live in `<<STORAGE>>`, never in URL query strings or logs.
- <<AUTH_LIBRARY>> is the only module permitted to issue tokens.

## Input Validation

- Validate at the API boundary. Never trust the client.
- SQL is always parameterized. No string interpolation into queries.
- File uploads go through `<<UPLOAD_PIPELINE>>`; never write directly to disk.

## Dependencies

- Review new production dependencies with the security owner.
- CI runs `<<VULN_SCANNER>>`; block merge on high/critical.

## Reporting

- Suspected vulnerability → `<<CHANNEL>>`. Do not file public issues for security bugs.

---

*Owner: <<NAME>>. Revisit on any incident and at least 2×/yr.*
