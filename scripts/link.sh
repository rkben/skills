#!/usr/bin/env bash
# Link every skill in this repo into the local skill directories:
#   ~/.claude/skills   Claude Code
#   ~/.agents/skills   Codex and other Agent Skills harnesses
# Each entry is a symlink into this repo, so editing a skill here is live.
# Re-run after adding or renaming a skill.
#
# A symlink of the same name is repointed here (that is how these replace an
# upstream skill of the same name). A real directory of the same name is left
# alone and reported. Nothing is deleted.
#
#   link.sh            link every skill
#   link.sh --no-rkb   leave out the skills in PERSONAL, which carry rkb's own
#                      machine setup and would be wrong on anyone else's
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
DESTS=("$HOME/.claude/skills" "$HOME/.agents/skills")
PERSONAL=("setup-repo")

skip_personal=false
for arg in "$@"; do
  case "$arg" in
    --no-rkb) skip_personal=true ;;
    *) echo "usage: link.sh [--no-rkb]" >&2; exit 2 ;;
  esac
done

is_personal() {
  local name
  for name in "${PERSONAL[@]}"; do
    [ "$name" = "$1" ] && return 0
  done
  return 1
}

for DEST in "${DESTS[@]}"; do
  mkdir -p "$DEST"
  for src in "$REPO"/skills/*/; do
    src="${src%/}"
    name="$(basename "$src")"
    target="$DEST/$name"
    if $skip_personal && is_personal "$name"; then
      echo "left out $name (--no-rkb)"
      continue
    fi
    if [ -e "$target" ] && [ ! -L "$target" ]; then
      echo "skipped $name: $target is a real directory, move it away first" >&2
      continue
    fi
    ln -sfn "$src" "$target"
    echo "linked  $name -> $DEST"
  done

  # Whatever else is installed there. Model-invoked skills among these can
  # still start on their own, so this is the list to prune by hand.
  others=()
  for entry in "$DEST"/*; do
    [ -e "$entry" ] || [ -L "$entry" ] || continue
    name="$(basename "$entry")"
    [ -d "$REPO/skills/$name" ] || others+=("$name")
  done
  if [ "${#others[@]}" -gt 0 ]; then
    echo "also in $DEST, not from this repo: ${others[*]}"
  fi
done
