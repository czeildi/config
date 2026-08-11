# config
set of settings such as keybindings for different programs I use


## terminal prompt for folder (without full path) and git branch

```bash
parse_git_branch() {
  local branch
  branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) && echo " ($branch)"
}

PS1='\[\e[32m\]\[\e[0m\]\[\e[36m\]\W\[\e[0m\]\[\e[33m\]$(parse_git_branch)\[\e[0m\]\$ '
```
