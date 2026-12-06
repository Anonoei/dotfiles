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

## Install modes
- **Dotfiles checkout** (`./install.sh`): symlinks each submodule into place (`~/.local/ash`, `~/.local/anosh/src`, `~/.config/sway`, ...). `ash update` skips these and tells you to run `./update.sh`.
- **Standalone**: each repo has its own installer (`curl -sS <raw install> | bash`) that clones it. The installers share helpers from `ash-cli/lib/common.sh`, using the installed copy or fetching it.

## anosh dependencies
Shell startup no longer installs anything. Run `ash x anonoei/anosh deps` (the installer does this) to fetch starship, zoxide, atuin, navi and base packages. Set `ANOSH_NAVI_VERSION` to pick a navi release.

## Checks
- `./lint.sh`: shellcheck over every submodule's bash scripts.
- `ash-cli/tests/run.sh`: ash-cli tests.
