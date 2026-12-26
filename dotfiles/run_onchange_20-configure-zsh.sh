#!/bin/bash
set -euo pipefail
set -x

ZSH_LOC=$(command -v zsh)

# Make sure zsh can be selected with chsh
if ! grep "${ZSH_LOC}" /etc/shells > /dev/null; then
    echo "${ZSH_LOC}" | sudo tee -a /etc/shells > /dev/null
fi

# Install zsh-autosuggestions
readonly auto_suggest_install_dir="${HOME}/.local/share/zsh-autosuggestions"
if ! [[ -d "${auto_suggest_install_dir}" ]]; then
    mkdir -p "${HOME}/.local/share"
    git clone https://github.com/zsh-users/zsh-autosuggestions "${auto_suggest_install_dir}"
else
    echo "zsh-autosuggestions already installed"
fi