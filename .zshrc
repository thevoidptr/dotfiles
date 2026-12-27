# ------------------------------------------------------------------------------
# Oh My Zsh
# ------------------------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
HIST_STAMPS="%d.%m.%Y %H:%M"

# ------------------------------------------------------------------------------
# Plugins
# ------------------------------------------------------------------------------
plugins=(git colored-man-pages)
ZSH_CUSTOM="${ZSH_CUSTOM:-$ZSH/custom}"

for _p in zsh-autosuggestions zsh-syntax-highlighting; do
    if [[ -d "$ZSH_CUSTOM/plugins/$_p" ]]; then
        plugins+=("$_p")
    fi
done

if (( $+commands[tmux] )); then
    plugins+=(tmux)
fi

source "$ZSH/oh-my-zsh.sh"

# ------------------------------------------------------------------------------
# Functions
# ------------------------------------------------------------------------------
for config_file (~/.zsh/*.zsh(N)); do
  source "$config_file"
done

[[ -s "/etc/grc.zsh" ]] && source /etc/grc.zsh

# ------------------------------------------------------------------------------
# Aliases
# ------------------------------------------------------------------------------
alias full-system-upgrade='sudo pacman -Syu ; paru -Sua ; flatpak update'
alias restart-plasma='systemctl --user restart plasma-plasmashell.service'
alias nosleep='systemd-inhibit --what=sleep:idle --who="me" --why="manual block" --mode=block sleep infinity &'
alias nosleep-off='kill $!'
alias git-tree='tree -a --gitignore -I .git'
alias ls='eza --icons always'
alias ff='fastfetch'
alias cl='clear'

# ------------------------------------------------------------------------------
# Startup
# ------------------------------------------------------------------------------
if [[ -z "$TMUX" ]] && [[ $(ps -o comm= -p "$PPID") != "kdevelop" ]]; then
    fastfetch
fi

# ------------------------------------------------------------------------------
# Environment
# ------------------------------------------------------------------------------
export PATH="$PATH:$HOME/.spicetify"

[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
