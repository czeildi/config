#!/usr/bin/env bash
# Link the dotfiles in this repo into $HOME and hook them into the shell.
# Safe to run more than once. Also used by VS Code dev containers
# (user setting "dotfiles.installCommand": "install.sh").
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

# 2. Make the shells load the aliases (and, in bash, the prompt).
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
