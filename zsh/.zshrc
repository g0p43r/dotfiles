# ═══════════════════════════════════════════════════════════════
# 🔧 БАЗОВЫЕ НАСТРОЙКИ
# ═══════════════════════════════════════════════════════════════

export EDITOR="nvim"
export VISUAL="nvim"
export LANG="en_US.UTF-8"

# История
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# ═══════════════════════════════════════════════════════════════
# 📁 PATH
# ═══════════════════════════════════════════════════════════════

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
# export PATH="/usr/local/go/bin:$PATH"

# ═══════════════════════════════════════════════════════════════
# 🎨 ALIASES
# ═══════════════════════════════════════════════════════════════

# Основные
alias v="nvim"
alias c="clear"
alias q="exit"
alias tree="eza -T --icons"

# Навигация
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

# ls / eza
if command -v eza &>/dev/null; then
  alias ls="eza --icons"
  alias ll="eza -la --icons"
  alias la="eza -a --icons"
  alias lt="eza --tree --icons"
else
  alias ll="ls -la"
  alias la="ls -a"
fi

# bat вместо cat
if command -v bat &>/dev/null; then
  alias cat="bat -pp"
fi

# Git
alias g="git"
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git log --oneline -10"
alias gd="git diff"
alias gclean="git branch | grep -v "$(git branch --show-current)" | xargs git branch -D"

# Docker
alias d="docker"
alias dc="docker compose"
alias dps="docker ps"
alias dpsa="docker ps -a"

# ═══════════════════════════════════════════════════════════════
# 🛠️ FUNCTIONS
# ═══════════════════════════════════════════════════════════════

# Docker exec в контейнер с bash/sh
function dsh() {
  docker exec -it "$1" /bin/bash || docker exec -it "$1" /bin/sh
}

# Быстрый прототип Go
function goplay() {
  mkdir -p /tmp/goplay && cd /tmp/goplay || return
  cat >main.go <<EOF
package main

import "fmt"

func main() {
    fmt.Println("Hello, World!")
}
EOF
  nvim main.go
}

# Создать директорию и перейти в неё
function mkcd() {
  mkdir -p "$1" && cd "$1"
}

# ═══════════════════════════════════════════════════════════════
# 🚀 PERFORMANCE OPTIMIZATIONS
# ═══════════════════════════════════════════════════════════════

# Кэширование completion
autoload -Uz compinit
if [[ -n ${ZDOTDIR}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

# Явно включаем completion по Tab и удобное меню вариантов.
zmodload zsh/complist
autoload -Uz bashcompinit && bashcompinit

zstyle ':completion:*' menu select
zstyle ':completion:*' completer _complete _ignored _approximate
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' squeeze-slashes true
zstyle ':completion:*' special-dirs true

# ═══════════════════════════════════════════════════════════════
# 🔌 PLUGINS (опционально)
# ═══════════════════════════════════════════════════════════════

# zsh-autosuggestions
if [[ -f $HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source $HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# zsh-syntax-highlighting
if [[ -f $HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source $HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# ═══════════════════════════════════════════════════════════════
# 🧪 FZF / MATRIX UX
# ═══════════════════════════════════════════════════════════════

if command -v fzf &>/dev/null; then
  eval "$(fzf --zsh)"
  export FZF_DEFAULT_OPTS="--height=45% --layout=reverse --border=rounded --info=inline-right --prompt='λ ' --pointer='󰁔' --marker='󰄬' --color=bg+:#1a1423,bg:#120f18,spinner:#72f1b8,hl:#ff7edb --color=fg:#f8f8f2,header:#36f9f6,info:#7dcfff,pointer:#72f1b8 --color=marker:#ff7edb,fg+:#ffffff,prompt:#72f1b8,hl+:#36f9f6"
  export FZF_CTRL_T_COMMAND='fd --type f --hidden --follow --exclude .git 2>/dev/null || find . -type f'
  export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always --line-range=:200 {} 2>/dev/null || sed -n \"1,200p\" {}'"
  export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --icons --color=always {} 2>/dev/null || ls -la {}'"
fi

# fzf --zsh перезаписывает Tab, поэтому возвращаем стандартный zsh completion.
bindkey '^I' expand-or-complete
bindkey -M menuselect '^I' menu-complete
bindkey -M menuselect '^[[Z' reverse-menu-complete

# Принимаем серую autosuggestion правой стрелкой.
bindkey '^[[C' forward-char
bindkey '^[[1;5C' forward-word

# ═══════════════════════════════════════════════════════════════
# 🚀 OH MY POSH PROMPT
# ═══════════════════════════════════════════════════════════════

export POSH_THEME="$HOME/.config/ohmyposh/matrix.omp.json"
eval "$(oh-my-posh init zsh --config "$POSH_THEME")"

# ═══════════════════════════════════════════════════════════════
# 🔧 EXTERNAL CONFIGS
# ═══════════════════════════════════════════════════════════════

# JetBrains
___MY_VMOPTIONS_SHELL_FILE="${HOME}/.jetbrains.vmoptions.sh"
[[ -f "${___MY_VMOPTIONS_SHELL_FILE}" ]] && source "${___MY_VMOPTIONS_SHELL_FILE}"

# Local config (для machine-specific настроек)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# ═══════════════════════════════════════════════════════════════
# 🎉 WELCOME MESSAGE
# ═══════════════════════════════════════════════════════════════

# Показываем приветствие только в интерактивном shell первого уровня
if [[ -o interactive && "${SHLVL:-1}" -eq 1 ]]; then
  if command -v fastfetch &>/dev/null; then
    fastfetch --config "$HOME/.config/fastfetch/config.jsonc"
    print -P "%F{green}[%D{%H:%M:%S}]%f %F{cyan}go build whatever-you-want%f"
  elif command -v pfetch &>/dev/null; then
    pfetch
  else
    echo "λ $(whoami)@$(hostname) | $(date '+%A %H:%M')"
  fi
fi

export PATH=$PATH:$HOME/sonar-scanner-7.3.0.5189-macosx-aarch64/bin:$PATH
