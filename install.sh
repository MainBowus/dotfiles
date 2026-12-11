#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

link() {
    local src="$1" dest="$2"
    mkdir -p "$(dirname "$dest")"
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        echo "สำรองไฟล์เดิม: $dest -> $dest.bak"
        mv "$dest" "$dest.bak"
    fi
    ln -sfn "$src" "$dest"
    echo "linked: $dest -> $src"
}

link "$DOTFILES/bashrc"      "$HOME/.bashrc"
link "$DOTFILES/config/nvim" "$HOME/.config/nvim"
