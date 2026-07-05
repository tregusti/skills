#!/usr/bin/env bash
#
# Symlink the skills in this repo's ./skills/ directory into ~/.claude/skills/
# so Claude picks up the local versions directly (no `npx skills` / clone needed).
#
# For each skill:
#   - if no link exists, create it
#   - if a link already exists pointing here, leave it (already linked)
#   - if something else is there (a different link or a real dir), warn: conflict
#
set -euo pipefail

# Directory this script lives in, so it works regardless of cwd.
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$REPO_DIR/skills"
DEST_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

mkdir -p "$DEST_DIR"

linked=0 skipped=0 conflicts=0

for src in "$SRC_DIR"/*/; do
	[ -d "$src" ] || continue
	src="${src%/}"                 # strip trailing slash
	name="$(basename "$src")"
	dest="$DEST_DIR/$name"

	if [ ! -e "$dest" ] && [ ! -L "$dest" ]; then
		ln -s "$src" "$dest"
		echo "linked:   $name -> $src"
		linked=$((linked + 1))
	elif [ -L "$dest" ]; then
		target="$(readlink "$dest")"
		# Resolve to an absolute path for a reliable comparison.
		resolved="$(cd "$(dirname "$dest")" && cd "$(dirname "$target")" 2>/dev/null && pwd)/$(basename "$target")"
		if [ "$resolved" = "$src" ]; then
			echo "ok:       $name (already links here)"
			skipped=$((skipped + 1))
		else
			echo "CONFLICT: $name -> $target (points elsewhere, not this repo)"
			conflicts=$((conflicts + 1))
		fi
	else
		echo "CONFLICT: $name exists and is not a symlink"
		conflicts=$((conflicts + 1))
	fi
done

echo
echo "done: $linked linked, $skipped already ok, $conflicts conflict(s)"
[ "$conflicts" -eq 0 ]
