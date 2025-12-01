set -g fish_greeting

if test (tty) = /dev/tty1
    exec startx
end

if status is-interactive
    # Commands to run in interactive sessions can go here
end

# pnpm
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
if not contains $PNPM_HOME $PATH
    set -gx PATH $PNPM_HOME $PATH
end

# Go binaries
if not contains $HOME/go/bin $PATH
    set -Ux PATH $PATH $HOME/go/bin
end
