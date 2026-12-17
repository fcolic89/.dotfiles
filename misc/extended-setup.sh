#!/usr/bin/env bash

color_yellow='\e[33m'
nocolor='\e[0m'

info_message() {
  echo -e "$color_yellow[EXTEDED SETUP]=> $1$nocolor"
}

info_message "Linking tmux config"
ln -sv "$DOTFILES/tmux/.tmux.conf" "$HOME/.tmux.conf"

info_message "Linking vim config"
ln -sv "$DOTFILES/vim/.vimrc" "$HOME/.vimrc"

if [ $(echo "$XDG_CURRENT_DESKTOP" | grep -q "GNOME") ]; then
  read -p "$(info_message "Setup gnome keybinds [y/N]: ")" awn
  [[ "$awn" == [Yy]* ]] && source $DOTFILES/misc/gnome-keybinds.sh
fi

if [ $(command -v "git") ]; then
  read -p "$(info_message "Setup git [y/N]: ")" awn
  [[ "$awn" == [Yy]* ]] && source $DOTFILES/git/setup-git.sh
fi
