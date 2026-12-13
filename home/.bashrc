export RED="\\[\\e[1;31m\\]"
export GRN="\\[\\e[1;32m\\]"
export YEL="\\[\\e[1;33m\\]"
export MAG="\\[\\e[1;35m\\]"
export CYN="\\[\\e[1;36m\\]"
export OFF="\\[\\e[0m\\]"

if [ "$(id -u)" -eq 0 ]; then
    export PS1="${RED}\\u${YEL}@${RED}\\h${YEL}:${MAG}\\W \\n${YEL}\$? \$ ${OFF}"
else
    export PS1="${GRN}\\u${YEL}@${GRN}\\h${YEL}:${MAG}\\W \\n${YEL}\$? \$ ${OFF}"
fi
complete -cf sudo     # completion after sudo
complete -cf man      # same, but for man
shopt -s autocd       # cd without cd. who knew?
shopt -s checkjobs    # don't exit if we still have jobs running
shopt -s dirspell     # correct directory spelling
shopt -s globstar     # pattern match ** in filename context
shopt -s cdspell      # correct minor cd spelling errors
shopt -s checkwinsize # update lines and columns when resizing
shopt -s cmdhist      # save multi line cmds as one entry
shopt -s dotglob      # show dotfiles when expanding
shopt -s extglob      # enable extended pattern matching
shopt -s histappend   # don't overwrite history file on exit
shopt -s nocaseglob   # match filename case insensitively
stty -ixon            # disable ctrl-s/q flow control
[ -f $HOME/.alias ] && source $HOME/.alias
