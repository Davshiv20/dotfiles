# dotfiles

Agent, shell, and CLI configuration for my Mac. **This repo is public.**

## What is tracked

```text
AGENTS.md, CLAUDE.md       -> ~/.claude/
claude/settings.json       -> ~/.claude/settings.json
claude/skills/             -> ~/.claude/skills/ (shared skills link to agents/skills/)
claude/output-styles/      -> ~/.claude/output-styles/
agents/skills/             -> ~/.agents/skills/
pi/                        -> ~/.pi/agent/ (extensions, themes, prompts, skills,
                              APPEND_SYSTEM.md, settings, npm)
home/<path>                -> ~/<path>  (.zshrc, .gitconfig, .tmux.conf, .bunfig.toml,
                                         git ignore, uv, zed, rex, ghostty, VS Code,
                                         ponytail, codex hooks, .claude/statusline.sh)
codex/config.toml          -> copied to ~/.codex/config.toml if missing (model, status line)
Brewfile.apps              -> Mac apps, maintained by hand
Brewfile                   -> brew formulae, casks, VS Code extensions,
                              uv tools, global npm packages
```

Not tracked: secrets, `~/.config/gh`, `~/.config/thing` (contain tokens),
Claude memories/caches/plans, and Claude's account-synced skills (`~/.claude/skills/synced`).

## Secrets

Secrets live in `~/.zshrc.local`, which is untracked and sourced by `.zshrc`.
`pull-from-home.sh` refuses to finish if it finds a secret-looking value anywhere in the repo.

## Sync this machine into the repo

```sh
./scripts/pull-from-home.sh
git diff
git commit -am "Update config" && git push
```

## Install on a new machine

```sh
git clone https://github.com/Davshiv20/dotfiles.git ~/Desktop/dotfiles
~/Desktop/dotfiles/scripts/install.sh
```

The script symlinks everything into place. Any existing file is first moved to
`<file>.backup-YYYYMMDD-HHMMSS`. Then it runs `brew bundle install` and installs pi with
its official installer if it is missing. Put your secrets in `~/.zshrc.local` afterwards.

Mac apps install last, from `Brewfile.apps`. Install these by hand:

- App Store: Amphetamine, Microsoft PowerPoint, Numbers
- Vendor download: Asklight, CuaDriver, Nitrate, tablo, Wel

Then create a new SSH key, and log in to Codex, pi, GitHub and Snowflake.

Paths in `.zshrc` and `claude/settings.json` assume the username `apple`.

Single branch: `main`.
