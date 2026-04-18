# Core Beliefs

Invariants the design docs in this folder are allowed to take for granted. If one of these changes, expect cascading revisions.

## Beliefs

- <<BELIEF_1>> — e.g. "state is eventually consistent; we do not attempt linearizability."
- <<BELIEF_2>> — e.g. "we target ≤10K concurrent users; we do not optimize for 10M."
- <<BELIEF_3>> — e.g. "data belongs to the user; we never train on it."
- <<BELIEF_4>>

## When a Belief Changes

1. Open a design doc proposing the new belief.
2. Identify existing design docs that depend on the old belief.
3. Either revise them or add a migration note.
4. Update this file.

---

*Owner: <<NAME>>. This is the load-bearing file for everything in `design-docs/`.*
