#!/usr/bin/env bash
# Run shellcheck over the bash scripts in every submodule (config: .shellcheckrc).
cd "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1
exec shellcheck -S warning \
    install.sh update.sh \
    ash-cli/a.sh ash-cli/install ash-cli/lib/*.sh ash-cli/extras.d/pkg.d/pkgman ash-cli/tests/run.sh \
    anomux/install.sh anomux/ash/main \
    anonv/install.sh anonv/ash/main \
    anosway/install.sh anosway/ash/main \
    anosh/nix/install anosh/nix/common/deps anosh/nix/ash/main
