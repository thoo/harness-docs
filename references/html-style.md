# HTML style — the warm "Anthropic" aesthetic (the _why_)

Every human-facing doc (`ARCHITECTURE.html`, `index.html`, `docs/**`) is **one
self-contained `.html` file** in this warm aesthetic: all CSS in a `<style>` tag,
one inline `<script>`, no network, no fonts, no frameworks. It opens by
double-click.

**The shell lives in `assets/template.html`** — the `<head>`, the whole `<style>`,
the `.layout`/TOC markup, and the scroll-spy `<script>`. To make a doc:

```bash
cp assets/template.html <target>.html     # then fill the <!-- … --> slots
bash scripts/check-doc.sh <target>.html   # confirm the shell survived
```

Then compose the `<main>` content from `references/examples/` (see `SKILL.md` →
"Authoring the HTML").

**Do not retype or re-derive the CSS** — not from this document, not from memory.
Copying the asset is what guarantees every doc gets the sticky table of contents,
the `::selection` colour, the contrast-safe accent, and the `a.card` anti-fill
guard. (Re-deriving from memory is exactly how docs end up missing those.) The TOC
builds itself from the page's `<h2>`/`<h3>` and auto-hides on pages with none, so
the one template works for every doc.

This file explains the aesthetic so it's used well — palette, rules, and an
optional texture. The canonical CSS itself lives **only** in `assets/template.html`.

## Rules (the few things to get right)

- **Copy `assets/template.html`; never hand-write the CSS.** A doc written from
  memory drops the TOC, `::selection`, and the `a.card` guard — the recurring bug.
- **Warm, never cold.** Light is `--ivory` (never `#fff`); dark is warm near-black.
  One accent — `--clay` — for links, the key number, an emphasized word.
- **Never solid-fill a block with `--clay`** (text on it fails contrast). For an
  emphasized / featured block use `class="fill-accent"` — a soft clay tint with
  dark text and a clay edge, always legible. For inline callouts use `.note`
  (clay) / `.warn` (rust). All highlighted surfaces are light tints, never solid clay.
- **Lead with a visual.** Put the page's main diagram / chart / SVG in a `<figure>`
  near the top. A doc that is a wall of prose is missing the point.
- **Top:** `.eyebrow` + `<h1>` + `.lede` (one line on why the doc exists).
  **Bottom:** `<hr>` + `<footer>` (owner · revisit cadence).
- **Placeholders:** wrap unknowns in `<span class="ph">&lt;&lt;TODO&gt;&gt;</span>`.
- **Cross-links** point at sibling `.html` files, not `.md`.
- For the `index.html` landing page, keep the `<!-- harness-docs:doc-index -->`
  marker comment as the first line after `<!DOCTYPE html>`.

## Palette (quick reference)

| Token                         | Use                                          |
| ----------------------------- | -------------------------------------------- |
| `--clay`                      | the one accent: links, key value, emphasis   |
| `--olive` / `--rust`          | good·done / bad·error                        |
| `--tint-clay` / `--tint-rust` | soft fills: `.fill-accent`, `.note`, `.warn` |
| `--ivory` / `--paper`         | page / card surface                          |
| `--g500` / `--g700`           | muted label / body text                      |

## Optional: paper grain (atmosphere)

For docs that want more tactile paper, add this inside `<head>` after the
template's `<style>` and keep opacity low — it should be felt, not seen. It is
self-contained (inline SVG turbulence, no network) and removed in print.

```css
body::before {
  content: "";
  position: fixed;
  inset: 0;
  z-index: -1;
  pointer-events: none;
  opacity: 0.035;
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='180' height='180'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.85' numOctaves='2'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E");
}
@media print {
  body::before {
    display: none;
  }
}
```
