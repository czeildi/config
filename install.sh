#!/usr/bin/env bash
# Link the dotfiles in this repo into $HOME and hook them into the shell.
# Safe to run more than once. Also used by VS Code dev containers
# (user setting "dotfiles.installCommand": "install.sh").
# Re-run with bash if started as "sh install.sh" (sh is often dash, which lacks bash features).
if [ -z "${BASH_VERSION:-}" ]; then exec bash "$0" "$@"; fi
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"

# 1. Symlink every dotfile at the repo root into $HOME.
#    A real file already there is kept as <name>.bak instead of being overwritten.
shopt -s nullglob
for path in "$repo"/.[!.]*; do
  name="$(basename "$path")"
  case "$name" in .git|.gitignore|.github) continue ;; esac
  target="$HOME/$name"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "$target.bak"
    echo "backed up $target -> $target.bak"
  fi
  ln -sfn "$path" "$target"
  echo "linked $target -> $path"
done

# 2. Include the shared git settings via git's second global file, ~/.config/git/config.
#    ~/.gitconfig is never created or changed here: it holds each machine's identity and signing
#    key, and VS Code copies the host's ~/.gitconfig into dev containers only if none exists yet.
#    Git reads both files; ~/.gitconfig is read last, so its values win.
include='~/config/gitconfig'
xdg="${XDG_CONFIG_HOME:-$HOME/.config}/git/config"
mkdir -p "$(dirname "$xdg")"
if ! git config -f "$xdg" --get-all include.path 2>/dev/null | grep -qxF "$include"; then
  git config -f "$xdg" --add include.path "$include"
  echo "added include of $include to $xdg"
fi
# Earlier versions of this script put the include in ~/.gitconfig: remove it from there.
if [ -f "$HOME/.gitconfig" ] && git config -f "$HOME/.gitconfig" --get-all include.path 2>/dev/null | grep -qxF "$include"; then
  git config -f "$HOME/.gitconfig" --unset-all include.path '^~/config/gitconfig$'
  echo "removed old include of $include from ~/.gitconfig"
fi
[ "$repo" = "$HOME/config" ] || echo "warning: repo is at $repo, but git includes ~/config/gitconfig" >&2

# 3. Make the shells load the aliases (and, in bash, the prompt).
#    The marker line keeps this from being added twice.
marker="# >>> config repo >>>"

if ! grep -qF "$marker" "$HOME/.bashrc" 2>/dev/null; then
  cat >> "$HOME/.bashrc" <<'EOF'

# >>> config repo >>>
[ -f ~/.aliases ] && . ~/.aliases
[ -f ~/.bash_prompt ] && . ~/.bash_prompt
[ -f ~/.bash_settings ] && . ~/.bash_settings
# <<< config repo <<<
EOF
  echo "updated ~/.bashrc"
fi

if [ -f "$HOME/.zshrc" ] && ! grep -qF "$marker" "$HOME/.zshrc"; then
  cat >> "$HOME/.zshrc" <<'EOF'

# >>> config repo >>>
[ -f ~/.aliases ] && . ~/.aliases
# <<< config repo <<<
EOF
  echo "updated ~/.zshrc"
fi
