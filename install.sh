#!/usr/bin/env bash
# Install dowse as a Claude Code skill.
# Usage: ./install.sh [--global | --project DIR | --uninstall-global]
# Default: prints what it would do and exits (dry run). Nothing is changed without a flag.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
name=dowse
files=(SKILL.md reference scripts)

copy_to() {
  dest="$1/$name"
  mkdir -p "$dest"
  for f in "${files[@]}"; do cp -r "$here/$f" "$dest/"; done
  chmod +x "$dest/scripts/check-brief.sh"
  echo "installed: $dest"
}

case "${1:-}" in
  --global) copy_to "$HOME/.claude/skills" ;;
  --project) [ -n "${2:-}" ] || { echo "usage: --project DIR" >&2; exit 2; }; copy_to "$2/.claude/skills" ;;
  --uninstall-global) rm -rf "$HOME/.claude/skills/$name"; echo "removed: $HOME/.claude/skills/$name" ;;
  *) echo "dry run. would copy SKILL.md reference/ scripts/ to:"
     echo "  global:  $HOME/.claude/skills/$name   (./install.sh --global)"
     echo "  project: DIR/.claude/skills/$name     (./install.sh --project DIR)" ;;
esac
