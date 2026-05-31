#!/usr/bin/env bash
# check-doc.sh — verify a generated harness-docs HTML file embeds the canonical
# shell from assets/template.html: the sticky TOC + scroll-spy, the ::selection
# rule, the a.card anti-fill guard, and the warm tokens.
#
# Its job is to catch docs authored from memory instead of copied from
# assets/template.html — the failure mode that drops the TOC, ::selection, and the
# card-hover guard. Run it on every HTML doc the skill produces.
#
# Usage:  bash scripts/check-doc.sh <file.html> [more.html ...]
# Exit:   0 = all files carry the shell; 1 = at least one is missing pieces.
set -euo pipefail

# Sentinels in minified form. The file is whitespace-stripped before matching, so
# these pass whether the doc is prettier-formatted or minified. If any is absent,
# the file did not start from assets/template.html.
REQUIRED=(
  "::selection{"                # text-selection colour (dark-highlight bug fix)
  "a.card:hover{"               # the guard that stops card links filling clay on hover
  ".toc-list"                   # sticky table-of-contents markup
  "details.toc"                 # collapsible TOC element
  "scroll-margin-top"           # anchored headings clear the viewport edge
  'querySelector(".toc-list")'  # the scroll-spy script is present
  "--tint-clay"                 # warm token set
  "color-scheme"                # light/dark support
)

check_one() {
  local f="$1"
  local squashed
  squashed="$(tr -d '[:space:]' <"$f")"
  local missing=()
  local s
  for s in "${REQUIRED[@]}"; do
    case "$squashed" in
      *"$s"*) ;;
      *) missing+=("$s") ;;
    esac
  done
  if ((${#missing[@]})); then
    printf 'FAIL  %s\n' "$f"
    printf '        missing: %s\n' "${missing[*]}"
    printf '        fix: start from assets/template.html (copy it verbatim); do not hand-write the CSS.\n'
    return 1
  fi
  printf 'ok    %s\n' "$f"
  return 0
}

if [[ $# -eq 0 ]]; then
  echo "usage: bash scripts/check-doc.sh <file.html> [more.html ...]" >&2
  exit 2
fi

rc=0
for f in "$@"; do
  if [[ ! -f "$f" ]]; then
    printf 'FAIL  %s (not found)\n' "$f" >&2
    rc=1
    continue
  fi
  check_one "$f" || rc=1
done
exit "$rc"
