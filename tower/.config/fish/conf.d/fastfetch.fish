# Show HAL and Tower's shortened hardware names, not the config every CachyOS machine gets.
function fastfetch --wraps fastfetch
    command fastfetch --config ~/.config/fastfetch/tower.jsonc $argv
end
