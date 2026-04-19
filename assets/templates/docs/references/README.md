# References

Third-party documentation packaged for model consumption. Typical naming: `<tool>-llms.txt` (following the `llms.txt` convention).

## Examples

- `design-system-reference-llms.txt`
- `<library>-llms.txt`
- `<framework>-llms.txt`

## Why This Folder Exists

External docs are often too large, too scattered, or too marketing-y to drop into an agent's context. A packaged `-llms.txt` is a focused dump of the parts we actually use — regenerated when the upstream version moves.

## When to Add a File Here

- A library you depend on has docs the model keeps getting wrong.
- A design system / style guide that lives outside this repo.
- A protocol or spec referenced across multiple subsystems.

## When to Regenerate

- Upstream minor/major version bump.
- An agent repeatedly misuses the API — the reference is stale.

---

*Keep the raw source URL in a comment at the top of each file so regeneration is reproducible.*
