#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
timestamp="$(date +%Y%m%d-%H%M%S)"

backup_then_link() {
  local source_path="$1"
  local target_path="$2"

  [ -e "${source_path}" ] || return 0
  mkdir -p "$(dirname "${target_path}")"

  if [ -L "${target_path}" ]; then
    rm "${target_path}"
  elif [ -e "${target_path}" ]; then
    mv "${target_path}" "${target_path}.backup-${timestamp}"
    echo "Backed up ${target_path} -> ${target_path}.backup-${timestamp}"
  fi

  ln -s "${source_path}" "${target_path}"
  echo "Linked ${target_path} -> ${source_path}"
}

backup_then_link "${repo_dir}/agents/skills" "${HOME}/.agents/skills"
backup_then_link "${repo_dir}/claude/skills" "${HOME}/.claude/skills"
backup_then_link "${repo_dir}/claude/output-styles" "${HOME}/.claude/output-styles"
backup_then_link "${repo_dir}/claude/settings.json" "${HOME}/.claude/settings.json"
backup_then_link "${repo_dir}/CLAUDE.md" "${HOME}/.claude/CLAUDE.md"
backup_then_link "${repo_dir}/AGENTS.md" "${HOME}/.claude/AGENTS.md"
backup_then_link "${repo_dir}/CLAUDE.md" "${HOME}/.pi/agent/AGENTS.md"
backup_then_link "${repo_dir}/pi/extensions" "${HOME}/.pi/agent/extensions"
backup_then_link "${repo_dir}/pi/themes" "${HOME}/.pi/agent/themes"
backup_then_link "${repo_dir}/pi/prompts" "${HOME}/.pi/agent/prompts"
backup_then_link "${repo_dir}/pi/skills" "${HOME}/.pi/agent/skills"
backup_then_link "${repo_dir}/pi/APPEND_SYSTEM.md" "${HOME}/.pi/agent/APPEND_SYSTEM.md"
backup_then_link "${repo_dir}/pi/settings.json" "${HOME}/.pi/agent/settings.json"
backup_then_link "${repo_dir}/pi/npm/package.json" "${HOME}/.pi/agent/npm/package.json"
backup_then_link "${repo_dir}/pi/npm/package-lock.json" "${HOME}/.pi/agent/npm/package-lock.json"

backup_then_link "${repo_dir}/CLAUDE.md" "${HOME}/.codex/AGENTS.md"
# Copied, not linked: Codex writes project paths into this file.
if ! [ -e "${HOME}/.codex/config.toml" ]; then
  mkdir -p "${HOME}/.codex"
  cp "${repo_dir}/codex/config.toml" "${HOME}/.codex/config.toml"
fi

while IFS= read -r -d '' repo_file; do
  backup_then_link "${repo_file}" "${HOME}/${repo_file#"${repo_dir}/home/"}"
done < <(find "${repo_dir}/home" -type f -print0)

# Secrets are never tracked; keep the sourced file present so it's obvious where they go.
[ -e "${HOME}/.zshrc.local" ] || install -m 600 /dev/null "${HOME}/.zshrc.local"

if command -v brew >/dev/null 2>&1; then
  brew bundle install --file="${repo_dir}/Brewfile"
else
  echo "Homebrew not found: install it, then run: brew bundle install --file=${repo_dir}/Brewfile"
fi

# After brew, which provides Node. The installer links pi into ~/.local/bin only
# if that is on PATH; piping to cat keeps it from launching pi mid-script.
if ! [ -x "${HOME}/.pi/agent/bin/pi" ]; then
  curl -fsSL https://pi.dev/install.sh | PATH="${HOME}/.local/bin:${PATH}" sh | cat
fi

# Last and non-fatal: a cask fails if its app was already installed by hand.
if command -v brew >/dev/null 2>&1; then
  brew bundle install --file="${repo_dir}/Brewfile.apps" || echo "Some apps were not installed; see the errors above."
fi

echo "Install complete."
