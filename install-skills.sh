#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
skills_src="$repo_dir/.agents/skills"

if [[ ! -d "$skills_src" ]]; then
  printf 'Skills directory not found: %s\n' "$skills_src" >&2
  exit 1
fi

agents_dir=${AGENTS_SKILLS_DIR:-"$HOME/.agents/skills"}
claude_dir=${CLAUDE_SKILLS_DIR:-"$HOME/.claude/skills"}
gemini_dir=${GEMINI_SKILLS_DIR:-"$HOME/.gemini/config/skills"}

shopt -s nullglob

link_into() {
  local target_dir=$1
  mkdir -p -- "$target_dir"

  # remove stale symlinks that point to removed/renamed skills in this repo
  local entry target
  for entry in "$target_dir"/*; do
    [[ -L "$entry" ]] || continue
    target=$(readlink "$entry")
    case "$target" in
      "$skills_src/"*)
        if [[ ! -e "$entry" ]]; then
          rm -- "$entry"
          printf 'removed: %s\n' "$entry"
        fi
        ;;
    esac
  done

  # create or update symlinks for each skill directory containing SKILL.md
  local skill_dir name dest
  for skill_dir in "$skills_src"/*/; do
    [[ -f "${skill_dir}SKILL.md" ]] || continue
    skill_dir=${skill_dir%/}
    name=$(basename -- "$skill_dir")
    dest="$target_dir/$name"

    if [[ -e "$dest" && ! -L "$dest" ]]; then
      printf 'skip (exists and not a symlink): %s\n' "$dest" >&2
      continue
    fi

    if [[ -L "$dest" && "$(readlink "$dest")" == "$skill_dir" ]]; then
      continue
    fi

    ln -sfn -- "$skill_dir" "$dest"
    printf 'linked: %s -> %s\n' "$dest" "$skill_dir"
  done
}

link_into "$agents_dir"

if [[ -n "${CLAUDE_SKILLS_DIR:-}" || -d "$HOME/.claude" ]]; then
  link_into "$claude_dir"
else
  printf 'skip (~/.claude not found): %s\n' "$claude_dir"
fi

if [[ -n "${GEMINI_SKILLS_DIR:-}" || -d "$HOME/.gemini" ]]; then
  link_into "$gemini_dir"
else
  printf 'skip (~/.gemini not found): %s\n' "$gemini_dir"
fi
