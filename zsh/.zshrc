# =========================
# Environment
# =========================

# Default editor (used by git, crontab, etc.)
export EDITOR=nvim

# Ensure proper color support
# export TERM=xterm-256color


# =========================
# History Configuration
# =========================

# Number of commands kept in memory and saved to file
HISTSIZE=10000
SAVEHIST=10000

# History file location
HISTFILE=~/.zsh_history

# Append to history instead of overwriting
setopt appendhistory

# Share history across all Zsh sessions
setopt sharehistory

# Ignore duplicate commands
setopt hist_ignore_dups

# Ignore commands that start with a space
setopt hist_ignore_space


# =========================
# Keybindings
# =========================

# Use Vi-style keybindings
# bindkey -v


# =========================
# Completion System
# =========================

# Load completion system
autoload -Uz compinit
compinit

# Enable interactive menu for completions
zstyle ':completion:*' menu select

# Case-insensitive completion (e.g. 'cd dow' matches Downloads)
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'


# =========================
# zsh-autosuggestions
# =========================

# Enable fish-like autosuggestions based on history
if [ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Accept suggestion with → (right arrow)
bindkey '^[[C' forward-char


# =========================
# Shell Behavior Tweaks
# =========================

# Allow changing directories without typing 'cd'
setopt auto_cd

# Enable minor spelling correction for commands
setopt correct


# =========================
# Aliases (quality of life)
# =========================

# Safer and more useful ls defaults
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'
alias lt='eza --tree --level=2 --icons'
alias lta='eza --tree --level=3 --all --icons'

# Neovim
alias nv='nvim'

# Git shortcuts
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'


# =========================
# fzf Integration (optional)
# =========================

if command -v fzf >/dev/null 2>&1; then
    source <(fzf --zsh)
fi

# Optional: directory preview for Alt+C
# Requires eza
# export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always {}'"


# =========================
# zoxide (smart cd replacement)
# =========================

# Initializes zoxide if installed
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"

  # Optional: replace cd with zoxide
  alias cd='z'
fi


# =========================
# Prompt Configuration
# =========================

setopt PROMPT_SUBST

# Use Starship prompt if installed (fast + minimal)
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
else
  # Fallback prompt (username@host:path)
  PROMPT='%F{cyan}%n@%m%f:%F{yellow}%~%f %# '
fi


# =========================
# zsh-syntax-highlighting
# =========================

# Syntax highlighting for commands
if [ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi


# =========================
# Performance Debugging (optional)
# =========================

# Uncomment to profile startup time
# zmodload zsh/zprof
# zprof
