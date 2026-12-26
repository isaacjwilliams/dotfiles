# What this system needs first: linux/ and macos/ each have a system.fish.
source ~/.config/fish/system.fish

set -gx EDITOR nvim
set -gx VISUAL nvim

# Keep this after system.fish, so mise's tools come first on the PATH.
if status is-interactive
    mise activate fish | source
    zoxide init fish | source
    wt config shell init fish | source
    rex-explain init fish | source
else
    mise activate fish --shims | source
end
