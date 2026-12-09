# If not running interactively, don't do anything

[ -z "$PS1" ] && return

# Source the dotfiles (order matters)
for DOTFILE in "$DOTFILES_DIR"/system/.{path,function,function_*,alias,grep,prompt,autojump,oh-my-zsh,completion}; do
  [ -f "$DOTFILE" ] && . "$DOTFILE"
done

if is-macos; then
  for DOTFILE in "$DOTFILES_DIR"/system/.{alias,function,mise}.macos; do
    [ -f "$DOTFILE" ] && . "$DOTFILE"
  done
fi

# Clean up

unset READLINK CURRENT_SCRIPT SCRIPT_PATH DOTFILE EXTRAFILE

export GH_CS_TOKEN="$(security find-generic-password -s gh-cs-token -a "$USER" -w 2>/dev/null)"

# 1Password service account for Copilot CLI MCP servers.
# Scoped read-only to the Dev vault; avoids biometric prompts when `op run`
# starts the MCP servers. Token lives in the login Keychain, not in this file.
# Rotate before 2026-08-26 (30d expiry); see "Copilot MCP Service Account" in 1Password.
export OP_SERVICE_ACCOUNT_TOKEN="$(security find-generic-password -s op-service-account-copilot -a "$USER" -w 2>/dev/null)"
