# Tech Debt Tracker

Debt accumulated during execution. Reviewed monthly. Pay down when a relevant plan passes through the area.

| Date       | Item                            | Introduced by       | Owner    | Severity |
| ---------- | ------------------------------- | ------------------- | -------- | -------- |
| YYYY-MM-DD | <<SHORT_DESCRIPTION>>           | `<<PLAN_OR_PR>>`    | <<NAME>> | low/med/high |
|            |                                 |                     |          |          |

## Severity Guide

- **high** — user-visible, blocks other work, or a security/correctness smell.
- **med** — costs time on every related change.
- **low** — cosmetic, would-be-nice.

## Payback Rules

- High-severity items pair with any plan that touches the same area.
- Low/med items get one dedicated sweep per quarter.

---

*If an item sits here > 6 months untouched, decide: fix it, or delete the entry and accept it.*
