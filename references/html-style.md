# HTML style — the warm "Anthropic" aesthetic (standalone)

This reference is **self-contained**: everything needed to author or maintain the
scaffolded HTML docs lives here. The harness-docs skill does not depend on any
other skill. When you create or edit a scaffolded `.html` file (`ARCHITECTURE.html`,
`docs/**/*.html`), match the tokens and structure below so the whole docs tree
reads as one cohesive, paper-like set of pages.

Every scaffolded doc is **one self-contained file**: all CSS in a `<style>` tag,
no external links, no CDNs, no web fonts, no frameworks. It opens by double-click
and runs from `file://`. This is deliberate — a docs tree where every page is
portable and dependency-free survives being copied, zipped, or opened offline.
The discipline it forces (system font stacks, hand-written CSS, inline SVG) is
also what keeps the aesthetic coherent: there is nothing to drift.

## The look in one paragraph

Warm off-white (`--ivory`) page, never pure white, with a barely-there radial
warmth at the top so the "paper" reads as lit, not flat. One accent —
clay/terracotta (`--clay`) — used sparingly for what matters: links, the one key
number, an emphasized word. Olive = good, rust = bad. Serif headings at weight
500 with tight tracking; system-sans body capped at a readable measure; monospace
for eyebrows, labels, code, file names, and badges. Numbers are lining and
tabular so columns align. Cards are white with a `1.5px solid #D1CFC5` border, a
`14px` radius, and one soft warm shadow for lift. Motion is a single composed
page-load, never decoration. Quiet, considered, editorial — not a Bootstrap
dashboard.

## Design point of view (why these choices)

- **Typography is the design.** With no web fonts, character comes from the
  _system serif_ (display) against _system sans_ (body) and _monospace_
  (metadata) — three voices, three jobs. Refinement lives in the details:
  weight 500 headings (never 700), negative tracking, optical sizing, balanced
  wrapping, and lining/tabular numerals so figures feel typeset.
- **Color carries meaning, not noise.** One dominant warm neutral, one clay
  accent, and a tight semantic set (olive/rust/clay). A timid, evenly-distributed
  palette reads as generic; a dominant ground with sharp accents reads as
  intentional.
- **Depth is whisper-quiet.** A single soft, warm-tinted shadow and a faint page
  vignette create paper-like layering. No hard drop shadows, no glassmorphism, no
  purple gradients.
- **Motion is one orchestrated moment.** A short, reduced-motion-aware staggered
  reveal on page load — and nothing else competing for attention. Restraint is
  the point.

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
  --accent-fill: #b35539; /* solid clay fill — darker than --clay so text clears AA */
  --on-accent: #fffaf6; /* text on --accent-fill (flips dark below) */
  --shadow: 0 1px 2px rgba(20, 20, 19, 0.04), 0 10px 28px -14px rgba(20, 20, 19, 0.14);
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
    --accent-fill: #c96f4f;
    --on-accent: #201b17; /* dark text reads on the lighter dark-mode clay */
    --shadow: 0 1px 2px rgba(0, 0, 0, 0.3), 0 12px 32px -16px rgba(0, 0, 0, 0.6);
  }
}
```

### Color rules (what makes it look intentional)

- **One accent does the heavy lifting.** `--clay` for links, the single most
  important value, emphasis. If everything is clay, nothing is.
- **Semantic pairs:** `--olive` = good/done, `--rust` = bad/error, `--clay` =
  attention/in-progress, `--g500` = neutral.
- **Backgrounds layer warm-to-white:** page `--ivory`, cards `--paper`, soft
  callouts `--oat` / `--tint-*`. Never pure white on pure white.
- **Borders are `1.5px solid var(--g300)`** — that specific weight is the
  signature. Lift comes from `--shadow`, never from a heavier border.
- **Never put dark text on a solid `--clay` fill.** Default body text on
  full-strength clay only reaches ~3:1 — unreadable, and worse on hover. Two safe
  ways to use accent on a block: (a) the soft `--tint-clay` fill with normal dark
  text (callouts, badges), or (b) a solid `.fill-accent` block — `--accent-fill`
  background with `--on-accent` text (which flips dark in dark mode). Fills use
  `--accent-fill`, never `--clay`. Hover states should **lift** (shadow/border),
  not flip to a clay fill.

## Typography — three stacks, three jobs

- **Serif → display.** Every heading, weight `500` (never 700), tracking
  `-0.01em` to `-0.018em`, `font-optical-sizing: auto`. Emphasize one word with
  `<em>` (italic, `--clay`).
- **Sans → body.** Paragraphs, cells. 15px, line-height ~1.6, measure capped at
  ~680px, `text-wrap: pretty` to kill orphans.
- **Mono → metadata.** Eyebrows, uppercase labels, code, file names, footers,
  figure captions. 10–13px, `text-transform: uppercase; letter-spacing: 0.06em–0.12em`.

The **eyebrow** (mono, uppercase, `--g500`, ~11px, above the `<h1>`) recurs on
every page and orients the reader in one line. **Numerals are lining + tabular**
globally so dates, versions, and metrics align in columns and don't jitter.

## Canonical base CSS

Every scaffolded file embeds this block (after the `:root` tokens). It is the
shared skeleton — copy it unchanged so the pages stay consistent.

```css
* {
  box-sizing: border-box;
}
html {
  -webkit-text-size-adjust: 100%;
  text-size-adjust: 100%;
  scrollbar-color: var(--g300) transparent;
  scrollbar-width: thin;
}
@media (prefers-reduced-motion: no-preference) {
  html {
    scroll-behavior: smooth;
  }
}
::-webkit-scrollbar {
  width: 11px;
  height: 11px;
}
::-webkit-scrollbar-thumb {
  background: var(--g300);
  border: 3px solid var(--ivory);
  border-radius: 8px;
}
::selection {
  background: var(--tint-clay);
  color: var(--slate);
}
body {
  margin: 0;
  background: radial-gradient(120% 80% at 50% -8%, var(--g100), transparent 55%) var(--ivory);
  color: var(--slate);
  font-family: var(--sans);
  font-optical-sizing: auto;
  font-synthesis: none;
  font-variant-numeric: lining-nums tabular-nums;
  line-height: 1.6;
  text-rendering: optimizeLegibility;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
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
.eyebrow::before {
  content: "";
  display: inline-block;
  width: 14px;
  height: 1.5px;
  margin: 0 8px 4px 0;
  background: var(--clay);
  vertical-align: middle;
}
h1 {
  font-family: var(--serif);
  font-weight: 500;
  font-optical-sizing: auto;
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
strong {
  font-weight: 600;
  color: var(--slate);
}
a {
  color: var(--clay);
  text-decoration: none;
  background-image: linear-gradient(var(--oat), var(--oat));
  background-repeat: no-repeat;
  background-position: 0 100%;
  background-size: 100% 1px;
  padding-bottom: 1.5px;
  transition:
    background-size 0.2s ease,
    color 0.15s ease;
}
a:hover {
  color: var(--clay-d);
  background-image: linear-gradient(var(--clay-d), var(--clay-d));
  background-size: 100% 2px;
}
em {
  font-style: italic;
  color: var(--clay);
}
mark {
  background: var(--tint-clay);
  color: inherit;
  border-radius: 3px;
  padding: 0 2px;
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
  box-shadow: var(--shadow);
}
/* Lift on hover for a clickable card — never fill it with clay-and-dark-text.
   The :not(.fill-accent) guard is load-bearing: without it, a.card's higher
   specificity would override the light text on a .fill-accent card. */
a.card {
  display: block;
  background-image: none;
}
a.card:not(.fill-accent) {
  color: inherit;
}
a.card:hover {
  border-color: var(--clay);
  box-shadow:
    0 2px 4px rgba(20, 20, 19, 0.05),
    0 14px 32px -16px rgba(20, 20, 19, 0.2);
}
/* Solid-accent surface — the ONLY correct way to fill a block with clay.
   Default body text on full-strength --clay fails contrast (~3:1). This pairs
   --accent-fill (a darker clay) with --on-accent (near-white, flips dark in dark
   mode) for AA-legible text, and forces children to inherit it. */
.fill-accent {
  background: var(--accent-fill);
  color: var(--on-accent);
  border-color: var(--accent-fill);
}
.fill-accent :where(h1, h2, h3, p, li, strong, a, .eyebrow, figcaption) {
  color: inherit;
}
.fill-accent code {
  background: rgba(255, 255, 255, 0.16);
  border-color: transparent;
  color: inherit;
}
/* Callouts: quiet by default, color marks meaning. */
.note,
.warn {
  border: 1.5px solid var(--g300);
  border-left-width: 3px;
  border-radius: 10px;
  padding: 14px 18px;
  margin: 18px 0;
  background: var(--paper);
}
.note {
  border-left-color: var(--clay);
  background: var(--tint-clay);
}
.warn {
  border-left-color: var(--rust);
  background: var(--tint-rust);
}
/* Figures hold the visuals — diagrams, SVG, charts — with a mono caption. */
figure {
  margin: 24px 0;
}
figure svg,
figure img {
  display: block;
  width: 100%;
  height: auto;
}
svg {
  max-width: 100%;
}
figcaption {
  font-family: var(--mono);
  text-transform: uppercase;
  letter-spacing: 0.06em;
  font-size: 11px;
  color: var(--g500);
  margin-top: 10px;
}
table {
  border-collapse: collapse;
  width: 100%;
  margin: 18px 0;
  font-size: 14px;
  font-variant-numeric: lining-nums tabular-nums;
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
  outline: 2px solid var(--clay);
  outline-offset: 2px;
  border-radius: 2px;
}
/* One composed page-load: a quiet staggered rise. Off for reduced-motion. */
@media (prefers-reduced-motion: no-preference) {
  main > * {
    animation: rise 0.6s cubic-bezier(0.2, 0.7, 0.2, 1) backwards;
  }
  main > :nth-child(1) {
    animation-delay: 0.02s;
  }
  main > :nth-child(2) {
    animation-delay: 0.08s;
  }
  main > :nth-child(3) {
    animation-delay: 0.14s;
  }
  main > :nth-child(4) {
    animation-delay: 0.2s;
  }
  main > :nth-child(n + 5) {
    animation-delay: 0.26s;
  }
}
@keyframes rise {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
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
    --accent-fill: #000;
    --on-accent: #fff;
    --shadow: none;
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
  main > * {
    animation: none;
  }
  a {
    background-image: none;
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
  whole page, `--shadow` included.
- **Numerals:** `font-variant-numeric: lining-nums tabular-nums` on `body` and
  `table` keeps versions, dates, and metrics aligned and typographically even —
  the small thing that separates "typeset" from "typed."
- **Depth:** one warm, theme-aware `--shadow` on cards plus a faint top vignette
  on `body`. Quiet layering, not drop-shadow drama.
- **Motion:** a single reduced-motion-gated staggered rise on `main` children at
  load. `prefers-reduced-motion: no-preference` means it never plays for readers
  who asked for stillness; `backwards` fill keeps elements hidden until their turn.
- **Links** carry a persistent `--oat` underline for affordance that thickens to
  `--clay` on hover — animated via `background-size`, so it stays crisp at any zoom.
- **`text-wrap: balance` / `pretty`**, **`:focus-visible`**, and the **`@media print`**
  light printout are all progressive enhancement — older browsers simply ignore
  what they don't support.
- Wrap any scrollable code block as `<pre tabindex="0">` so keyboard users can
  reach and scroll it.

## Optional: paper grain (atmosphere)

For docs that want more tactile paper, add a faint self-contained grain overlay.
It is inline SVG turbulence (no network), sits behind content, and is removed in
print. Keep opacity low — it should be felt, not seen. Skip it for dense,
table-heavy pages.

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

Mark it presentational: it needs no ARIA (a CSS `::before` is invisible to the
accessibility tree).

## Optional: table of contents + scroll-spy (reading docs)

Most `docs/**` pages are read top-to-bottom, so the longer ones (`ARCHITECTURE`,
`DESIGN`, `SECURITY`, `RELIABILITY`, anything with several `<h2>`s) earn a
contents list that **tracks where you are as you scroll**. Short index/landing
pages skip it and keep a bare `<main>`.

The pattern is deliberately minimal and self-contained:

- A native `<details>` element — **a collapsible "On this page" panel on phones,
  a sticky left rail on desktop** (≥1080px), with a moving clay indicator on the
  section you're reading.
- The list is **built from the page's own `<h2>`/`<h3>`** by ~40 lines of inline
  vanilla JS (no library), which also gives each heading a stable `id`. Author the
  headings; the TOC and anchors follow.
- Scroll position drives the highlight via a rAF-throttled scroll handler — no
  IntersectionObserver edge cases, and the last section still activates at the
  page bottom.

Progressive enhancement: with JS off the panel hides itself (`:has(:empty)`) and
the document reads fine without it. It's an aid, never load-bearing.

### Markup (wrap `<main>` in the layout, add the script before `</body>`)

```html
<body>
  <div class="layout">
    <!-- Native <details>: collapsible on mobile, sticky rail on desktop.
         The <ol> is filled from the page headings by the script below. -->
    <details class="toc" open>
      <summary class="toc-title">On this page</summary>
      <ol class="toc-list" aria-label="On this page"></ol>
    </details>

    <main>
      <p class="eyebrow">…</p>
      <h1>…</h1>
      <p class="lede">…</p>
      <h2>…</h2>
      <!-- each <h2>/<h3> gets an id and a TOC entry automatically -->
    </main>
  </div>

  <script>
    (function () {
      var main = document.querySelector("main");
      var list = document.querySelector(".toc-list");
      var box = document.querySelector("details.toc");
      if (!main || !list) return;
      var heads = main.querySelectorAll("h2, h3");
      if (!heads.length) {
        if (box) box.remove();
        return;
      }

      var used = {},
        links = {};
      var slug = function (el) {
        var s =
          (el.textContent || "")
            .toLowerCase()
            .trim()
            .replace(/[^\w\s-]/g, "")
            .replace(/\s+/g, "-")
            .slice(0, 60) || "section";
        var id = s,
          n = 2;
        while (used[id]) id = s + "-" + n++;
        used[id] = 1;
        return id;
      };
      heads.forEach(function (h) {
        if (!h.id) h.id = slug(h);
        var li = document.createElement("li");
        if (h.tagName === "H3") li.className = "toc-sub";
        var a = document.createElement("a");
        a.href = "#" + h.id;
        a.textContent = h.textContent;
        li.appendChild(a);
        list.appendChild(li);
        links[h.id] = a;
      });

      var active = null;
      var setActive = function (id) {
        if (id === active) return;
        if (active && links[active]) {
          links[active].classList.remove("is-active");
          links[active].removeAttribute("aria-current");
        }
        active = id;
        if (id && links[id]) {
          links[id].classList.add("is-active");
          links[id].setAttribute("aria-current", "true");
        }
      };

      var ticking = false;
      var update = function () {
        ticking = false;
        var line = window.scrollY + 120,
          id = heads[0].id;
        for (var i = 0; i < heads.length; i++) {
          if (heads[i].getBoundingClientRect().top + window.scrollY <= line) id = heads[i].id;
        }
        if (window.innerHeight + window.scrollY >= document.documentElement.scrollHeight - 2)
          id = heads[heads.length - 1].id;
        setActive(id);
      };
      var onScroll = function () {
        if (!ticking) {
          ticking = true;
          requestAnimationFrame(update);
        }
      };
      addEventListener("scroll", onScroll, { passive: true });
      addEventListener("resize", onScroll);
      update();

      // Keep the rail open on desktop even after a manual collapse on mobile.
      if (box) {
        var wide = matchMedia("(min-width: 1080px)");
        var sync = function () {
          if (wide.matches) box.open = true;
        };
        wide.addEventListener("change", sync);
        sync();
      }
    })();
  </script>
</body>
```

### Styles (append after the base CSS)

```css
.layout {
  display: grid;
  grid-template-columns: 1fr;
}
main :is(h2, h3) {
  scroll-margin-top: 1.5rem; /* clicked anchors land with breathing room */
}
.toc:has(.toc-list:empty) {
  display: none; /* JS off → no empty panel */
}
.toc {
  margin: 0 0 8px;
  background: var(--paper);
  border: 1.5px solid var(--g300);
  border-radius: 12px;
  padding: 14px 18px;
  box-shadow: var(--shadow);
}
.toc-title {
  font-family: var(--mono);
  text-transform: uppercase;
  letter-spacing: 0.1em;
  font-size: 11px;
  color: var(--g500);
  margin: 0;
}
.toc[open] .toc-title {
  margin: 0 0 8px;
}
summary.toc-title {
  cursor: pointer;
  list-style: none;
}
summary.toc-title::-webkit-details-marker {
  display: none;
}
summary.toc-title::after {
  content: "▾";
  float: right;
  color: var(--g500);
}
details.toc[open] summary.toc-title::after {
  content: "▴";
}
.toc-list {
  list-style: none;
  margin: 0;
  padding: 0;
  border-left: 1.5px solid var(--g200);
}
.toc-list a {
  display: block;
  margin-left: -1.5px;
  padding: 5px 0 5px 16px;
  border-left: 2px solid transparent;
  background: none; /* override the body link underline */
  color: var(--g500);
  font-size: 13.5px;
  line-height: 1.4;
  transition:
    color 0.15s ease,
    border-color 0.15s ease;
}
.toc-list a:hover {
  color: var(--slate);
}
.toc-list a.is-active {
  color: var(--clay);
  border-left-color: var(--clay);
  font-weight: 500;
}
.toc-list .toc-sub a {
  padding-left: 30px;
  font-size: 12.5px;
}
@media (min-width: 1080px) {
  .layout {
    grid-template-columns: 232px minmax(0, 860px);
    gap: 56px;
    max-width: 1180px;
    margin: 0 auto;
    justify-content: center;
    align-items: start;
  }
  .toc {
    position: sticky;
    top: 0;
    align-self: start;
    max-height: 100dvh;
    overflow-y: auto;
    margin: 0;
    padding: 64px 6px 40px 0;
    background: none;
    border: none;
    border-radius: 0;
    box-shadow: none;
  }
  summary.toc-title {
    pointer-events: none; /* always-open rail; native toggle disabled */
  }
  summary.toc-title::after {
    display: none;
  }
}
@media print {
  .toc {
    display: none;
  }
}
```

Notes:

- **Active state is accessible:** the current link gets `aria-current="true"` plus
  the clay indicator, so it reads correctly to assistive tech, not just visually.
- **Smooth-scroll on click** is the base CSS rule, already gated behind
  `prefers-reduced-motion` — readers who ask for stillness get an instant jump.
- **`scroll-margin-top`** keeps a clicked heading from sitting flush against the
  viewport edge.
- The rail sits in its own grid column and is `position: sticky` — no fixed
  positioning, so it never overlaps content or the footer.

## Structural conventions for a scaffolded doc

1. `<!DOCTYPE html>` + `<html lang="en">` + `<meta charset>` + responsive
   `<meta name="viewport">` + `<meta name="color-scheme" content="light dark">`
   - a `<title>`.
2. The `:root` tokens, the dark-mode `@media` override, then the base CSS inside
   one `<style>`.
3. One `<main>` landmark, one `<h1>`, headings descending in order. Long reading
   docs wrap `<main>` in the TOC layout (see _Optional: table of contents +
   scroll-spy_); short index pages keep a bare `<main>`.
4. An **eyebrow** above the `<h1>`; a **`.lede`** paragraph stating _why this doc
   exists_ (open every doc with this lede).
5. **Lead with a visual.** Put the page's primary diagram / chart / SVG in a
   `<figure>` with a mono `<figcaption>` near the top — the docs are
   visual-first, not walls of prose.
6. **Placeholders:** wrap every `<<MARKER>>` in `<span class="ph">&lt;&lt;MARKER&gt;&gt;</span>`
   so it is visible and obviously a fill-in slot, not real content.
7. **Cross-links** point at sibling `.html` files (e.g. `DESIGN.html`,
   `design-docs/index.html`), not `.md`.
8. Close with an `<hr>` and a `<footer>` carrying the _owner / revisit cadence_
   line (mono, uppercase).
9. Informative SVG gets `role="img"` + `aria-label`; decorative SVG
   `aria-hidden="true"`. Keep focus rings visible (`:focus-visible`).

## Non-negotiables

- Warm, not cold. Light mode is `--ivory` (never `#fff`); dark mode is a warm
  near-black (`#1C1B17`, never pure black). Never a pure-blue link.
- Quiet by default; color marks meaning. The semantic pairs (olive/rust/clay)
  carry the same meaning in both themes.
- One accent, one shadow, one motion moment. Restraint is the aesthetic — resist
  adding a second accent color or scattered micro-animations.
- Text must stay legible on every surface. Never dark text on a solid `--clay`
  fill — use `.fill-accent` (`--accent-fill` + `--on-accent`) for filled blocks,
  or a soft `--tint-clay` fill with dark text. Accent-filled text reads near-white
  in light mode, near-black in dark.
- Self-contained: one file, no network, no web fonts. The whole point is
  portability.
- `AGENTS.md` and nested `AGENTS.md` stay **markdown** — they are the agent-read
  source of truth and must remain greppable plain text. Only human-facing reading
  material (`ARCHITECTURE`, `docs/**`) becomes HTML.
