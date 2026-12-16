# librewolf, always. /etc/xdg/mimeapps.list says so for everyone, but
# ~/.config/mimeapps.list outranks it, and that's where any other
# browser writes when it asks to be the default and someone says yes.
# so each login says it again, there, for the web and nothing else
export BROWSER=librewolf
command -v xdg-mime >/dev/null && [ -w "${XDG_CONFIG_HOME:-$HOME/.config}" ] &&
	xdg-mime default librewolf.desktop text/html application/xhtml+xml \
		x-scheme-handler/http x-scheme-handler/https x-scheme-handler/about \
		x-scheme-handler/unknown 2>/dev/null
