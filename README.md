# dotfiles

## Install
- `git clone --recurse-submodules https://github.com/anonoei/dotfiles`
- `cd dotfiles && ./install.sh`

## Update
- `./update.sh` pulls every submodule's `main` and commits the new pins.

## Local overrides
Put per-machine tweaks in untracked `*.local` / `*.local.*` files (gitignored), not in tracked submodule files.

## Packages
- [ash-cli](https://github.com/anonoei/ash-cli): cli wrapper/helper
- [anosh](https://github.com/anonoei/anosh): shell configuration
- [anonv](https://github.com/anonoei/anonv): NeoVIM configuration
- [anomux](https://github.com/anonoei/anomux): tmux configuration
- [anosway](https://github.com/anonoei/anosway): sway configuration
