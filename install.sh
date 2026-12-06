#!/bin/bash
# Anonoei dotfiles installer
# (C) Anonoei, Licenced under the MIT license
set -e

INSTALL_ANOSH=1
INSTALL_ANONV=1
INSTALL_ANOMUX=1
INSTALL_ANOSWAY=1

function show_help {
    echo "dotfiles installer"
    echo ""
    echo "Arguments:"
    echo "  -h|--help..................show this message"
    echo "  -sh|--anosh....................skip anosh install"
    echo "  -nv|--anonv....................skip anonv install"
    echo "  -mux|--anomux....................skip anomux install"
    echo "  -sway|--anosway....................skip anosway install"
}

function parse_args {
    if [[ $# -eq 0 ]]; then
        return
    fi
    AINST_ARG=$1
    shift
    case $AINST_ARG in
        -h|--help)
            show_help
            exit 0
            ;;
        -sh|--anosh)
            INSTALL_ANOSH=0
            ;;
        -nv|--anonv)
            INSTALL_ANONV=0
            ;;
        -mux|--anomux)
            INSTALL_ANOMUX=0
            ;;
        -sway|--anosway)
            INSTALL_ANOSWAY=0
            ;;
        *)
            echo "Unknown argument! $AINST_ARG"
            exit 1
            ;;
    esac
    parse_args "$@"
}

parse_args "$@"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"
git submodule update --init

# ash-cli
## ............|
echo "ash-cli  | Installing..."
source ash-cli/lib/common.sh
source ash-cli/install
ash_pre
ash_backup_and_link "${SCRIPT_DIR}/ash-cli" "${AINST_ROOT}"
ash_post
echo "ash-cli  | Done! (Installed to ${AINST_ROOT})"
source "${AINST_ROOT}/a.sh"

if [[ $INSTALL_ANOSH -eq 1 ]]; then
    echo "anosh    | Installing..."
    source anosh/nix/install
    anosh_pre
    ash_backup_and_link "${SCRIPT_DIR}/anosh" "${AINST_ROOT}/src"
    anosh_post bash
    echo "anosh    | Done! (Installed to ${AINST_ROOT}/src)"
fi

if [[ $INSTALL_ANONV -eq 1 ]]; then
    echo "anonv    | Installing..."
    source anonv/ash/main deps || echo "anonv    | dependency install failed, continuing"
    source anonv/install.sh
    anonv_pre
    ash_backup_and_link "${SCRIPT_DIR}/anonv" "${AINST_ROOT}"
    anonv_post
    echo "anonv    | Done! (Installed to ${AINST_ROOT})"
fi

if [[ $INSTALL_ANOMUX -eq 1 ]]; then
    echo "anomux   | Installing..."
    source anomux/ash/main deps || echo "anomux   | dependency install failed, continuing"
    source anomux/install.sh
    anomux_pre
    ash_backup_and_link "${SCRIPT_DIR}/anomux" "${AINST_ROOT}"
    anomux_post
    echo "anomux   | Done! (Installed to ${AINST_ROOT})"
fi

if [[ $INSTALL_ANOSWAY -eq 1 ]]; then
    echo "anosway  | Installing..."
    source anosway/ash/main deps || echo "anosway  | dependency install failed, continuing"
    source anosway/install.sh
    anosway_pre
    ash_backup_and_link "${SCRIPT_DIR}/anosway" "${AINST_ROOT}"
    anosway_post
    echo "anosway  | Done! (Installed to ${AINST_ROOT})"
fi
