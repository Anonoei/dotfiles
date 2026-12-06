#!/usr/bin/env bash
# Fetch every submodule's tracked branch, report drift, and commit the pin bumps.
set -euo pipefail
cd "$(dirname -- "${BASH_SOURCE[0]}")"

mapfile -t mods < <(git submodule --quiet foreach 'echo $sm_path')

for m in "${mods[@]}"; do
    if [[ -n "$(git -C "$m" status --porcelain)" ]]; then
        echo "$m: working tree dirty, commit or stash first" >&2
        exit 1
    fi
done

git submodule update --init --remote
git submodule status

if git diff --quiet -- "${mods[@]}"; then
    echo "Submodules already up to date."
else
    git add -- "${mods[@]}"
    git commit -m "Update submodules"
fi
