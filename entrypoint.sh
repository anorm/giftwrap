#!/bin/bash
set -euo pipefail

AGENT="opencode"

function install_and_run_opencode() {
    npm install -g opencode-ai
    opencode
}

function main() {
    case "$AGENT" in
        opencode)
            install_and_run_opencode
            ;;
        *)
            echo "Unknown agent '$AGENT'" >&2
            exit 1
    esac
}

main "$@"
