#!/bin/sh

export GPG_TTY=$(tty)
export PATH="$PATH:$HOME/.local/bin"

# Run startup scripts from xinitrc.d
if [ -d /etc/X11/xinit/xinitrc.d ]; then
    for f in /etc/X11/xinit/xinitrc.d/?*.sh; do
        [ -x "$f" ] && . "$f"
    done
fi

# Fcitx5 environment variables
export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS="@im=fcitx"

# Start dbus if not already
if ! pgrep -x dbus-daemon >/dev/null; then
    eval $(dbus-launch --sh-syntax --exit-with-session)
fi

# Start fcitx5
fcitx5 &

# Start i3
exec i3
