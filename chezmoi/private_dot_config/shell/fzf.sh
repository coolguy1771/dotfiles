# fzf options. Sourced by ~/.zshrc and ~/.bashrc when fzf is installed.
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --info=inline"
export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window down:3:hidden"
export FZF_ALT_C_OPTS="--preview 'tree -L 2 -C {} 2>/dev/null || ls -la {}'"

# Prefer fd (fdfind on Debian/Ubuntu): fast, and it respects .gitignore
if command -v fd >/dev/null 2>&1; then _fzf_fd=fd
elif command -v fdfind >/dev/null 2>&1; then _fzf_fd=fdfind
fi
if [ -n "${_fzf_fd:-}" ]; then
  export FZF_DEFAULT_COMMAND="$_fzf_fd --type f --hidden --follow --exclude .git"
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND="$_fzf_fd --type d --hidden --follow --exclude .git"
fi
unset _fzf_fd

if command -v bat >/dev/null 2>&1; then _fzf_bat=bat
elif command -v batcat >/dev/null 2>&1; then _fzf_bat=batcat
fi
export FZF_CTRL_T_OPTS="--preview '${_fzf_bat:-cat} --style=numbers --color=always --line-range=:300 {} 2>/dev/null || cat {}'"
unset _fzf_bat
