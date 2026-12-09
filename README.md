# config

Settings for the programs I use: shell aliases and prompt, git, RStudio, VS Code.

## What's here

| File | What it is | Installed by `install.sh` |
|---|---|---|
| `.aliases` | Shell aliases (bash and zsh) | yes, linked to `~/.aliases` |
| `.bash_prompt` | Bash prompt: current folder and git branch | yes, linked to `~/.bash_prompt` |
| `.bash_settings` | Bash history: 50k commands, no duplicates, shared between terminals | yes, linked to `~/.bash_settings` |
| `.inputrc` | Readline: ↑/↓ search history by prefix, case-insensitive completion | yes, linked to `~/.inputrc` |
| `.gitconfig` | Git identity, pull/rebase defaults, moved-line diff colors, `git cleanup` alias; includes `~/.gitconfig.local` | yes, linked to `~/.gitconfig` |
| `.gitignore_global` | Files ignored in every repo (R history and workspace, editor swap files) | yes, linked to `~/.gitignore_global` |
| `.tmux.conf` | tmux: mouse, 50k scrollback, numbering from 1 | yes, linked to `~/.tmux.conf` |
| `rstudio/rstudio-prefs.json` | RStudio preferences | no, copy to `~/.config/rstudio/` by hand |
| `ubuntu_install.sh` | Packages for a new Ubuntu machine | no, run by hand |

## Install

```bash
git clone https://github.com/czeildi/config.git ~/config
~/config/install.sh
```

`install.sh` symlinks every dotfile at the repo root into `$HOME` (an existing file is kept as `<name>.bak`) and adds a few lines to `~/.bashrc` (and `~/.zshrc` if present) that load `~/.aliases`, the prompt and the bash settings. It is safe to run more than once. Because the files are symlinks, edits in `$HOME` are edits in this repo: commit them from `~/config`.

To add a new dotfile, put it at the repo root and rerun `install.sh`.

### Machine-specific git settings

`.gitconfig` includes `~/.gitconfig.local`, which is not in this repo, for settings that only work on some machines. Commit signing goes there, on machines that have the GPG key:

```ini
# ~/.gitconfig.local
[gpg]
	program = gpg
[user]
	signingkey = 743F334DBA176AFD
[commit]
	gpgsign = true
```

Machines without the file (for example dev containers) commit unsigned instead of failing.

### `git cleanup`

Deletes local branches whose remote branch is gone (e.g. after a squash merge, when the host deletes the merged branch). Run it from `main`. Dry run, to see what it would delete:

```bash
git fetch --prune && git for-each-ref refs/heads --format='%(refname:short) %(upstream:track)' | awk '$2=="[gone]"{print $1}'
```

## VS Code dev containers

VS Code can clone this repo into every dev container it creates and run `install.sh` there. In VS Code **user** settings:

```jsonc
"dotfiles.repository": "czeildi/config",
"dotfiles.targetPath": "~/config",
"dotfiles.installCommand": "install.sh"
```

It runs when a container is created, so use **Dev Containers: Rebuild Container** to pick up changes. Docs: [Personalizing with dotfile repositories](https://code.visualstudio.com/docs/devcontainers/containers#_personalizing-with-dotfile-repositories).

No secrets in this repo: it is public and gets cloned into every container.
