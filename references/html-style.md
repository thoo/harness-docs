# HTML style — the warm "Anthropic" aesthetic (standalone)

This reference is **self-contained**: everything needed to author or maintain the
scaffolded HTML docs lives here. The harness-docs skill does not depend on any
other skill. When you create or edit a scaffolded `.html` file (`ARCHITECTURE.html`,
`docs/**/*.html`), match the tokens and structure below so the whole docs tree
reads as one cohesive, paper-like set of pages.

Every scaffolded doc is **one self-contained file**: all CSS in a `<style>` tag,
no external links, no CDNs, no fonts, no frameworks. It opens by double-click and
runs from `file://`. This is deliberate — a docs tree where every page is portable
and dependency-free survives being copied, zipped, or opened offline.

## The look in one paragraph

Warm off-white (`--ivory`) page, never pure white. One accent — clay/terracotta
(`--clay`) — used sparingly for what matters: links, the one key number, an
emphasized word. Olive = good, rust = bad. Serif headings at weight 500 with tight
tracking; system-sans body capped at a readable measure; monospace for eyebrows,
labels, code, file names, and badges. Cards are white with a `1.5px solid #D1CFC5`
border and `14px` radius. Quiet, considered, paper-like — not a Bootstrap dashboard.

## Tokens — paste this `:root` (+ dark override) verbatim into every file

The light values are the warm signature. The `@media (prefers-color-scheme: dark)`
block re-defines the _same_ token names with a warm dark palette, so the entire
body CSS below is theme-agnostic — it only ever reads `var(--token)`. This is the
robust dark-mode pattern (works wherever `color-scheme` does, Baseline 2022), and
avoids per-property `light-dark()` duplication. The body declares
`color-scheme: light dark` so native UI (scrollbars, form controls, canvas)
follows the system theme too; pair it with `<meta name="color-scheme" content="light dark">`
in the `<head>` to avoid a flash of un-themed content.

```css
:root {
  --ivory: #faf9f5;
  --paper: #ffffff;
  --slate: #141413;
  --clay: #d97757;
  --clay-d: #b85c3e;
  --oat: #e3dacc;
  --olive: #788c5d;
  --rust: #b04a3f;
  --sky: #6a8caf;
  --g100: #f0eee6;
  --g200: #e6e3da;
  --g300: #d1cfc5;
  --g500: #87867f;
  --g700: #3d3d3a;
  --tint-clay: #fbeee7;
  --tint-rust: #fbedeb; /* soft callout fills */
  --serif: ui-serif, Georgia, "Times New Roman", Times, serif;
  --sans: system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
  --mono: ui-monospace, "SF Mono", Menlo, Monaco, Consolas, monospace;
  color-scheme: light dark;
}
@media (prefers-color-scheme: dark) {
  :root {
    --ivory: #1c1b17;
    --paper: #252319;
    --slate: #ece9e0; /* warm dark paper */
    --clay: #e08a6b;
    --clay-d: #c96f4f;
    --oat: #3a372e; /* clay lifted for contrast */
    --olive: #9cb07f;
    --rust: #d2766b;
    --sky: #8faacb;
    --g100: #2a2823;
    --g200: #34322b;
    --g300: #423f36;
    --g500: #9c9a90;
    --g700: #c9c6bc;
    --tint-clay: #33261f;
    --tint-rust: #332420;
  }
}
```

### Color rules (what makes it look intentional)

- **One accent does the heavy lifting.** `--clay` for links, the single most
  important value, emphasis. If everything is clay, nothing is.
- **Semantic pairs:** `--olive` = good/done, `--rust` = bad/error, `--clay` =
  attention/in-progress, `--g500` = neutral.
- **Backgrounds layer warm-to-white:** page `--ivory`, cards `--paper`, soft
  callouts `--oat`. Never pure white on pure white.
- **Borders are `1.5px solid var(--g300)`** — that specific weight is the signature.

## Typography — three stacks, three jobs

- **Serif → display.** Every heading, weight `500` (never 700), tracking
  `-0.01em` to `-0.018em`. Emphasize one word with `<em>` (italic, `--clay`).
- **Sans → body.** Paragraphs, cells. 14–15px, line-height ~1.6, measure capped
  at ~680px.
- **Mono → metadata.** Eyebrows, uppercase labels, code, file names, footers.
  10–13px, `text-transform:uppercase; letter-spacing:0.06em–0.12em`.

The **eyebrow** (mono, uppercase, `--g500`, ~11px, above the `<h1>`) recurs on
every page and orients the reader in one line.

## Canonical base CSS

Every scaffolded file embeds this block (after the `:root` tokens). It is the
shared skeleton — copy it unchanged so the pages stay consistent.

```css
* {
  box-sizing: border-box;
}
html {
  scroll-behavior: smooth;
}
body {
  margin: 0;
  background: var(--ivory);
  color: var(--slate);
  font-family: var(--sans);
  line-height: 1.6;
  -webkit-font-smoothing: antialiased;
}
main {
  max-width: 860px;
  margin: 0 auto;
  padding: 64px 28px 120px;
}
.eyebrow {
  font-family: var(--mono);
  text-transform: uppercase;
  letter-spacing: 0.12em;
  font-size: 11px;
  color: var(--g500);
  margin: 0 0 12px;
}
h1 {
  font-family: var(--serif);
  font-weight: 500;
  letter-spacing: -0.018em;
  font-size: 34px;
  line-height: 1.15;
  margin: 0 0 14px;
  text-wrap: balance;
}
h2 {
  font-family: var(--serif);
  font-weight: 500;
  letter-spacing: -0.01em;
  font-size: 21px;
  margin: 46px 0 12px;
  text-wrap: balance;
}
h3 {
  font-family: var(--serif);
  font-weight: 500;
  font-size: 16px;
  margin: 28px 0 6px;
  text-wrap: balance;
}
p,
li {
  font-size: 15px;
  color: var(--g700);
  text-wrap: pretty;
}
.lede {
  font-size: 17px;
  color: var(--slate);
  max-width: 680px;
  text-wrap: pretty;
}
a {
  color: var(--clay);
  text-decoration: none;
  border-bottom: 1px solid var(--oat);
}
a:hover {
  color: var(--clay-d);
  border-color: var(--clay-d);
}
em {
  font-style: italic;
  color: var(--clay);
}
code {
  font-family: var(--mono);
  font-size: 0.88em;
  background: var(--g100);
  border: 1px solid var(--g200);
  border-radius: 6px;
  padding: 1px 5px;
}
.card {
  background: var(--paper);
  border: 1.5px solid var(--g300);
  border-radius: 14px;
  padding: 18px 22px;
  margin: 18px 0;
}
table {
  border-collapse: collapse;
  width: 100%;
  margin: 18px 0;
  font-size: 14px;
}
th,
td {
  border: 1.5px solid var(--g300);
  padding: 8px 12px;
  text-align: left;
  vertical-align: top;
}
th {
  background: var(--g100);
  font-family: var(--mono);
  text-transform: uppercase;
  letter-spacing: 0.06em;
  font-size: 11px;
  color: var(--g700);
}
pre {
  background: var(--g100);
  border: 1.5px solid var(--g200);
  border-radius: 8px;
  padding: 14px 16px;
  overflow: auto;
  font-size: 13px;
}
pre code {
  background: none;
  border: none;
  padding: 0;
}
.ph {
  font-family: var(--mono);
  font-size: 0.85em;
  color: var(--clay-d);
  background: var(--tint-clay);
  border-radius: 4px;
  padding: 0 3px;
}
hr {
  border: none;
  border-top: 1.5px solid var(--g300);
  margin: 44px 0 0;
}
footer {
  margin-top: 14px;
  font-family: var(--mono);
  font-size: 11px;
  color: var(--g500);
  text-transform: uppercase;
  letter-spacing: 0.08em;
}
:focus-visible {
  outline: 2px solid var(--slate);
  outline-offset: 2px;
}
@media (max-width: 640px) {
  main {
    padding: 40px 18px 80px;
  }
  h1 {
    font-size: 27px;
  }
}
@media print {
  :root {
    --ivory: #fff;
    --paper: #fff;
    --slate: #000;
    --clay: #000;
    --clay-d: #000;
    --oat: #ccc;
    --g100: #f4f4f4;
    --g200: #eee;
    --g300: #bbb;
    --g500: #555;
    --g700: #222;
    --tint-clay: #f4f4f4;
    --tint-rust: #f4f4f4;
    color-scheme: light;
  }
  body {
    background: #fff;
    color: #000;
  }
  main {
    padding: 0 0 24px;
    max-width: none;
  }
  a {
    border-bottom: none;
  }
  .card,
  pre {
    box-shadow: none;
  }
}
```

Notes on the modern bits:

- **`color-scheme` + the dark `@media` block** make the page respect the reader's
  system theme — including native scrollbars and form controls — with no toggle
  and no JS. Keep colors as `var()` tokens so a single override block flips the
  whole page.
- **`text-wrap: balance`** evens out heading line lengths; **`text-wrap: pretty`**
  avoids orphans in body copy. Both are progressive enhancement — older browsers
  simply ignore them.
- **`@media print`** forces a clean light printout (ink-friendly), regardless of
  the on-screen theme.
- **`:focus-visible`** keeps a visible keyboard-focus ring without showing it on
  mouse clicks.
- Wrap any scrollable code block as `<pre tabindex="0">` so keyboard users can
  reach and scroll it.

## Structural conventions for a scaffolded doc

1. `<!DOCTYPE html>` + `<html lang="en">` + `<meta charset>` + responsive
   `<meta name="viewport">` + `<meta name="color-scheme" content="light dark">`
   - a `<title>`.
2. The `:root` tokens, the dark-mode `@media` override, then the base CSS inside
   one `<style>`.
3. One `<main>` landmark, one `<h1>`, headings descending in order.
4. An **eyebrow** above the `<h1>`; a **`.lede`** paragraph stating _why this doc
   exists_ (the existing markdown stubs all open with this — preserve it).
5. **Placeholders:** wrap every `<<MARKER>>` in `<span class="ph">&lt;&lt;MARKER&gt;&gt;</span>`
   so it is visible and obviously a fill-in slot, not real content.
6. **Cross-links** point at sibling `.html` files (e.g. `DESIGN.html`,
   `design-docs/index.html`), not `.md`.
7. Close with an `<hr>` and a `<footer>` carrying the _owner / revisit cadence_
   line (mono, uppercase) that the markdown templates kept in trailing italics.
8. Informative SVG gets `role="img"` + `aria-label`; decorative SVG
   `aria-hidden="true"`. Keep `:focus-visible{outline:2px solid var(--slate);}`.

## Non-negotiables

- Warm, not cold. Light mode is `--ivory` (never `#fff`); dark mode is a warm
  near-black (`#1C1B17`, never pure black). Never a pure-blue link.
- Quiet by default; color marks meaning. The semantic pairs (olive/rust/clay)
  carry the same meaning in both themes.
- Self-contained: one file, no network. The whole point is portability.
- `AGENTS.md` and nested `AGENTS.md` stay **markdown** — they are the agent-read
  source of truth and must remain greppable plain text. Only human-facing reading
  material (`ARCHITECTURE`, `docs/**`) becomes HTML.
