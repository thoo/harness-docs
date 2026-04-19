# RELIABILITY

Service-level objectives and error-handling conventions.

## SLOs

| Endpoint / Surface | p99 latency  | Availability |
| ------------------ | ------------ | ------------ |
| `<<ENDPOINT_1>>`   | <<TARGET>>   | <<TARGET>>   |
| `<<ENDPOINT_2>>`   | <<TARGET>>   | <<TARGET>>   |

## Error Budget

- Budget: <<POLICY>> (e.g. "30 min downtime / month").
- Burn-rate alerts at <<THRESHOLDS>>.
- When budget is exhausted: <<ACTION>> (e.g. "freeze non-critical merges").

## Error Handling

- Never `except:` bare. Always narrow to a specific exception type.
- Prefer fail-fast over silent fallback. Fallbacks must be explicit and tested.
- Errors crossing a service boundary must be serialized to the documented contract (see `ARCHITECTURE.md` → Boundaries).

## Observability

- Logging: <<PATTERN>> (structured, trace-id, level).
- Metrics: <<SYSTEM>>.
- Tracing: <<SYSTEM>>.

## Runbooks

- On-call entry point: <<LINK_OR_LOCATION>>.
- Runbooks: `<<LOCATION>>` (per-incident playbooks).

---

*Owner: <<NAME>>. Revisit after major incidents and at least 2×/yr.*
