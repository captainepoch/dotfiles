# precmd hooks: add your functions to precmd_functions.
# LAST_STATUS and CMD_DURATION (seconds) are available inside them.
precmd_functions=()
# __t0 holds the start time; __x is a dummy used by PS0
__t0= __x=x

# PS0 is expanded just before a command runs;
# this stores the start time and prints nothing
PS0='${__x:0:$((__t0=EPOCHSECONDS,0))}'

# Runs before each prompt is displayed
__precmd() {
  # Must be first, otherwise $? is overwritten
  LAST_STATUS=$?
  CMD_DURATION=0
  [[ $__t0 ]] && CMD_DURATION=$((EPOCHSECONDS - __t0))
  __t0=
  local f
  for f in "${precmd_functions[@]}"; do "$f"; done
  # Write the new history lines to the file straight away
  history -a
  # Preserve the exit status of the last command
  return "$LAST_STATUS"
}

# Goes first so that it captures $?, keeping any existing entries.
# The check avoids adding it twice when the file is reloaded.
[[ ${PROMPT_COMMAND[*]} == *__precmd* ]] || PROMPT_COMMAND=(__precmd "${PROMPT_COMMAND[@]}")
