#!/usr/bin/env bash

set -e

# setup tpm
TPM_PATH="${XDG_CONFIG_HOME:-$HOME/.config}/tmux/plugins/tpm"
if [[ ! -d "$TPM_PATH" ]]; then
    echo "Setting tpm..."
    mkdir -p "$(dirname "$TPM_PATH")"
    git clone https://github.com/tmux-plugins/tpm "$TPM_PATH" || { rm -rf "$TPM_PATH"; echo "ERROR: failed to clone tpm" >&2; exit 1; }
    echo "tpm set."
fi

# reminders
echo -e "\033[0;33m*****REMINDERS:*****\033[0m"
echo "1. DON'T FORGET TO INSTALL TMUX PLUGINS WITH <PREFIX>+I!"
echo -e "\033[0;33m********************\033[0m"

