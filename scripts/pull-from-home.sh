#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
home_dir="${HOME}"

# Home-relative files mirrored under home/ (installed back via symlink).
home_files=(
  .zprofile
  .zshrc
  .tmux.conf
  .gitconfig
  .bunfig.toml
  .codex/hooks.json
  .config/git/ignore
  .config/ponytail/config.json
  .config/rex/init.lua
  .config/uv/uv.toml
  .config/zed/settings.json
  .config/zed/keymap.json
  .ai-usage/claude-statusline.sh
  .claude/statusline.sh
  "Library/Application Support/Code/User/settings.json"
  "Library/Application Support/com.mitchellh.ghostty/config.ghostty"
)

# Known token shapes plus generic KEY=longvalue assignments. Secrets belong in
# ~/.zshrc.local (untracked), never in a tracked file: this repo is public.
secret_pattern='(sk-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9]{20,}|gho_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|thing_pat_[A-Za-z0-9_-]{20,}|apikey_[A-Za-z0-9_]{20,}|fc-[a-f0-9]{24,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----|(API_KEY|TOKEN|SECRET|PASSWORD)=["'"'"']?[A-Za-z0-9_./+-]{16,})'

sync_dir() {
  local source_path="$1"
  local target_path="$2"

  # Already symlinked into this repo by install.sh: nothing to copy.
  if [ -d "${source_path}" ] && ! [ "${source_path}" -ef "${target_path}" ]; then
    mkdir -p "${target_path}"
    # --copy-unsafe-links: skill symlinks point at ~/.agents via relative paths
    # that don't exist inside the repo, so store their contents instead.
    # synced/ and .trash/ are Claude Code's own skill caches, not user config.
    rsync -a --delete --copy-unsafe-links --exclude='.DS_Store' --exclude='synced/' --exclude='.trash/' \
      "${source_path}/" "${target_path}/"
  fi
}

copy_file() {
  local source_path="$1"
  local target_path="$2"

  if [ -f "${source_path}" ] && ! [ "${source_path}" -ef "${target_path}" ]; then
    mkdir -p "$(dirname "${target_path}")"
    cp "${source_path}" "${target_path}"
  fi
}

sync_dir "${home_dir}/.agents/skills" "${repo_dir}/agents/skills"
# Shared skills live once, in agents/skills; claude/skills links to them.
claude_skills="${home_dir}/.claude/skills"
if [ -d "${claude_skills}" ] && ! [ "${claude_skills}" -ef "${repo_dir}/claude/skills" ]; then
  for skill in "${claude_skills}"/*; do
    name="$(basename "${skill}")"
    if ! [ -L "${skill}" ] && [ -d "${repo_dir}/agents/skills/${name}" ]; then
      echo "Refusing: ${skill} is a second copy of ~/.agents/skills/${name}." >&2
      echo "Merge any changes into ~/.agents/skills/${name}, then replace the copy with a link to it." >&2
      exit 1
    fi
  done
  find "${repo_dir}/claude/skills" -mindepth 1 -maxdepth 1 -exec rm -r {} +
  for skill in "${claude_skills}"/*; do
    name="$(basename "${skill}")"
    if [ -d "${repo_dir}/agents/skills/${name}" ]; then
      ln -s "../../agents/skills/${name}" "${repo_dir}/claude/skills/${name}"
    elif [ -d "${skill}" ] && [ "${name}" != synced ]; then
      sync_dir "${skill}" "${repo_dir}/claude/skills/${name}"
    else
      copy_file "${skill}" "${repo_dir}/claude/skills/${name}"
    fi
  done
fi
sync_dir "${home_dir}/.claude/output-styles" "${repo_dir}/claude/output-styles"
sync_dir "${home_dir}/.pi/agent/extensions" "${repo_dir}/pi/extensions"
sync_dir "${home_dir}/.pi/agent/themes" "${repo_dir}/pi/themes"
sync_dir "${home_dir}/.pi/agent/prompts" "${repo_dir}/pi/prompts"
# pi reads ~/.agents/skills itself, so skip links to it. hallmark is a repo
# symlink to claude/skills/hallmark.
pi_skills="${home_dir}/.pi/agent/skills"
if [ -d "${pi_skills}" ] && ! [ "${pi_skills}" -ef "${repo_dir}/pi/skills" ]; then
  find "${repo_dir}/pi/skills" -mindepth 1 -maxdepth 1 -type d -exec rm -r {} +
  for skill in "${pi_skills}"/*; do
    name="$(basename "${skill}")"
    if ! [ -L "${skill}" ] && [ "${name}" != hallmark ]; then
      sync_dir "${skill}" "${repo_dir}/pi/skills/${name}"
    fi
  done
fi

copy_file "${home_dir}/.claude/CLAUDE.md" "${repo_dir}/CLAUDE.md"
copy_file "${home_dir}/.claude/AGENTS.md" "${repo_dir}/AGENTS.md"
# autoMode.environment describes whichever project it was generated in (repo
# names, local paths), so it stays out of this public repo.
if ! [ "${home_dir}/.claude/settings.json" -ef "${repo_dir}/claude/settings.json" ]; then
  jq 'del(.autoMode)' "${home_dir}/.claude/settings.json" > "${repo_dir}/claude/settings.json"
fi
copy_file "${home_dir}/.pi/agent/APPEND_SYSTEM.md" "${repo_dir}/pi/APPEND_SYSTEM.md"
# Codex's config.toml also holds project paths and machine state: keep only
# the model choice and status line.
if [ -f "${home_dir}/.codex/config.toml" ]; then
  mkdir -p "${repo_dir}/codex"
  awk '
    /^\[/ { section = $0; if (section == "[tui]") print "\n[tui]"; next }
    section == "" && /^(model|model_reasoning_effort) = / { print }
    section == "[tui]" && /^status_line(_use_colors)? = / { print }
  ' "${home_dir}/.codex/config.toml" > "${repo_dir}/codex/config.toml"
fi
copy_file "${home_dir}/.pi/agent/settings.json" "${repo_dir}/pi/settings.json"
copy_file "${home_dir}/.pi/agent/npm/package.json" "${repo_dir}/pi/npm/package.json"
copy_file "${home_dir}/.pi/agent/npm/package-lock.json" "${repo_dir}/pi/npm/package-lock.json"

for relative_path in "${home_files[@]}"; do
  copy_file "${home_dir}/${relative_path}" "${repo_dir}/home/${relative_path}"
done

# Brew formulae, casks, VS Code extensions, uv tools and global npm packages.
if command -v brew >/dev/null 2>&1; then
  # Local taps have no remote, so they'd break `brew bundle install` elsewhere.
  brew bundle dump --file=- | grep -v '^tap "local/' > "${repo_dir}/Brewfile"
fi

if leaks="$(grep -rEnI --exclude-dir=.git "${secret_pattern}" "${repo_dir}")"; then
  echo "Refusing: secret-looking values found. Move them to ~/.zshrc.local and re-run." >&2
  echo "${leaks}" | cut -c1-120 >&2
  exit 1
fi

echo "Synced agent, shell and CLI config into ${repo_dir}"
