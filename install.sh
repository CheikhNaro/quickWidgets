#!/usr/bin/env bash
set -euo pipefail

QS_DIR="$HOME/.config/quickshell"
mkdir -p "$QS_DIR"

clone_or_update() {
    local repo="$1"
    local dest="$2"
    if [ -d "$dest/.git" ]; then
        echo "Updating $dest..."
        git -C "$dest" pull --ff-only
    else
        echo "Cloning $repo -> $dest..."
        git clone "$repo" "$dest"
    fi
}

clone_or_update "https://github.com/CheikhNaro/quickScreenShot.git" "$QS_DIR/quickScreenShot"
clone_or_update "https://github.com/CheikhNaro/quickSoundWave.git" "$QS_DIR/quickSoundWave"

tmp_qp="$(mktemp -d)"
trap 'rm -rf "$tmp_qp"' EXIT
git clone "https://github.com/CheikhNaro/quickPaper.git" "$tmp_qp/quickPaper"
bash "$tmp_qp/quickPaper/install.sh"

echo "All quickWidgets are installed under $QS_DIR."
