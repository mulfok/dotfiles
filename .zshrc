# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# ZSH_THEME="robbyrussell"
export ZSH_2000_DISABLE_RVM='true'
ZSH_THEME="zsh2000"

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export N64_INST="$HOME/Apps/libdragon/"
export SNI_DEBUG="0"
export SNI_USB2SNES_DISABLE="0"
export RUST_BACKTRACE="full"
export TERMINAL="alacritty"
export TERM="alacritty"
export PATH=$PATH:$HOME/.dotnet/tools/
export RANGER_LOAD_DEFAULT_RC=false

plugins=(git)
EDITOR=helix

source $ZSH/oh-my-zsh.sh

# common configs
alias zshrc="$EDITOR ~/.zshrc"
alias kittyconfig="$EDITOR ~/.config/kitty/kitty.conf"
alias alacrittyconfig="$EDITOR ~/.config/alacritty/alacritty.toml"

# directories
alias desktopfolder="cd ~/.local/share/applications"
alias dotfiles="cd ~/dotfiles"
alias naga="cd /win/Naga"
alias manuscript="cd /win/Documents/Naga/Story/manuscript"

# programmes
alias superbmd="wine /home/mulfok/Apps/SuperBMD-1.3.11-PlayerModels/SuperBMD.exe"
alias wwmodelpack="WINEDEBUG=-all wine /home/mulfok/Apps/WW_Model_Helpers_2.4.1_64bit/pack_models.exe"
alias wwmodelunpack="WINEDEBUG=-all wine /home/mulfok/Apps/WW_Model_Helpers_2.4.1_64bit/unpack_models.exe"

alias refreshenv="zsh;exit"
alias rng="source ranger"

function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

alias cermin="/home/mulfok/cermin"
alias hx="helix"

# keybinds
bindkey '^H' backward-kill-word
bindkey '^[[3;5~' kill-word

# appearance
fastfetch

# fzf integration (ctrl + t)
source <(fzf --zsh)
