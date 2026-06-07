export DOTNET_ROOT="/opt/homebrew/opt/dotnet@8/libexec"
export PATH="/opt/homebrew/opt/dotnet@8/bin:$PATH"
export PATH="/Library/Frameworks/Python.framework/Versions/3.13/bin:$PATH"
export SSL_CERT_FILE="/Library/Frameworks/Python.framework/Versions/3.13/lib/python3.13/site-packages/certifi/cacert.pem"
export REQUESTS_CA_BUNDLE="/Library/Frameworks/Python.framework/Versions/3.13/lib/python3.13/site-packages/certifi/cacert.pem"

export PATH="$HOME/.local/bin:$PATH"
alias code='code-insiders'

source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

. "$HOME/.moon/bin/env"

# Machine-specific / secret env vars — NOT committed to git.
# Copy zsh/.zshrc.local.example to ~/.zshrc.local and fill in your tokens.
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
