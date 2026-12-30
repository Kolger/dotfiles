# Dotfiles

## Skills

Symlink all skills from `.agents/skills/` into `~/.agents/skills/` (and `~/.claude/skills/` if `~/.claude` exists, `~/.gemini/config/skills/` if `~/.gemini` exists):

```sh
./install-skills.sh
```

## Pi

- Extensions and themes only: `pi install git:github.com/OWNER/dotfiles`.
- Full profile: clone this repository and run `./pi/install.sh`.

See the [installation guide](pi/README.md) for requirements and updates.

## Orca

Install the Rex · Merino theme plugin (dark/light UI + terminal palettes):

```sh
orca plugin install ~/code/dotfiles/orca/plugins/rex-merino-theme
```
