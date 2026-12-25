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

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="agnoster"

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
zstyle ':omz:update' mode auto      # update automatically without asking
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
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  colored-man-pages
  sudo 
  extract
)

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

alias nvimconf="nvim ~/.config/nvim/"
alias hyprconf="nvim ~/.config/hypr/hyprland.lua"
alias zshrc="nvim ~/.zshrc"

# Quick restart
alias xdgrestart="systemctl restart --user xdg-desktop-portal xdg-desktop-portal-hyprland"
alias audiores="systemctl --user restart wireplumber pipewire pipewire-pulse"

# SSH
alias vm-ssh='ssh bot@192.168.122.67'
alias server-hosting='ssh server-hosting'

#other aliases

alias cleantemp='sudo systemd-tmpfiles --clean'
alias mingw='x86_64-w64-mingw32-gcc'
alias tiny10="bash ~/vms/tiny10/run"
alias src='source ~/.zshrc'
#alias mklib='mkdir lib && cd lib && cp /home/benji/.local/share/java/iolib/ . && cd .. && echo "IO.jar has been put into lib/*"'


# Eza aliases
alias ls='eza --icons=auto --color=auto --group-directories-first --git'
alias lla='ls -la'

# zoxide
alias cd="z"
alias cdi='zi'
alias cat='bat'
alias find='fd'
alias grep='rg'

# Android SDK & NDK
export ANDROID_HOME="/mnt/data/android-dev"
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:${PATH}"
export NDK_HOME="$ANDROID_HOME/ndk/26.3.11579264"

# Exports
export PATH="$PATH:$HOME/go/bin"
export PATH="$HOME/.cargo/bin:$PATH"
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="bat"

genlib() {
    mkdir -p ./lib
    cp "/home/benji/.local/share/java/iolib/IO.jar" "./lib/"
}

# Custom command to copy files from the terminal
wlt() {
    local f="${1#file://}"
    wl-copy --type text/uri-list "file://$(realpath "$f")"
}

# Initialize stuff
autoload -Uz compinit
compinit
eval "$(zoxide init zsh)"
#eval "$(uv generate-shell-completion zsh)"


#if [[ -n "$SNACKS_TERM" ]]; then
#  clear
#else
#  fastfetch
#fi

# Keyboard shortcuts
bindkey '^[[1;5C' forward-word      # Ctrl+Right
bindkey '^[[1;5D' backward-word     # Ctrl+Left

bindkey '^[[3~' delete-char          # Delete
bindkey '^[[2~' overwrite-mode       # Insert

bindkey '^[[H' beginning-of-line     # Home
bindkey '^[[F' end-of-line           # End
bindkey '^[[1~' beginning-of-line    # Home (alternative)
bindkey '^[[4~' end-of-line          # End (alternative)
export PATH="/opt/CEdev/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/home/benji/.local/bin:$PATH"
export PATH="/home/benji/.local/bin:$PATH"

# opencode
export PATH=/home/benji/.opencodbin:$PATH
export TESSDATA_PREFIX=/usr/share/tessdata

source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

eval $(thefuck --alias)

# Launch Firefox on X11 instead of Wayland
alias no-wayland-firefox='MOZ_ENABLE_WAYLAND=0 firefox'
