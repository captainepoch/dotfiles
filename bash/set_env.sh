#!/usr/bin/env bash

# Link the shell configuration in this repository into $HOME
set -euo pipefail

# Directory containing this script, as an absolute path
repo=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
# Directory from which ~/.bashrc loads the modules
modules="$HOME/.bash.d"

# link SOURCE DESTINATION
link() {
  local src=$1 dst=$2

  if [[ ! -e $src ]]; then
    echo "Missing: $src" >&2
    return 1
  fi

  ln -sfn "$src" "$dst"
  echo "Linked: $dst -> $src"
}

link "$repo/bash_profile" "$HOME/.bash_profile"
link "$repo/bashrc" "$HOME/.bashrc"

mkdir -p "$modules"
for f in "$repo"/bash/*.bash; do
  link "$f" "$modules/${f##*/}"
done
