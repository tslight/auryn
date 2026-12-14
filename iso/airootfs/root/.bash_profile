# the auryn ISO: root's login, on every console. a shell, and install.
[ -f ~/.bashrc ] && . ~/.bashrc

# install: auryn, which asks the keyboard first, then gets online (a
# cable by itself, else wifi from a menu). with arguments it's
# coreutils' install, as ever. ctrl+c stops it.
install() {
	if [ $# -gt 0 ]; then command install "$@"; return; fi
	~/auryn/auryn
}
