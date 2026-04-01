# =========================
# Minimal Zsh Config
# =========================
fpath+=($HOME/.zsh/pure)
# Enable extended globbing
setopt EXTENDED_GLOB

# Better completion system
autoload -Uz compinit
compinit

# History settings
HISTSIZE=5000
SAVEHIST=5000
HISTFILE=~/.zsh_history
setopt INC_APPEND_HISTORY  # save immediately
setopt SHARE_HISTORY       # share between terminals

# Prompt: clean, modern, fish-like
autoload -Uz promptinit
promptinit
prompt pure  # lightweight, elegant prompt (requires pure theme)

# Colors
autoload -U colors && colors
export LSCOLORS=ExFxBxDxCxegedabagacad  # macOS style, change if Linux

# Fish-like keybindings (Vi insert mode style)
bindkey -v            # Enable vi mode
bindkey '^R' history-incremental-search-backward
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line

# Autocomplete with menu selection
zstyle ':completion:*' menu select
zstyle ':completion:*' select-prompt '%SScrolling active: %p%s'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# Enable autosuggestions (optional, fast)
if [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Enable syntax highlighting (optional, fast)
if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# Aliases
alias la='ls -lAhG'
alias ls='eza --icons'
alias q='exit'
# Fish-like shortcuts
bindkey '^A' beginning-of-line
bindkey '^E' end-of-line
bindkey '^K' kill-line
bindkey '^U' backward-kill-line
bindkey '^W' backward-kill-word
bindkey '^Y' yank

# Theme and visuals tweaks
export DEFAULT_USER=$USER
export TERM="xterm-256color"
setopt PROMPT_SUBST

echo ""
fastfetch --config examples/9.jsonc
