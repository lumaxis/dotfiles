#!/usr/bin/env bash

set -e

SOURCE="https://github.com/lumaxis/dotfiles"
TARBALL="$SOURCE/tarball/main"
TARGET="$HOME/dotfiles"
TAR_CMD="tar -xzv -C \"$TARGET\" --strip-components=1 --exclude='{.gitignore}'"

is_executable() {
  type "$1" > /dev/null 2>&1
}

if is_executable "git"; then
  if [ -d "$TARGET/.git" ]; then
    CMD="git -C \"$TARGET\" pull --ff-only"
  else
    CMD="git clone $SOURCE \"$TARGET\""
  fi
elif is_executable "curl"; then
  CMD="curl -#L $TARBALL | $TAR_CMD"
elif is_executable "wget"; then
  CMD="wget -O - $TARBALL | $TAR_CMD"
fi

if [ -z "$CMD" ]; then
  echo "No git, curl or wget available. Aborting."
else
  echo "Installing dotfiles..."
  mkdir -p "$TARGET"
  eval "$CMD"
  cd "$TARGET"
  make
fi
