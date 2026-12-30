# Dotfiles

My setup for CachyOS (Hyprland and Noctalia) and macOS. [mise](https://mise.jdx.dev/bootstrap.html) does all of it:
packages, services, settings, dotfiles and tools.

| Folder | What it holds |
|---|---|
| `mise/` | The setup itself, linked to `~/.config/mise`. `config.toml` is for every machine; `config.linux.toml` and `config.macos.toml` add to it. |
| `common/` | Dotfiles for every machine |
| `linux/`, `macos/` | Dotfiles for one system |
| `tower/` | Dotfiles for one machine, Tower |

The last four mirror the home folder, so `common/.gitconfig` is linked to `~/.gitconfig`.

## Set up a new machine

On CachyOS, install it with the **Hyprland** desktop, **fish**, and the username `isaac`, which two HyprMod key bindings
depend on. Then:

    sudo pacman -Syu --needed mise git

On a Mac:

    curl https://mise.run | sh
    export PATH="$HOME/.local/bin:$PATH"

On both, run this. It leaves out the private repos, because you aren't signed in to GitHub yet:

    mise bootstrap --from https://github.com/isaacjwilliams/dotfiles.git --from-dir ~/.dotfiles --config-dir mise --skip repos,task

Open a new shell, sign in, and run the rest. Choose SSH when `gh` asks, and let it upload a key:

    gh auth login
    mise bootstrap

It clones Neovim's config, [agents](https://github.com/isaacjwilliams/agents),
[rex-utils](https://github.com/isaacjwilliams/rex-utils) and
[Helix with Steel plugins](https://github.com/mattwparas/helix), and installs the last three. Helix is built from source,
so it takes a few minutes. Keep `~/Code/helix`, because Helix loads files from it. If it breaks, `hxs` runs the stock
release.

On CachyOS, finish with `sudo chwd -a` for graphics drivers, `sudo tailscale up`, and a reboot. On a Mac, install Rex by
hand, because there's no Homebrew cask for it. The [agent crew](https://github.com/isaacjwilliams/crew-home) is separate.

A machine can have a folder of its own, for files that no other folder has. Only Tower does so far. mise can't tell
machines apart by name, so turn the folder on there, in a file that Git ignores:

    echo '[dotfile_groups.tower]' >> ~/.config/mise/config.local.toml
    mise dot apply

## Change something

| To | Do this |
|---|---|
| Edit a dotfile | Edit it where it is. It's a link into this repo. |
| Add a dotfile | Put it in `common/`, `linux/`, `macos/` or `tower/`, then `mise dot apply` |
| Add a tool | `mise use -g <tool>`, which edits `config.toml` |
| Add a package or service | Edit `config.linux.toml` or `config.macos.toml`, then `mise bootstrap` |
| See what would change | `mise bootstrap --dry-run` |
| Get changes from another machine | `git -C ~/.dotfiles pull`, then `mise bootstrap` |
| Update Helix | Change its commit in `config.toml`, then `mise bootstrap` |
| Set something on one machine only | `mise/config.local.toml`, which Git ignores |

Some Linux apps rewrite their own config, so those files are copies instead of links. `config.linux.toml` lists them.
After changing one in its app, run `mise dot add --changed` to bring the change back here.

This repo is public. Leave out credentials, private hostnames and work details.

## CachyOS notes

- **AUR packages** are installed by `mise run cachyos:aur`, which uses shelly. mise can do it too, but never shows you
  the build scripts.
- **Monitors** differ per machine, but HyprMod saves them in the shared `hyprland-gui.lua`. `hypr-monitors` writes
  `~/.config/hypr/monitors.lua`, which isn't in this repo and wins. After changing displays, run
  `hypr-monitors --force && hyprctl reload`.
- **The login keyring** is unlocked at login by two lines that `mise run cachyos:login-keyring` adds to
  `/etc/pam.d/greetd`. Without them, 1Password, Dropbox and Chrome ask for it every session. If they still ask, the
  keyring has a different password from your login: delete `~/.local/share/keyrings/login.keyring` and log in again.
  `keyring-doctor` shows what's wrong.
- **Theme colors** come from Noctalia. Only the config that points to its theme files is in this repo.
