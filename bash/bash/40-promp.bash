# Builds the git segment of the prompt and stores it in __git
__git_prompt() {
  __git=
  local out a b c d head= oid= ahead=0 behind=0 staged= dirty= new= conflict=
  # Fails outside a git repository, so nothing is shown
  out=$(GIT_OPTIONAL_LOCKS=0 git status --porcelain=v2 --branch 2>/dev/null) || return 0

  # Read the status line by line
  while read -r a b c d _; do
    case $a in
      # Header lines: branch name, commit and ahead/behind counts
      '#') case $b in
             branch.head) head=$c ;;
             branch.oid)  oid=$c ;;
             branch.ab)   ahead=${c#+} behind=${d#-} ;;
           esac ;;
      # Changed or renamed files: staged and unstaged changes
      1|2) [[ ${b:0:1} != . ]] && staged='+'
           [[ ${b:1:1} != . ]] && dirty='*' ;;
      # Merge conflicts
      u)   conflict='!' ;;
      # Untracked files
      '?') new='?' ;;
    esac
  done <<< "$out"
  # With a detached HEAD, show the short commit hash
  [[ $head == '(detached)' ]] && head=${oid:0:7}

  # \001 and \002 stand in for \[ \] when the colour comes from a variable
  local blue=$'\001\e[1;34m\002' red=$'\001\e[31m\002' yellow=$'\001\e[33m\002' off=$'\001\e[0m\002'
  local flags=$conflict$staged$dirty$new
  __git=" ${blue}git:(${red}${head}${blue})${off}"
  [[ $flags ]] && __git+=" ${yellow}${flags}${off}"
  (( ahead ))  && __git+=" ↑$ahead"
  (( behind )) && __git+=" ↓$behind"
}

# Arrow colour: red if the last command failed, green otherwise
__status_prompt() {
  if (( LAST_STATUS )); then __arrow=$'\001\e[31m\002'; else __arrow=$'\001\e[32m\002'; fi
}

# Prompt symbol: # for root, ❯ for everyone else
# Alternative prompt symbol: λ
__symbol='λ'
(( EUID == 0 )) && __symbol='#'

# Run both before each prompt
precmd_functions+=(__status_prompt __git_prompt)

# Single quotes: ${__git} is expanded at display time,
# so a branch name cannot run code
# Single-line version:
#PS1='\[\e[36m\]\w\[\e[0m\]${__git} ${__arrow}${__symbol}\[\e[0m\] '
# Two-line version (in use)
PS1='\[\e[36m\]\w\[\e[0m\]${__git}\n${__arrow}${__symbol}\[\e[0m\] '
