#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.tmux.conf"

# Back up existing config if it's a regular file (not a symlink)
if [ -f "$TARGET" ] && [ ! -L "$TARGET" ]; then
    echo "Backing up existing .tmux.conf to .tmux.conf.bak"
    mv "$TARGET" "$TARGET.bak"
fi

# Remove existing symlink if present
[ -L "$TARGET" ] && rm "$TARGET"

ln -s "$REPO_DIR/.tmux.conf" "$TARGET"
echo "Symlinked $TARGET -> $REPO_DIR/.tmux.conf"

# Reload tmux if a server is running
if tmux list-sessions &>/dev/null; then
    tmux source-file "$TARGET"
    echo "Tmux config reloaded"
fi

echo "Done. Prefix key is: ñ"
