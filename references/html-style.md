# HTML style — the warm "Anthropic" template

Every human-facing doc (`ARCHITECTURE.html`, `index.html`, `docs/**`) is **one
self-contained `.html` file**: all CSS in a `<style>` tag, one inline `<script>`,
no network, no fonts, no frameworks. It opens by double-click.

**How to use this file:** copy the whole template below into a new `.html` file,
then replace only the parts marked `<!-- … -->`. The `<style>` and `<script>` are
the **source of truth — paste them verbatim. Do not retype, minify, trim, or
"improve" them.** Everything that makes the docs cohesive (warm palette, dark
mode, the sticky table-of-contents with scroll-spy, the `::selection` colour, the
contrast-safe accent fill) is already in here. If you skip the template and write
CSS from memory, the doc will be wrong — that is the one mistake to avoid.

The table of contents builds itself from the page's `<h2>`/`<h3>` and auto-hides
on pages that have none, so the same template works for every doc.

## The template (copy verbatim, fill the `<!-- … -->` slots)

```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="color-scheme" content="light dark" />
    <title><!-- Doc title --></title>
    <style>
      /* ============ TOKENS (warm light + dark + print) ============ */
      :root {
        --ivory: #faf9f5;
        --paper: #fff;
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
        --tint-rust: #fbedeb;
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
          --slate: #ece9e0;
          --clay: #e08a6b;
          --clay-d: #c96f4f;
          --oat: #3a372e;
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
          --shadow: 0 1px 2px rgba(0, 0, 0, 0.3), 0 12px 32px -16px rgba(0, 0, 0, 0.6);
        }
      }

      /* ============ BASE ============ */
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
      a {
        color: var(--clay);
        text-decoration: none;
        background: linear-gradient(var(--oat), var(--oat)) no-repeat 0 100% / 100% 1px;
        padding-bottom: 1.5px;
        transition:
          background-size 0.2s,
          color 0.15s;
      }
      a:hover {
        color: var(--clay-d);
        background-image: linear-gradient(var(--clay-d), var(--clay-d));
        background-size: 100% 2px;
      }
      code {
        font-family: var(--mono);
        font-size: 0.88em;
        background: var(--g100);
        border: 1px solid var(--g200);
        border-radius: 6px;
        padding: 1px 5px;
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
      .card {
        background: var(--paper);
        border: 1.5px solid var(--g300);
        border-radius: 14px;
        padding: 18px 22px;
        margin: 18px 0;
        box-shadow: var(--shadow);
      }
      a.card {
        display: block;
        background-image: none;
      }
      a.card:not(.fill-accent) {
        color: inherit;
      }
      a.card:hover {
        border-color: var(--clay);
      }
      /* Featured block — soft clay tint + dark text, so it stands out and stays
         legible. Never solid-fill a block with --clay (text on it fails contrast). */
      .fill-accent {
        background: var(--tint-clay);
        border: 1.5px solid var(--g300);
        border-left: 3px solid var(--clay);
        border-radius: 14px;
        padding: 18px 22px;
        margin: 18px 0;
        box-shadow: var(--shadow);
        color: var(--g700);
      }
      .fill-accent :where(h1, h2, h3) {
        color: var(--slate);
      }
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

      /* ============ TABLE OF CONTENTS (sticky rail + scroll-spy) ============ */
      .layout {
        display: grid;
        grid-template-columns: 1fr;
      }
      .layout.solo {
        display: block;
      }
      main :is(h2, h3) {
        scroll-margin-top: 1.5rem;
      }
      .toc:has(.toc-list:empty) {
        display: none;
      }
      .toc {
        margin: 0 0 12px;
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
        background: none;
        text-decoration: none;
        color: var(--g500);
        font-size: 13.5px;
        line-height: 1.4;
        transition:
          color 0.15s,
          border-color 0.15s;
      }
      .toc-list a:hover {
        color: var(--slate);
      }
      .toc-list a.is-active {
        color: var(--clay);
        border-left-color: var(--clay);
        font-weight: 500;
      }
      .toc-list .sub a {
        padding-left: 30px;
        font-size: 12.5px;
      }
      @media (min-width: 1080px) {
        .layout:not(.solo) {
          grid-template-columns: 244px minmax(0, 1fr);
          align-items: start;
        }
        .layout:not(.solo) > .toc {
          position: sticky;
          top: 0;
          align-self: start;
          max-height: 100dvh;
          overflow: auto;
          margin: 0;
          padding: 64px 8px 40px 28px;
          background: none;
          border: none;
          border-radius: 0;
          box-shadow: none;
        }
        .layout:not(.solo) summary.toc-title {
          pointer-events: none;
        }
        .layout:not(.solo) summary.toc-title::after {
          display: none;
        }
      }

      /* ============ MOTION + RESPONSIVE + PRINT ============ */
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
        main > :nth-child(n + 4) {
          animation-delay: 0.2s;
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
        .toc {
          display: none;
        }
        .layout {
          display: block;
        }
      }
    </style>
  </head>
  <body>
    <div class="layout">
      <details class="toc" open>
        <summary class="toc-title">On this page</summary>
        <ol class="toc-list" aria-label="On this page"></ol>
      </details>

      <main>
        <p class="eyebrow"><!-- SECTION · vX --></p>
        <h1><!-- Title with one <em>emphasis</em> --></h1>
        <p class="lede"><!-- One sentence: why this doc exists. --></p>

        <figure>
          <!-- LEAD WITH A VISUAL: inline SVG diagram / chart / panel. Every doc earns one. -->
          <figcaption><!-- caption --></figcaption>
        </figure>

        <h2><!-- First section --></h2>
        <p><!-- content; leave <span class="ph">&lt;&lt;TODO&gt;&gt;</span> for unknowns --></p>

        <hr />
        <footer><!-- Owner · revisit cadence --></footer>
      </main>
    </div>

    <script>
      // Builds the TOC from the page's headings and highlights the section in view.
      (function () {
        var main = document.querySelector("main"),
          list = document.querySelector(".toc-list"),
          box = document.querySelector("details.toc"),
          layout = document.querySelector(".layout");
        if (!main || !list) return;
        var heads = main.querySelectorAll("h2, h3");
        if (!heads.length) {
          if (box) box.remove();
          if (layout) layout.classList.add("solo");
          return;
        }
        var used = {},
          links = {};
        function slug(el) {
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
        }
        heads.forEach(function (h) {
          if (!h.id) h.id = slug(h);
          var li = document.createElement("li");
          if (h.tagName === "H3") li.className = "sub";
          var a = document.createElement("a");
          a.href = "#" + h.id;
          a.textContent = h.textContent;
          li.appendChild(a);
          list.appendChild(li);
          links[h.id] = a;
        });
        var active = null;
        function setActive(id) {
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
        }
        var ticking = false;
        function update() {
          ticking = false;
          var line = scrollY + 120,
            id = heads[0].id;
          for (var i = 0; i < heads.length; i++)
            if (heads[i].getBoundingClientRect().top + scrollY <= line) id = heads[i].id;
          if (innerHeight + scrollY >= document.documentElement.scrollHeight - 2)
            id = heads[heads.length - 1].id;
          setActive(id);
        }
        addEventListener(
          "scroll",
          function () {
            if (!ticking) {
              ticking = true;
              requestAnimationFrame(update);
            }
          },
          { passive: true },
        );
        addEventListener("resize", update);
        update();
        if (box) {
          var w = matchMedia("(min-width: 1080px)");
          function s() {
            if (w.matches) box.open = true;
          }
          w.addEventListener("change", s);
          s();
        }
      })();
    </script>
  </body>
</html>
```

## Rules (the few things to get right)

- **Paste the `<style>` and `<script>` verbatim.** They are the source of truth.
  Re-deriving them from memory is the failure mode — don't.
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

Optional **paper grain** (atmosphere): add inside `<head>` after the template and
keep opacity low; it's removed in print.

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
