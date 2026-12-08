# Commands kept in memory and in ~/.bash_history
HISTSIZE=20000
HISTFILESIZE=20000

# Skip lines starting with a space and consecutive repeats;
# remove older copies of a command from the in-memory list
HISTCONTROL=ignoreboth:erasedups

# histappend: append to the history file instead of overwriting it
# cmdhist: store a multi-line command as a single entry
# checkwinsize: keep LINES and COLUMNS up to date
shopt -s histappend cmdhist checkwinsize

# Arrows: search for commands starting with what has been typed
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'
bind '"\eOA": history-search-backward'
bind '"\eOB": history-search-forward'

# fzf: Ctrl+R (history), Ctrl+T (files), Alt+C (cd) and **<Tab>
if command -v fzf >/dev/null; then
  FZF_CTRL_R_OPTS='--layout=reverse'
  eval "$(fzf --bash)"
fi
