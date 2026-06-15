#!/usr/bin/env bash
file=$(jq -r '.tool_input.file_path // empty')
[[ "$file" == *.json || "$file" == *.md ]] && npx prettier --write "$file"
exit 0
