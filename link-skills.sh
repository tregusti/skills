#!/usr/bin/env bash
#
# Symlink the skills in this repo's ./skills/active/ directory into the skill
# directories the agents read, so they pick up the local versions directly
# (no `npx skills` / clone needed):
#
#   ~/.claude/skills   Claude Code
#   ~/.agents/skills   Codex, Cursor, Gemini CLI, and other agents sharing
#                      the .agents/skills convention
#
# Override either with CLAUDE_SKILLS_DIR / AGENT_SKILLS_DIR.
#
# Skills under ./skills/in-progress/ are deliberately NOT linked.
#
# For each skill, in each destination:
#   - if no link exists, create it
#   - if a link already exists pointing here, leave it (already linked)
#   - if something else is there (a different link or a real dir), warn: conflict
#
set -euo pipefail

# Directory this script lives in, so it works regardless of cwd.
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$REPO_DIR/skills/active"

DEST_DIRS=(
  "${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
  "${AGENT_SKILLS_DIR:-$HOME/.agents/skills}"
)

linked=0 skipped=0 conflicts=0

# link_skill <src> <dest>
link_skill() {
  local src="$1" dest="$2" name target resolved
  name="$(basename "$src")"

  if [ ! -e "$dest" ] && [ ! -L "$dest" ]; then
    ln -s "$src" "$dest"
    echo "  linked:   $name -> $src"
    linked=$((linked + 1))
  elif [ -L "$dest" ]; then
    target="$(readlink "$dest")"
    # Resolve to an absolute path for a reliable comparison.
    resolved="$(cd "$(dirname "$dest")" && cd "$(dirname "$target")" 2>/dev/null && pwd)/$(basename "$target")"
    if [ "$resolved" = "$src" ]; then
      echo "  ok:       $name (already links here)"
      skipped=$((skipped + 1))
    else
      echo "  CONFLICT: $name -> $target (points elsewhere, not this repo)"
      conflicts=$((conflicts + 1))
    fi
  else
    echo "  CONFLICT: $name exists and is not a symlink"
    conflicts=$((conflicts + 1))
  fi
}

for dest_dir in "${DEST_DIRS[@]}"; do
  echo "$dest_dir"
  mkdir -p "$dest_dir"

  for src in "$SRC_DIR"/*/; do
    [ -d "$src" ] || continue
    src="${src%/}" # strip trailing slash
    link_skill "$src" "$dest_dir/$(basename "$src")"
  done

  echo
done

echo "done: $linked linked, $skipped already ok, $conflicts conflict(s)"
[ "$conflicts" -eq 0 ]
