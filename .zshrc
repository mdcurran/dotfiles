# Custom configuration; involves enabling the bm executable and bf file alias.
# Source the relevant files at the start of a new Shell session.
source ~/.aliases

# Load autocompletions.
autoload -U compinit; compinit

# Add ~/.local/bin to the PATH to enable to the bm executable
export PATH="$HOME/.local/bin:$PATH"

export DOTFILES="$HOME/repositories/dotfiles" # This is used by bm to find the Brewfile
alias bf='nvim $DOTFILES/Brewfile'

# pyenv
eval "$(pyenv init -)"

# rbenv
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init - zsh)"
export RUBY_CONFIGURE_OPTS="--with-openssl-dir=$(brew --prefix openssl@1.1)"

# Golang
export GOPATH=${HOME}/go
export PATH=${HOME}/go/bin:$PATH

# OpenSSL Homebrew install
export PATH="/usr/local/opt/openssl@1.1/bin:$PATH"

# Helm
export PATH="/usr/local/opt/helm@2/bin:$PATH"
export PATH="/usr/local/opt/openssl@3/bin:$PATH"

# Git(Hub)
export GIT_EDITOR="nvim"

# atuin
eval "$(atuin init zsh)"

# krew
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

# For applications that rely on XDG_CONFIG_HOME. Includes neovim.
export XDG_CONFIG_HOME="$HOME"

# bat
export BAT_THEME="Dracula"

# openjdk
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Make sure we can use the Homebrew-installed llvm with the Rust compiler.
export LDFLAGS="-L/opt/homebrew/opt/llvm/lib"
export CPPFLAGS="-I/opt/homebrew/opt/llvm/include"
# Use Homebrew clang instead of Apple clang by default.
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
# Force cmake to use llvm.
export CMAKE_PREFIX_PATH="/opt/homebrew/opt/llvm"

# starship.
export STARSHIP_CONFIG="$HOME/.config/starship.toml"
eval "$(starship init zsh)"

# Rex.
export REX_CONFIG="$HOME/.config/rex/init.lua"

# Mistral.
export PATH="/Users/maxcurran/.mistral/bin:$PATH"

# The next line updates PATH for the Google Cloud SDK.
if [ -f '$HOME/google-cloud-sdk/path.zsh.inc' ]; then . '$HOME/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '$HOME/google-cloud-sdk/completion.zsh.inc' ]; then . '$HOME/google-cloud-sdk/completion.zsh.inc'; fi

# Scaleway CLI autocomplete initialization.
eval "$(scw autocomplete script shell=zsh)"
