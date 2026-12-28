fish_add_path --global /Applications/Postgres.app/Contents/Versions/latest/bin
fish_add_path --global --append /opt/homebrew/bin

# The parts of CachyOS's fish config that I use, so both systems feel the same.
if status is-interactive
    alias ls 'eza -al --color=always --group-directories-first --icons=always'
    alias la 'eza -a --color=always --group-directories-first --icons=always'
    alias ll 'eza -l --color=always --group-directories-first --icons=always'
    alias lt 'eza -aT --color=always --group-directories-first --icons=always'
    alias .. 'cd ..'
    alias ... 'cd ../..'
    alias .... 'cd ../../..'
    function history
        builtin history --show-time='%F %T ' $argv
    end
    function fish_greeting
        fastfetch
    end
end
