# the auryn ISO: root's login, on every console. a shell, and install.
[ -f ~/.bashrc ] && . ~/.bashrc

# a console font for this screen: bigger on a hidpi one
if [[ $(tty) == /dev/tty[0-9]* ]]; then setfont "$(consolefont)"; fi

# install: auryn, which asks the keyboard first, then gets online (a
# cable by itself, else wifi from a menu). with arguments it's
# coreutils' install, as ever. ctrl+c stops it.
install() {
	if [ $# -gt 0 ]; then command install "$@"; return; fi
	~/auryn/auryn
}
