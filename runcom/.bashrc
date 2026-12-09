# If not running interactively, don't do anything

[ -z "$PS1" ] && return

# Resolve DOTFILES_DIR from the symlink target (assuming ~/dotfiles where readlink -f is unavailable)
CURRENT_SCRIPT=${BASH_SOURCE[0]}

if [ -n "$CURRENT_SCRIPT" ] && SCRIPT_PATH=$(readlink -f "$CURRENT_SCRIPT" 2>/dev/null) && [ -n "$SCRIPT_PATH" ]; then
  DOTFILES_DIR=$(dirname "$(dirname "$SCRIPT_PATH")")
elif [ -d "$HOME/dotfiles" ]; then
  DOTFILES_DIR="$HOME/dotfiles"
else
  echo "Unable to find dotfiles, exiting."
  return
fi

# Make utilities available

PATH="$DOTFILES_DIR/bin:$PATH"

# Source the dotfiles (order matters)

for DOTFILE in "$DOTFILES_DIR"/system/.{path,function,function_*,alias,grep,autojump,completion}; do
  [ -f "$DOTFILE" ] && . "$DOTFILE"
done

if is-macos; then
  for DOTFILE in "$DOTFILES_DIR"/system/.{alias,function,mise}.macos; do
    [ -f "$DOTFILE" ] && . "$DOTFILE"
  done
fi

# Wrap up

unset CURRENT_SCRIPT SCRIPT_PATH DOTFILE
export DOTFILES_DIR
export GH_CS_TOKEN="$(security find-generic-password -s gh-cs-token -a "$USER" -w 2>/dev/null)"
