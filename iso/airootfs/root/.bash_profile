# the auryn ISO: root's login, on every console. a shell, and install.
[ -f ~/.bashrc ] && . ~/.bashrc

online() { curl -sfI --max-time 5 https://geo.mirror.pkgbuild.com/ >/dev/null; }

# install: online (a cable by itself, else wifi from a menu), then auryn.
# with arguments it's coreutils' install, as ever. ctrl+c stops it.
install() {
	if [ $# -gt 0 ]; then command install "$@"; return; fi
	# a cable needs a few seconds for dhcp
	printf 'looking for the network. it was here before the Nothing'
	for _ in 1 2 3 4 5 6 7 8 9 10; do online && break; printf .; sleep 1; done
	echo
	until online; do
		wifi || { echo "no wifi either: plug in a cable, like our ancestors"; sleep 5; }
		for _ in 1 2 3 4 5; do online && break; sleep 1; done
	done
	~/auryn/auryn
}
