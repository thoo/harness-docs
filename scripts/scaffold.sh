#!/usr/bin/env bash
# scaffold.sh — copy the harness-docs template tree into a target repo.
#
# Usage:
#   bash scripts/scaffold.sh <repo-root>
#
# Existing files are never overwritten. Empty subdirectories under exec-plans/
# get a .gitkeep so git tracks them.

set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <repo-root>" >&2
  exit 2
fi

TARGET="$1"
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

copy_if_absent() {
  local src="$1"
  local dst="$2"
  if [[ -e "$dst" ]]; then
    printf "skip (exists): %s\n" "$dst"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  cp "$src" "$dst"
  printf "wrote:         %s\n" "$dst"
}

# Root files
copy_if_absent "$TEMPLATES/AGENTS.md"       "$TARGET/AGENTS.md"
copy_if_absent "$TEMPLATES/ARCHITECTURE.md" "$TARGET/ARCHITECTURE.md"

# docs tree — walk every file under templates/docs/
while IFS= read -r -d '' file; do
  rel="${file#$TEMPLATES/docs/}"
  copy_if_absent "$file" "$TARGET/docs/$rel"
done < <(find "$TEMPLATES/docs" -type f -print0)

# Ensure active/ and completed/ exist with .gitkeep
for d in active completed; do
  dir="$TARGET/docs/exec-plans/$d"
  mkdir -p "$dir"
  keep="$dir/.gitkeep"
  if [[ ! -e "$keep" ]]; then
    : > "$keep"
    printf "wrote:         %s\n" "$keep"
  fi
done

cat <<EOF

Scaffold complete.

Next steps:
  1. Edit $TARGET/AGENTS.md — fill in <<PLACEHOLDER>> markers. Keep it under ~100 lines.
  2. Edit $TARGET/ARCHITECTURE.md — draft the Codemap section from your top-level dirs.
  3. Stub each $TARGET/docs/*.md with at least "why this doc exists" + one section.
  4. Commit. Consider adding a CI check for AGENTS.md line count and cross-link validity.

See $SKILL_ROOT/references/ for the two workflows (new-project / existing-project) and more examples.
EOF
