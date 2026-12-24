#
# ~/.bashrc
#
if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
	if uwsm check may-start; then
		exec uwsm start hyprland.desktop
	fi
fi


eval "$(starship init bash)"
# Add relevant enviornemnt variables
export XDG_CONFIG_HOME="$HOME/.config"
export OLLAMA_HOST=192.168.0.38


# Add surrealdb to path
PATH=$PATH:/home/admin/.surrealdb
PATH=$PATH:/home/admin/.local/bin
PATH=$PATH:/home/admin/.local/opt/maude
[[ $- != *i* ]] && return

PS1='[\u@\h \W]\$ '
. "$HOME/.cargo/env"


export PATH="$HOME/.cargo/bin:$PATH"

export ANDROID_HOME=/opt/android-sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools

fastfetch



