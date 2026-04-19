#!/usr/bin/env bash
# scaffold.sh — copy the harness-docs template tree into a target repo.
#
# Usage:
#   bash scripts/scaffold.sh <repo-root> [--with-frontend | --no-frontend]
#
# Existing files are never overwritten. Empty subdirectories under exec-plans/
# get a .gitkeep so git tracks them.
#
# Frontend detection:
#   By default, FRONTEND.md is only scaffolded if the target looks like a
#   frontend project: package.json with React/Vue/Svelte/Next/Nuxt/Astro/
#   Angular/SolidJS/Preact/Remix/SvelteKit in its deps, or a top-level
#   index.html, or angular.json. Override with --with-frontend / --no-frontend.
#
# Agent-doc detection:
#   If the target already has CLAUDE.md, .cursorrules, GEMINI.md, etc., this
#   script prints a note so you can cross-link them from AGENTS.md. It never
#   modifies them.

set -euo pipefail

TARGET=""
FRONTEND_MODE="auto"  # auto | yes | no

while [[ $# -gt 0 ]]; do
  case "$1" in
    --with-frontend) FRONTEND_MODE="yes"; shift ;;
    --no-frontend)   FRONTEND_MODE="no";  shift ;;
    -h|--help)
      sed -n '2,20p' "$0"
      exit 0 ;;
    --*|-?*)
      echo "Unknown flag: $1" >&2
      exit 2 ;;
    *)
      if [[ -z "$TARGET" ]]; then
        TARGET="$1"
      else
        echo "Unexpected extra argument: $1" >&2
        exit 2
      fi
      shift ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 <repo-root> [--with-frontend | --no-frontend]" >&2
  exit 2
fi

SKILL_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TEMPLATES="$SKILL_ROOT/assets/templates"

if [[ ! -d "$TARGET" ]]; then
  echo "Target does not exist: $TARGET" >&2
  exit 1
fi

if [[ ! -d "$TEMPLATES" ]]; then
  echo "Assets templates directory missing: $TEMPLATES" >&2
  exit 1
fi

has_frontend() {
  local target="$1"
  # Match keys like `"react":` so we don't false-positive on descriptions or
  # keywords that happen to mention a framework. grep exit 2 = read error,
  # distinct from "no match" (1); surface it.
  if [[ -f "$target/package.json" ]]; then
    if [[ ! -r "$target/package.json" ]]; then
      echo "warning: $target/package.json exists but is not readable" >&2
    else
      local rc=0
      grep -qE '"(react|vue|svelte|next|astro|@angular/core|solid-js|preact|remix|@sveltejs/kit|nuxt)"[[:space:]]*:' "$target/package.json" || rc=$?
      case "$rc" in
        0) return 0 ;;
        1) : ;; # no match, keep checking
        *) echo "warning: grep failed reading $target/package.json (exit $rc)" >&2 ;;
      esac
    fi
  fi
  [[ -f "$target/index.html" ]] && return 0
  [[ -f "$target/angular.json" ]] && return 0
  return 1
}

detect_agent_docs() {
  local target="$1"
  local candidates=(
    "CLAUDE.md"
    ".cursorrules"
    ".github/copilot-instructions.md"
    "GEMINI.md"
    ".windsurfrules"
    ".aider.conf.yml"
  )
  local path
  for path in "${candidates[@]}"; do
    [[ -f "$target/$path" ]] && printf "%s\n" "$path"
  done
  return 0
}

# Resolve frontend mode.
case "$FRONTEND_MODE" in
  auto)
    if has_frontend "$TARGET"; then
      INCLUDE_FRONTEND=1
      FRONTEND_REASON="detected frontend markers in $TARGET"
    else
      INCLUDE_FRONTEND=0
      FRONTEND_REASON="no frontend markers detected; pass --with-frontend to override"
    fi ;;
  yes) INCLUDE_FRONTEND=1; FRONTEND_REASON="--with-frontend" ;;
  no)  INCLUDE_FRONTEND=0; FRONTEND_REASON="--no-frontend" ;;
esac

copy_if_absent() {
  local src="$1"
  local dst="$2"
  if [[ -e "$dst" ]]; then
    printf "skip (exists): %s\n" "$dst"
    return
  fi
  mkdir -p "$(dirname "$dst")" || { echo "failed to create $(dirname "$dst")" >&2; exit 1; }
  cp "$src" "$dst" || { echo "failed to copy $src -> $dst" >&2; exit 1; }
  # Strip the conditional Frontend references when scaffolding into a
  # non-frontend project; avoids shipping a broken cross-link that the user
  # must notice and delete by hand.
  if [[ "$INCLUDE_FRONTEND" -eq 0 ]]; then
    local pattern=""
    if [[ "$dst" == "$TARGET/AGENTS.md" ]]; then
      pattern='^| Frontend conventions'
    elif [[ "$dst" == "$TARGET/docs/README.md" ]]; then
      pattern='^- \[FRONTEND\.md\]'
    fi
    if [[ -n "$pattern" ]]; then
      # Use a temp file for portability between BSD and GNU sed.
      local tmp
      tmp="$(mktemp)"
      if grep -v "$pattern" "$dst" > "$tmp"; then
        mv "$tmp" "$dst"
      else
        rm -f "$tmp"
      fi
    fi
  fi
  printf "wrote:         %s\n" "$dst"
}

# Root files.
copy_if_absent "$TEMPLATES/AGENTS.md"       "$TARGET/AGENTS.md"
copy_if_absent "$TEMPLATES/ARCHITECTURE.md" "$TARGET/ARCHITECTURE.md"

# docs tree — walk every file under templates/docs/, skipping FRONTEND.md
# when the target is not a frontend project.
#
# Use a tempfile instead of process substitution so we can surface find's exit
# status; `< <(...)` swallows it under pipefail.
DOCS_LIST="$(mktemp)"
trap 'rm -f "$DOCS_LIST"' EXIT
if ! find "$TEMPLATES/docs" -type f -print0 > "$DOCS_LIST"; then
  echo "find failed while walking $TEMPLATES/docs" >&2
  exit 1
fi
while IFS= read -r -d '' file; do
  rel="${file#"$TEMPLATES/docs/"}"
  if [[ "$rel" == "FRONTEND.md" && "$INCLUDE_FRONTEND" -eq 0 ]]; then
    printf "skip (no frontend): %s\n" "$TARGET/docs/$rel"
    continue
  fi
  copy_if_absent "$file" "$TARGET/docs/$rel"
done < "$DOCS_LIST"

# Ensure active/ and completed/ exist with .gitkeep.
for d in active completed; do
  dir="$TARGET/docs/exec-plans/$d"
  mkdir -p "$dir"
  keep="$dir/.gitkeep"
  if [[ ! -e "$keep" ]]; then
    touch "$keep"
    printf "wrote:         %s\n" "$keep"
  fi
done

# Note existing tool-specific agent docs. Use a list built line-by-line to
# avoid word-splitting on IFS (paths can contain spaces in principle).
AGENT_DOCS_LIST=""
while IFS= read -r line; do
  [[ -z "$line" ]] && continue
  AGENT_DOCS_LIST+="  - $line"$'\n'
done < <(detect_agent_docs "$TARGET")

cat <<EOF

Scaffold complete.

Frontend: $([[ "$INCLUDE_FRONTEND" -eq 1 ]] && echo "included" || echo "skipped") ($FRONTEND_REASON)
EOF

if [[ -n "$AGENT_DOCS_LIST" ]]; then
  cat <<EOF

Existing tool-specific agent docs detected:
${AGENT_DOCS_LIST%$'\n'}

AGENTS.md is the portable source of truth. For each file above:
  1. Classify its sections as portable (schema, conventions, invariants) or
     tool-specific (slash commands, hooks, IDE flags).
  2. Propose a migration plan to the user — portable content → AGENTS.md /
     docs/, tool-specific content stays. Include the post-migration shape of
     the tool-specific file. For CLAUDE.md the recommended shape is an
     @AGENTS.md import near the top (Claude Code expands this into context
     at session start) followed by any Claude Code-specific additions. See
     references/claude-md-best-practices.md for the exact pattern. For other
     tools, use a brief prose pointer to AGENTS.md at the top.
  3. Wait for explicit approval before editing or deleting any of those files.
     This script never writes these stubs — once approved, edit the files
     directly.
  4. If declined, fall back to cross-linking via the AGENTS.md "Tool-Specific
     Agent Docs" section without moving content.

See references/workflow-existing-project.md and
references/claude-md-best-practices.md for the full migration rubric.
EOF
fi

cat <<EOF

Next steps:
  1. Edit $TARGET/AGENTS.md — fill in <<PLACEHOLDER>> markers. Keep it under ~100 lines.
  2. Edit $TARGET/ARCHITECTURE.md — draft the Codemap section from your top-level dirs.
  3. Stub each $TARGET/docs/*.md with at least "why this doc exists" + one section.
  4. Commit. Consider adding a CI check for AGENTS.md line count and cross-link validity.
EOF

if [[ "$INCLUDE_FRONTEND" -eq 0 ]]; then
  cat <<EOF

Note: FRONTEND.md was not scaffolded; the "Frontend conventions" row was
removed from AGENTS.md automatically. Pass --with-frontend to keep both.
EOF
fi

cat <<EOF

See $SKILL_ROOT/references/ for the two workflows (new-project / existing-project) and more examples.
EOF
