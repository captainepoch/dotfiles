# Load bash-completion from the first path that exists,
# unless the system has already loaded it
if [[ -z ${BASH_COMPLETION_VERSINFO-} ]]; then
  # NixOS, MacPorts and other Linux distributions, respectively
  for __f in /run/current-system/sw/share/bash-completion/bash_completion \
             /opt/local/etc/profile.d/bash_completion.sh \
             /usr/share/bash-completion/bash_completion; do
    [[ -r $__f ]] && { source "$__f"; break; }
  done
  unset __f
fi

# Ignore case when completing
bind 'set completion-ignore-case on'
# Treat - and _ as equivalent
bind 'set completion-map-case on'
# List the matches on the first Tab
bind 'set show-all-if-ambiguous on'
# Show the common prefix before cycling through the matches
bind 'set menu-complete-display-prefix on'
# Colour the matches by file type
bind 'set colored-stats on'
# Highlight the prefix that has already been typed
bind 'set colored-completion-prefix on'
# Append a symbol showing the file type
bind 'set visible-stats on'
# Add a trailing slash to symlinks that point to directories
bind 'set mark-symlinked-directories on'
# Tab cycles forwards through the matches
bind 'TAB: menu-complete'
# Shift+Tab cycles backwards
bind '"\e[Z": menu-complete-backward'
