# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export TERM=xterm-256color

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-autosuggestions copyfile zsh-syntax-highlighting)
# zsh-autocomplete

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias v="vim"
alias nv="nvim"
alias cat="bat"
alias l="lsd -lh"
alias la="lsd -lah"
alias ls="lsd"
alias du="dust"
alias df="duf"
alias k="kubectl"
alias h="helm"
alias mkdir="mkdir -p"
alias otter="otter-launcher"
alias c="clear"
alias y="yazi"
alias fetch="fastfetch"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

typeset -g POWERLEVEL9K_INSTANT_PROMPT=off


if [[ "$TERM_PROGRAM" != "vscode" && "$TERM_PROGRAM" != "Code" && "$TERM_PROGRAM" != "Zed" ]]; then
  
  MAX_ALLOWED_WIDTH=35
  POKEMON_FILE=$(mktemp)
  NITCH_FILE=$(mktemp)
  
  # Пытаемся найти покемона, который влезет в лимит
  for attempt in {1..5}; do
    krabby random 1,2,3,4,6 --no-title -s > "$POKEMON_FILE"
    
    # Проверка ширины через Python (exit 0 если ок)
    if python3 - "$POKEMON_FILE" "$MAX_ALLOWED_WIDTH" <<'EOF'
import sys, re
ansi_strip = lambda s: re.sub(r"\x1b\[[0-9;]*[mKHGJ]", "", s)
with open(sys.argv[1], encoding="utf-8") as f:
    lines = f.read().splitlines()
if all(len(ansi_strip(line)) <= int(sys.argv[2]) for line in lines):
    sys.exit(0)
sys.exit(1)
EOF
    then
      break
    fi
  done

  # Генерируем nitch++ во временный файл
  nitch++ > "$NITCH_FILE"

  # Склеиваем всё красиво
  python3 - "$POKEMON_FILE" "$NITCH_FILE" <<'EOF'
import sys, re

ansi_strip = lambda s: re.sub(r"\x1b\[[0-9;]*[mKHGJ]", "", s)

with open(sys.argv[1], encoding="utf-8") as f:
    pokemon = f.read().splitlines()

with open(sys.argv[2], encoding="utf-8") as f:
    # Очищаем nitch++ от лишних пустых строк и логотипа Arch (первые 3-4 строки)
    nitch = [l for l in f.read().splitlines() if ansi_strip(l).strip()]
    nitch = nitch[1:] # Убираем заголовок / логотип если нужно

# Определяем ширину колонки покемона для выравнивания
pad = max(len(ansi_strip(line)) for line in pokemon) if pokemon else 0
max_lines = max(len(pokemon), len(nitch))

for i in range(max_lines):
    left = pokemon[i] if i < len(pokemon) else ""
    right = nitch[i] if i < len(nitch) else ""
    
    # Печатаем левую часть, дополняем пробелами и ставим правую часть
    gap = " " * (pad - len(ansi_strip(left)) + 4)
    print(f"{left}\033[0m{gap}{right}")
EOF

  rm -f "$POKEMON_FILE" "$NITCH_FILE"
fi

eval "$(zoxide init zsh)"
source /usr/share/fzf/key-bindings.zsh
source /usr/share/fzf/completion.zsh

export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --preview 'bat --style=numbers --color=always --line-range :500 {}'"

# Created by `pipx` on 2026-04-12 08:34:12
export PATH="$PATH:/home/nellaror/.local/bin"

export MANPAGER="less -R"
export MANOPT="-L ru_RU.UTF-8"

export PATH=$PATH:/home/nellaror/.spicetify
export PATH=$PATH:~/.spicetify
