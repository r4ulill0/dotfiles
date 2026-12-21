#
# ~/.bash_profile
#

source $HOME/.config/env_var.sh

[[ -f ~/.bashrc ]] && . ~/.bashrc

if [[ "$(tty) == '/dev/tty1'" ]] && [ -z "$SSH_TTY" ]; then
       # el primero arranca normal con drivers amd
       exec startx
       # este se usa para debuggear si xorg no arranca
       #exec startx -- -config $HOME/.dotfiles/xorg-modesetting.conf
fi
