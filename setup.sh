#!/usr/bin/env bash
#
# setup.sh — Symlink pies configs into pi's agent directory.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOCAL_BIN="$HOME/.local/bin"
PI_AGENT="$HOME/.pi/agent"

link_item() {
    local src="$1" dst="$2"

    mkdir -p "$(dirname "$dst")" 2>/dev/null || true

    if [[ -L "$dst" ]]; then
        [[ "$(readlink "$dst")" == "$src" ]] && return
        rm "$dst"
    elif [[ -e "$dst" ]]; then
        mv "$dst" "${dst}.bak"
    fi

    ln -s "$src" "$dst"
}

# bwpi
link_item "$SCRIPT_DIR/bwpi" "$LOCAL_BIN/bwpi"
chmod +x "$SCRIPT_DIR/bwpi"

# Remove old top-level symlinks
for dir in extensions prompts skills; do
    [[ -L "$PI_AGENT/$dir" ]] && rm "$PI_AGENT/$dir"
done

# extensions
for ext in "$SCRIPT_DIR/extensions/"*/; do
    [[ -d "$ext" ]] || continue
    link_item "$ext" "$PI_AGENT/extensions/$(basename "$ext")"
done

# prompts
for prompt in "$SCRIPT_DIR/prompts/"*.md; do
    [[ -f "$prompt" ]] || continue
    link_item "$prompt" "$PI_AGENT/prompts/$(basename "$prompt")"
done

# skills
for skill in "$SCRIPT_DIR/skills/"*/SKILL.md; do
    [[ -f "$skill" ]] || continue
    name="$(basename "$(dirname "$skill")")"
    link_item "$(dirname "$skill")" "$PI_AGENT/skills/$name"
done
