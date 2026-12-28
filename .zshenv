# All PATH setup lives here, not in .zshrc, so it is in place before oh-my-zsh plugins load.
# The uv-env plugin activates a venv at plugin load, and deactivate restores that PATH snapshot.
typeset -U path   # drop duplicates (nested shells re-read this file)
path=(
  ~/Android/Sdk/platform-tools
  ~/.local/share/JetBrains/Toolbox/scripts
  ~/.local/bin
  ~/go/bin
  ~/bin
  ~/.nvm/versions/node/*/bin(Nn[-1])     # newest installed node; nvm.sh in .zshrc still handles `nvm use`
  ~/.sdkman/candidates/*/current/bin(N)  # sdkman defaults (java, maven)
  ~/tools/flutter/flutter/bin
  ~/.cargo/bin                           # replaces `. ~/.cargo/env` (all it does is add this)
  $path
  /usr/local/go/bin
  ~/.opencode/bin
)
