export ALTERNATE_EDITOR=""
export BLOCK_SIZE=human-readable
export EDITOR=vi
export HISTCONTROL=ignoreboth:erasedups
export HISTFILESIZE=999999
export HISTIGNORE="h:history:[bf]g:exit:ll:lla:ls"
export HISTSIZE=999999
export HISTTIMEFORMAT="%h %d %H:%M:%S "

PATH="${HOME}/bin:${PATH}"
PATH="${HOME}/.local/bin:${PATH}"
export PATH

MANPATH="${HOME}/.local/share/man:${MANPATH}"
MANPATH="${HOME}/opt/share/man:${MANPATH}"
export MANPATH

umask 022

[ -f $HOME/.bashrc ] && source $HOME/.bashrc

# the desktop on tty1. moonchild exits 0 only when you quit it, which it
# won't do while locked: then you're back in this shell. anything else (a
# crash, a kill, a signal while locked) ends the login instead, and tty1
# asks for the password rather than handing this shell to whoever's there.
# a function, so starting moonchild again from here is guarded the same.
# not exit: bash won't, with a job stopped (or running, with checkjobs).
# a hangup it can't refuse, and passes on to its jobs; kill if it's caught
if [ "$XDG_VTNR" = 1 ]; then
	moonchild() { command moonchild "$@" || { kill -HUP $$; kill -KILL $$; }; }
	# not again in a terminal of its own, nor in tmux run on the console
	[ -z "$WAYLAND_DISPLAY" ] && [ -z "$TMUX" ] && moonchild
fi
