# Fallback shell; fish is the primary interactive shell.
export PATH="$HOME/.local/bin:$HOME/go/bin:/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH"
export EDITOR=nvim
export VISUAL=nvim
if [[ -o interactive ]]; then
  eval "$(mise activate zsh)"
else
  export PATH="$HOME/.local/share/mise/shims:$PATH"
fi
